"""Same-exposure CFA fusion using only noise measured within the capture."""

import json
import os
from pathlib import Path
import sys
from time import monotonic
from types import SimpleNamespace

import cv2
import numpy as np

from n7_align import motion_grids, sample_mesh
from neif_aligned import estimate, fit_profile
from run import align_frames, registration_module, registration_parameters


WHITE = 16383
PEDESTAL = 32768
SATURATED = PEDESTAL + WHITE
ROWS = 96


class Samples:
    def __init__(self, raw, censor):
        self.raw = raw.ravel()
        self.censor = censor

    def __getitem__(self, indexes):
        values = self.raw[indexes]
        if self.censor:
            return (values == 0) | (values >= SATURATED)
        return (values.astype(np.float32) - PEDESTAL) / WHITE


def measured_curve(pairs):
    status = {}
    profile = fit_profile(pairs, status)
    if not pairs:
        return None, dict(status, pairCurves=0)
    # Each pair supplies equal-population brightness bins. Keep the observed
    # range so that a low-contrast burst does not invent a slope or intercept.
    centers = np.median(np.stack(pairs), axis=0)
    valid = np.isfinite(centers).all(axis=1) & (centers[:, 1] > 0)
    level, variance = centers[valid].T
    if not len(level):
        return None, dict(status, pairCurves=len(pairs))
    order = np.argsort(level)
    level, variance = level[order], variance[order]
    # Fit across the observed range when both parameters are identifiable.
    shot, read = profile.get('shot'), profile.get('readVariance')
    if shot is not None and read is not None and (level[-1] - level[0]) > 6 * np.sqrt(np.median(variance)):
        variance = shot * level + read
        source = 'shot_and_read'
    else:
        variance = cv2.medianBlur(variance.reshape(1, -1).astype(np.float32), 3).ravel()
        source = 'measured_bins'
    return (level, variance), dict(status, **profile, pairCurves=len(pairs), used=source)


def observed_variance(model, signal):
    level, samples = model
    variance = np.interp(signal, level, samples).astype(np.float32)
    margin = 3 * np.sqrt(variance)
    valid = (signal >= level[0] - margin) & (signal <= level[-1] + margin)
    return variance, valid


def warp_phase(source, dx, dy, first, x):
    x = x[None, :] + dx
    y = np.arange(first, first + len(dy), dtype=np.float32)[:, None] + dy
    valid = (x >= 0) & (x <= source.shape[1] - 1) & (y >= 0) & (y <= source.shape[0] - 1)
    left = np.clip(np.floor(x).astype(np.int32), 0, source.shape[1] - 1)
    top = np.clip(np.floor(y).astype(np.int32), 0, source.shape[0] - 1)
    right = np.minimum(left + 1, source.shape[1] - 1)
    bottom = np.minimum(top + 1, source.shape[0] - 1)
    fx, fy = np.clip(x - left, 0, 1).astype(np.float32), np.clip(y - top, 0, 1).astype(np.float32)
    signal = np.zeros_like(fx)
    correlation = np.zeros_like(fx)
    for rows, cols, coefficient in ((top, left, (1-fx)*(1-fy)), (top, right, fx*(1-fy)),
                                    (bottom, left, (1-fx)*fy), (bottom, right, fx*fy)):
        raw = source[rows, cols]
        valid &= (coefficient == 0) | ((raw > 0) & (raw < SATURATED))
        signal += coefficient * raw
        correlation += coefficient * coefficient
    return (signal - PEDESTAL) / WHITE, correlation, valid


