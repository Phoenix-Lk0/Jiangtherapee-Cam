"""Port the JSRFast green-guide structure tensor and Gaussian RAW footprint."""

import torch
import torch.nn.functional as F

SAMPLINGS = ("tent", "fast-steered", "fast-isotropic")
TAPS = (-1, 0, 1, 2)


def inverse_covariance(reference, cfa, source_origin=(0, 0), *, isotropic=False):
    """Return native-grid (xx, xy, yy) precision coefficients from frame zero."""
    height, width = reference.shape[-2:]
    if isotropic:
        diagonal = torch.full_like(reference, 1 / .09)
        return torch.stack((diagonal, torch.zeros_like(diagonal), diagonal), 1)

    y = torch.arange(height, device=reference.device) + source_origin[0]
    x = torch.arange(width, device=reference.device) + source_origin[1]
    phase = (y[:, None] % 2) * 2 + x % 2
    green = cfa[:, phase] == 1
    padded = F.pad(reference[:, None], (1, 1, 1, 1), mode="reflect")[:, 0]
    axial = (padded[:, :-2, 1:-1] + padded[:, 2:, 1:-1]
             + padded[:, 1:-1, :-2] + padded[:, 1:-1, 2:]) * .25
    guide = torch.where(green, reference, axial)
    guide = F.pad(guide[:, None], (1, 1, 1, 1), mode="reflect")[:, 0]
    gx = ((guide[:, :-2, 2:] - guide[:, :-2, :-2])
          + 2 * (guide[:, 1:-1, 2:] - guide[:, 1:-1, :-2])
          + guide[:, 2:, 2:] - guide[:, 2:, :-2]) * .25
    gy = ((guide[:, 2:, :-2] - guide[:, :-2, :-2])
          + 2 * (guide[:, 2:, 1:-1] - guide[:, :-2, 1:-1])
          + guide[:, 2:, 2:] - guide[:, :-2, 2:]) * .25
    tensor = F.pad(torch.stack((gx.square(), gx * gy, gy.square()), 1),
                   (1, 1, 1, 1), mode="reflect")
    summed = sum(tensor[..., dy:dy + height, dx:dx + width]
                 for dy in range(3) for dx in range(3))
    xx, xy, yy = summed.unbind(1)
    trace = xx + yy
    det = xx * yy - xy.square()
    half_gap = (trace.square() * .25 - det).clamp_min(0).sqrt()
    l1 = (trace * .5 + half_gap).clamp_min(1e-12)
    l2 = (trace * .5 - half_gap).clamp_min(0)
    orientation = 1 + ((l1 - l2) / (l1 + l2 + 1e-12)).clamp(0, 1).sqrt()
    cross = (.12 * (1 - .25 * orientation)).square().clamp_min(.04).reciprocal()
    along = (.12 * (1 + 1.5 * orientation)).square().clamp_min(.04).reciprocal()
    xy_squared = xy.square()
    use_second = (l1 - yy).square() + xy_squared > xy_squared + (l1 - xx).square()
    vx = torch.where(use_second, l1 - yy, xy)
    vy = torch.where(use_second, xy, l1 - xx)
    norm = torch.sqrt(vx.square() + vy.square())
    direction_valid = norm > 1e-6 * l1
    vx = torch.where(direction_valid, vx / norm.clamp_min(1e-30), 1.)
    vy = torch.where(direction_valid, vy / norm.clamp_min(1e-30), 0.)
    delta = cross - along
    isotropic = (trace <= 1e-12) | (2 * half_gap <= 1e-6 * trace)
    return torch.stack((torch.where(isotropic, 1 / .09, along + delta * vx.square()),
                        torch.where(isotropic, 0., delta * vx * vy),
                        torch.where(isotropic, 1 / .09, along + delta * vy.square())), 1)


def gaussian_moments(raw, kinds, cfa, sx, sy, covariance, confidence, selected, source_origin,
                     *, compute_c, hdr):
    """Accumulate the N7 moments over Fast's 4x4 source footprint.

    Censoring depends on the total uncensored mass at each output color.
    Reduce the taps into uncensored, other censored and upper-support moments
    before evaluating that gate. C retains the original mass of censored taps.
    """
    batch, _, height, width = raw.shape
    base_x, base_y = sx.floor(), sy.floor()
    origin_y, origin_x = source_origin
    planes = raw.flatten(2)
    flags = kinds.flatten(2)
    mxx, mxy, myy = covariance.unbind(1)
    colors = torch.arange(3, device=raw.device)[None, None, :, None, None]
    support = torch.tensor([i != 0 for i in selected], device=raw.device)[None, :, None, None, None]
    shape = (batch, 3, *sx.shape[-2:])
    moment_shape = (4, *shape)
    ungated = raw.new_zeros(moment_shape)
    upper_support = raw.new_zeros(moment_shape)
    uncensored_weight = raw.new_zeros(shape)
    if hdr:
        other_censored = raw.new_zeros(moment_shape)
    if compute_c:
        censor_weight = raw.new_zeros(shape)
    for dy in TAPS:
        for dx in TAPS:
            px, py = base_x + dx, base_y + dy
            ox, oy = px - sx, py - sy
            lx, ly = px - origin_x, py - origin_y
            inside = (lx >= 0) & (lx < width) & (ly >= 0) & (ly < height)
            ix, iy = lx.clamp(0, width - 1).long(), ly.clamp(0, height - 1).long()
            index = (iy * width + ix).flatten(2)
            kind = flags.gather(2, index).reshape_as(sx)
            valid = inside & (kind <= 2)
            value = torch.where(valid, planes.gather(2, index).reshape_as(sx), 0.)
            phase = ((iy + origin_y) % 2) * 2 + (ix + origin_x) % 2
            colour = cfa.gather(1, phase.flatten(1)).reshape_as(phase)
            match = colour[:, :, None] == colors
            quadratic = mxx[:, None] * ox.square() + 2 * mxy[:, None] * ox * oy + myy[:, None] * oy.square()
            spatial = torch.exp(-.5 * quadratic) * valid
            share = spatial[:, :, None] * (match if confidence is None else torch.where(match, confidence, 0.))
            uncensored = (kind == 0)[:, :, None]
            upper = support & (kind == 1)[:, :, None]
            censored = ((kind == 1) | (kind == 2))[:, :, None]
            uncensored_weight = uncensored_weight + (share * uncensored).sum(1)
            if compute_c:
                censor_weight = censor_weight + (share * censored).sum(1)
            if hdr:
                other_censored = other_censored + reduce_moments(share * (censored & ~upper), value, ox, oy)
                regular = uncensored
            else:
                regular = ~upper
            ungated = ungated + reduce_moments(share * regular, value, ox, oy)
            upper_support = upper_support + reduce_moments(share * upper, value, ox, oy)

    sufficient = uncensored_weight > .25
    if hdr:
        moments = ungated + torch.where(sufficient, 0., other_censored + upper_support)
    else:
        decay = torch.where(sufficient, torch.exp(-4 * uncensored_weight), 1.)
        moments = ungated + upper_support * decay
    out = dict(zip(("W", "S", "MX", "MY"), moments.unbind(0)))
    if compute_c:
        out["C"] = censor_weight
    return out


def reduce_moments(share, value, ox, oy):
    return torch.stack((share.sum(1), (share * value[:, :, None]).sum(1),
                        (share * (2 * ox)[:, :, None]).sum(1),
                        (share * (2 * oy)[:, :, None]).sum(1)))
