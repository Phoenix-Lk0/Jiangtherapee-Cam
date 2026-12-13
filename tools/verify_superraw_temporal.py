"""Exercise observed-only noise models on reproducible Bayer burst fixtures."""

import argparse
import json
from pathlib import Path
import sys

import cv2
import numpy as np


ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / 'mobile-jsr-sf'), str(ROOT / 'mobile-jtl/jtl')]
from neif_aligned import estimate
from superraw_temporal import PEDESTAL, WHITE, Samples, fuse, measured_curve


def data():
    rng = np.random.default_rng(1238)
    w, h = 1024, 768
    yy, xx = np.indices((h, w), dtype=np.float32)
    phase = (yy.astype(np.int32) % 2) * 2 + (xx.astype(np.int32) % 2)
    levels = np.array([.003, .012, .02, .032, .052, .083, .13, .17, .22, .29, .36, .48, .69, .86, 1.2, 1.7])
    bars = (xx.astype(np.int32) // 128 + 8 * (yy.astype(np.int32) // 384))
    # Add sparse texture for a real registration solve and retain broad flat interiors.
    stripe = (yy % 128) < 22
    texture = cv2.resize(rng.uniform(.15, .95, size=(32, 45)).astype(np.float32), (w, h))
    scene = np.where(stripe, texture, levels[bars]) * np.array([.86, 1.00, 1.04, .92])[phase]
    shot = np.array([5.9e-5, 5.0e-5, 5.4e-5, 6.1e-5])[phase]
    read = np.array([1.2e-6, 1.4e-6, 1.5e-6, 1.8e-6])[phase]

    def frame(signal):
        pixels = rng.poisson(signal / shot) * shot + rng.normal(0, np.sqrt(read))
        return (PEDESTAL + np.minimum(WHITE, np.rint(pixels * WHITE))).astype('<u2')

    groups = [[frame(scene * ratio) for _ in range(count)] for ratio, count in ((1., 4), (.5, 2), (.25, 1))]
    return scene, phase, shot, read, groups


def main(output):
    output.mkdir(parents=True, exist_ok=True)
    scene, phase, shot, read, groups = data()
    h, w = scene.shape
    spec = dict(width=w, height=h, cfa='BGGR', groups=[])
    for i, frames in enumerate(groups):
        paths = [f'temporal-{i}-{f}.u16' for f in range(len(frames))]
        for name, values in zip(paths, frames):
            values.tofile(output / name)
        spec['groups'].append(dict(frames=paths, iso=800, whiteBalance=[[1.] * 3] * len(frames)))
    (output / 'superraw.json').write_text(json.dumps(spec), encoding='utf8')
    results = []
    for i, frames in enumerate(groups):
        motion = np.zeros((len(frames), (h + 15) // 16, (w + 15) // 16, 2), np.float32)
        accepted = np.ones(len(frames), dtype=np.uint8)
        pairs = estimate(w, h, accepted, motion, lambda f: (Samples(frames[f], False), Samples(frames[f], True)),
                         min_frames=2)
        assert np.count_nonzero([bool(p) for p in pairs]) == (4 if i < 2 else 0)
        models, report = zip(*(measured_curve(p) for p in pairs))
        path = output / f'host-merged-{i}.u16'
        counts = fuse(path, frames, accepted, motion, models)
        merged = np.fromfile(path, '<u2').reshape(h, w).astype(np.int32)
        base = np.maximum(0, frames[0].astype(np.int32) - PEDESTAL)
        if i == 2:
            assert np.array_equal(base, merged) and not any(counts)
        clean = np.minimum(scene * (2. ** -i), 1) * WHITE
        region = (scene * (2. ** -i) > .01) & (scene * (2. ** -i) < .80)
        rms = [float(np.sqrt(np.mean((plane[region] - clean[region]) ** 2))) for plane in (base, merged)]
        if i < 2:
            assert rms[1] < rms[0] * .88, rms
            for p, stats in enumerate(report):
                assert abs(stats['shot'] / shot[phase == p][0] - 1) < .50, stats
                assert abs(stats['readVariance'] / read[phase == p][0] - 1) < .50, stats
            assert np.all(merged[frames[0] == PEDESTAL + WHITE] == WHITE)
        results.append(dict(phaseReport=report, support=counts, rmsDN=rms))
    # A changed patch must not pull a present object toward a different frame's signal.
    frames = [plane.copy() for plane in groups[0]]
    for target in frames[1:]:
        target[200:240, 400:440] = PEDESTAL + int(.7 * WHITE)
    curves = estimate(w, h, np.ones(4, np.uint8), motion.repeat(4, axis=0),
                      lambda f: (Samples(frames[f], False), Samples(frames[f], True)), min_frames=2)
    models = [measured_curve(p)[0] for p in curves]
    path = output / 'host-motion.u16'
    fuse(path, frames, np.ones(4, np.uint8), motion.repeat(4, axis=0), models)
    assert np.array_equal(np.fromfile(path, '<u2').reshape(h, w)[204:236, 404:436],
                          frames[0][204:236, 404:436] - PEDESTAL)
    report = dict(groups=results, changedPatchPreserved=True, trueShot=shot[0, :2].tolist(), width=w, height=h)
    (output / 'host-verification.json').write_text(json.dumps(report, indent=2), encoding='utf8')
    print('RMS before/after (DN):', [result['rmsDN'] for result in results])


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path)
    main(parser.parse_args().output)