def fuse(output, frames, accepted, motion, models):
    h, w = frames[0].shape
    result = np.memmap(output, dtype='<u2', mode='w+', shape=(h, w))
    targets = np.flatnonzero(accepted[1:]) + 1
    counts = np.zeros(len(frames), dtype=np.int64)
    x = np.arange(w // 2, dtype=np.float32)
    for phase, model in enumerate(models):
        py, px = divmod(phase, 2)
        ref = frames[0][py::2, px::2]
        destination = result[py::2, px::2]
        for first in range(0, h // 2, ROWS):
            stop = min(h // 2, first + ROWS)
            # Keep a one-cell halo for the local residual test across strip boundaries.
            top, bottom = max(0, first - 1), min(h // 2, stop + 1)
            code = ref[top:bottom]
            reference = (code.astype(np.float32) - PEDESTAL) / WHITE
            acc = reference.copy()
            weight = np.ones_like(acc)
            if model is not None:
                gx = (2*x + px - 7.5) / 16
                gy = (2*np.arange(top, bottom, dtype=np.float32) + py - 7.5) / 16
                vr, inside = observed_variance(model, reference)
                valid_ref = inside & (code > 0) & (code < SATURATED)
                for f in targets:
                    dx = .5 * sample_mesh(motion[f, :, :, 0], gx, gy).astype(np.float32)
                    dy = .5 * sample_mesh(motion[f, :, :, 1], gx, gy).astype(np.float32)
                    moving, scale, valid = warp_phase(frames[f][py::2, px::2], dx, dy, top, x)
                    vm, inside = observed_variance(model, moving)
                    var = vr + vm * scale
                    delta2 = (reference - moving) ** 2 / var
                    valid &= inside & valid_ref
                    energy = cv2.boxFilter(np.where(valid, delta2, 0), -1, (3, 3), normalize=False)
                    support = cv2.boxFilter(valid.astype(np.float32), -1, (3, 3), normalize=False)
                    local = energy / np.maximum(1, support)
                    confidence = np.clip((16 - delta2) / 12, 0, 1) * np.clip((6.25 - local) / 4, 0, 1)
                    contribution = np.where(valid, confidence, 0)
                    counts[f] += np.count_nonzero(contribution[first-top:stop-top])
                    acc += moving * contribution
                    weight += contribution
            merged = np.rint(acc[first-top:stop-top] / weight[first-top:stop-top] * WHITE)
            destination[first:stop] = np.clip(merged, 0, WHITE).astype(np.uint16)
    result.flush()
    return counts.tolist()


def process_group(job, spec, group, index, runtime):
    w, h = spec['width'], spec['height']
    frames = [np.memmap(job / name, dtype='<u2', mode='r', shape=(h, w)) for name in group['frames']]
    accepted = np.r_[np.uint8(1), np.zeros(len(frames) - 1, dtype=np.uint8)]
    motion, models, phases = None, [None] * 4, []
    failure = None
    if len(frames) > 1:
        try:
            cfa = spec['cfa']
            metas = [SimpleNamespace(cfa=cfa, wb=tuple(wb['RGB'.index(color)] for color in cfa))
                     for wb in group['whiteBalance']]
            stage, native = runtime
            params = registration_parameters(w, h, group['iso'], WHITE, linear_guide=True)

            def load_codes(i):
                return np.minimum(np.maximum(frames[i], PEDESTAL) - PEDESTAL, WHITE)

            aligned, _, _, _, _ = align_frames(stage, native, frames, metas, params, False, WHITE,
                                               group['iso'], load_codes=load_codes)
            accepted, motion = motion_grids(aligned, w, h, len(frames))
            curves = estimate(w, h, accepted, motion, lambda i: (Samples(frames[i], False),
                              Samples(frames[i], True)), min_frames=2)
            models, phases = zip(*(measured_curve(pairs) for pairs in curves))
        except (OSError, ValueError, RuntimeError, cv2.error, np.linalg.LinAlgError) as error:
            failure = str(error)
    counts = fuse(job / f'superraw-{index}.u16', frames, accepted, motion, models)
    return dict(frames=len(frames), aligned=int(accepted.sum()), phases=phases,
                supportSamples=counts, fallback=failure or ('no_temporal_support' if not any(counts) else None))


def main(job):
    started = monotonic()
    spec = json.loads((job / 'superraw.json').read_text(encoding='utf-8'))
    runtime = registration_module(Path(os.environ['JTL_LIB']))
    summary = [process_group(job, spec, group, i, runtime) for i, group in enumerate(spec['groups'])]
    report = dict(source='same_capture_aligned_RAW', groups=summary, ms=round(1000*(monotonic()-started)))
    (job / 'superraw-noise.json').write_text(json.dumps(report, allow_nan=False), encoding='utf-8')
    print('SUPERRAW_TEMPORAL', json.dumps(report), flush=True)


if __name__ == '__main__':
    main(Path(sys.argv[1]))
