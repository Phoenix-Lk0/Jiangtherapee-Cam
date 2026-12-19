"""Sparse, aligned burst noise conditioning for the N7 training pipeline."""

import math

import torch
from torch import nn
from .unfold import flow_at


SIDE = 12
WINDOW = SIDE * 4


def _axis(length, limit, device):
    count = min(length // WINDOW, limit)
    centers = ((torch.arange(count, device=device) + 0.5) * length / count).long()
    origins = (centers - WINDOW // 2).clamp(0, length - WINDOW) & ~1
    return origins[:, None] + 4 * torch.arange(SIDE, device=device)


@torch.no_grad()
def aligned_samples(evidence):
    """Return same-phase samples, squared interpolation mass and pair validity."""
    raw, kinds = evidence["raw"].float(), evidence["kinds"]
    batch, frames, height, width = raw.shape
    if min(height, width) < WINDOW:
        raise ValueError("Temporal noise windows require at least 48 native pixels")
    xs, ys = _axis(width, 12, raw.device), _axis(height, 9, raw.device)
    x, y = torch.broadcast_tensors(xs[None, :, None, :], ys[:, None, :, None])
    windows = xs.shape[0] * ys.shape[0]
    x, y = (v.reshape(windows, SIDE, SIDE) for v in (x, y))
    anchor_x, anchor_y = x[:, 0, 0] + WINDOW // 2, y[:, 0, 0] + WINDOW // 2
    field = evidence["flow"].float().flatten(0, 1)
    shift = flow_at(field, anchor_x[:, None], anchor_y[:, None])[:, :, 0]
    shift = shift[:, :, None, None]
    sx, sy = (x + shift[..., 0]) * .5, (y + shift[..., 1]) * .5
    ix, iy = sx.floor(), sy.floor()
    fx, fy = sx - ix, sy - iy
    bounds = (ix >= 0) & (iy >= 0) & (ix + 1 < width // 2) & (iy + 1 < height // 2)

    phase = raw.new_tensor([0, 1, width, width + 1], dtype=torch.long)[None, :, None, None, None]
    raw_flat, kind_flat = (v.flatten(0, 1).flatten(1) for v in (raw, kinds))
    shape = (batch, frames, 4, windows, SIDE, SIDE)
    samples = raw.new_zeros((batch * frames, 4, windows, SIDE, SIDE))
    squared_mass = torch.zeros_like(fx)
    valid = bounds[:, None]
    for dx, dy, weight in (
        (0, 0, (1 - fx) * (1 - fy)), (1, 0, fx * (1 - fy)),
        (0, 1, (1 - fx) * fy), (1, 1, fx * fy),
    ):
        index = ((iy + dy).clamp(0, height // 2 - 1).long() * width
                 + (ix + dx).clamp(0, width // 2 - 1).long()) * 2
        index = (index[:, None] + phase).flatten(1)
        tapped = raw_flat.gather(1, index).reshape_as(samples)
        kind = kind_flat.gather(1, index).reshape_as(samples)
        valid = valid & ((weight[:, None] == 0) | (kind == 0))
        samples = samples + tapped * weight[:, None]
        squared_mass = squared_mass + weight.square()
    # Reject regions where one local translation would misrepresent the flow.
    for u, v in ((0, 0), (0, WINDOW), (WINDOW, 0), (WINDOW, WINDOW)):
        corner = flow_at(field, x[:, :1, 0] + u, y[:, :1, 0] + v)[:, :, 0]
        steady = (corner[:, :, None, None] - shift).square().sum(-1) <= .25**2
        valid = valid & steady[:, None]

    return (samples.reshape(shape), squared_mass.reshape(batch, frames, 1, windows, SIDE, SIDE),
            valid.reshape(shape))


class TemporalNoiseEncoder(nn.Module):
    """Shared CNN over adjacent pairs with bounded temporal attention."""

    def __init__(self):
        super().__init__()
        self.encode = nn.Sequential(
            nn.Conv2d(13, 8, 1), nn.SiLU(),
            nn.Conv2d(8, 8, 3, padding=1, groups=8), nn.SiLU(),
            nn.Conv2d(8, 8, 1), nn.SiLU(),
        )
        self.attention = nn.Linear(8, 1)
        self.readout = nn.Linear(8, 12)
        nn.init.zeros_(self.attention.weight)
        nn.init.zeros_(self.attention.bias)
        nn.init.zeros_(self.readout.weight)
        nn.init.zeros_(self.readout.bias)

    def forward(self, features, valid, *, attention=True):
        # B x Pairs x Windows x Features x H x W
        b, pairs, windows, channels, h, w = features.shape
        patch = self.encode(features.reshape(-1, channels, h, w))
        patch_valid = valid.reshape(-1, 1, h, w)
        patch = (patch * patch_valid).sum((-2, -1)) / patch_valid.sum((-2, -1)).clamp_min(1)
        patch = patch.reshape(b, pairs, windows, -1)
        usable = valid.sum((-3, -2, -1)) >= (h * w // 4)
        count = usable.sum(1, keepdim=True).clamp_min(1)
        average = usable.to(patch.dtype) / count
        weight = average
        if attention:
            # A fixed uniform component keeps any valid pair from disappearing.
            score = self.attention(patch).squeeze(-1).float().clamp(-2, 2)
            attention_mass = score.exp() * usable
            weighted = attention_mass / attention_mass.sum(1, keepdim=True).clamp_min(1e-6)
            weight = .75 * average + .25 * weighted
        temporal = (patch * weight[..., None]).sum(1)
        supported = usable.any(1)
        pooled = (temporal * supported[..., None]).sum(1) / supported.sum(1, keepdim=True).clamp_min(1)
        output = self.readout(pooled).float()
        return output * supported.any(1, keepdim=True)


def temporal_features(evidence, order=None, *, compress_residual=False):
    raw, mass, valid = aligned_samples(evidence)
    alpha, beta = (evidence[key].float() for key in ("noise_alpha", "noise_beta"))
    if order is not None:
        raw, mass, valid, alpha, beta = (v[:, order] for v in (raw, mass, valid, alpha, beta))
    paired = valid[:, 1:] & valid[:, :-1]
    brightness = ((raw[:, 1:] + raw[:, :-1]) * .5).clamp_min(0)
    a, b = [v[..., None, None, None] for v in (alpha, beta)]
    variance = (a[:, 1:] * brightness + b[:, 1:]) * mass[:, 1:] \
        + (a[:, :-1] * brightness + b[:, :-1]) * mass[:, :-1]
    residual = (raw[:, 1:] - raw[:, :-1]) * variance.clamp_min(1e-12).rsqrt()
    levels = (brightness * 64).log1p()
    coverage = paired.to(levels.dtype)
    interpolation = (mass[:, 1:] + mass[:, :-1]) * .5
    residual = residual.asinh() if compress_residual else residual.clamp(-12, 12)
    features = torch.cat((levels * coverage, residual * coverage, coverage, interpolation), 2)
    return features.transpose(2, 3).contiguous(), paired.any(2, keepdim=True).transpose(2, 3).contiguous()


def conditioned_evidence(evidence, correction, log_limits=None):
    # The scale is in normalized RAW variance units. Zero is the exact EMA baseline.
    a, b, context = correction.split(4, dim=-1)
    limits = (math.log(4),) * 2 if log_limits is None else log_limits
    a, b = (limit * torch.tanh(value / limit) for value, limit in zip((a, b), limits))
    return {**evidence, "noise_alpha": evidence["noise_alpha"] * a[:, None].exp(),
            "noise_beta": evidence["noise_beta"] * b[:, None].exp(),
            "noise_context": .25 * torch.tanh(context)}
