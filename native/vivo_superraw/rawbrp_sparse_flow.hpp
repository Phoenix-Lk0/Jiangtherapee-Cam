#pragma once

#include <cstdint>

namespace rawbrp {

struct FlowPoint {
    float x, y;
};

struct FlowPlane {
    const uint8_t* data;
    int width, height, pitch;
};

namespace sparse_flow {
constexpr int side = 11;
constexpr int maximum_level = 4;
constexpr float radius = 5.f;
constexpr float scale = 1.f / 1048576.f;

struct Gradient {
    int16_t x, y;
};

struct PatchPosition {
    int x, y;
    int weights[4];
};

inline int floor_index(float value) {
    const int index = static_cast<int>(value);
    return index - (value < index);
}

inline PatchPosition patch_position(FlowPoint top_left) {
    const int x = floor_index(top_left.x), y = floor_index(top_left.y);
    const float fx = top_left.x - float(x), fy = top_left.y - float(y);
    const float left = 1.f - fx, top = 1.f - fy;
    const int a = int(left * top * 16384.f + .5f);
    const int b = int(fx * top * 16384.f + .5f);
    const int c = int(left * fy * 16384.f + .5f);
    return {x, y, {a, b, c, 16384 - a - b - c}};
}

inline bool padded_patch_fits(PatchPosition pos, FlowPlane plane) {
    return pos.x >= -side && pos.y >= -side && pos.x < plane.width && pos.y < plane.height;
}

inline int sample_intensity(const uint8_t* row, const uint8_t* next, const int* w, int x) {
    // The vector multiply reads the residual tap as unsigned. Rounding can make it -1.
    const int residual_weight = x < 8 ? int(uint16_t(w[3])) : w[3];
    return (row[0] * w[0] + row[1] * w[1] + next[0] * w[2] + next[1] * residual_weight + 256) >> 9;
}

inline Gradient sample_gradient(const int16_t* row, const int16_t* next, const int* w) {
    return {
        int16_t((row[0]*w[0] + row[2]*w[1] + next[0]*w[2] + next[2]*w[3] + 8192) >> 14),
        int16_t((row[1]*w[0] + row[3]*w[1] + next[1]*w[2] + next[3]*w[3] + 8192) >> 14),
    };
}

struct Sum {
    float lanes[4]{};
    float tail = 0.f;

    float value() const {
        return (((lanes[0] + lanes[1]) + lanes[2]) + lanes[3] + tail) * scale;
    }
};

inline void track_point(FlowPlane reference, FlowPlane target, const int16_t* gradients,
                        int gradient_pitch, FlowPoint original, FlowPoint& next, uint8_t& valid,
                        int level, int max_level, int iterations = 30) {
    const float factor = 1.f / float(1 << level);
    const FlowPoint source{original.x * factor, original.y * factor};
    next = level == max_level ? source : FlowPoint{next.x * 2.f, next.y * 2.f};
    const auto position = patch_position({source.x - radius, source.y - radius});
    if (!padded_patch_fits(position, reference)) {
        if (level == 0) valid = 0;
        return;
    }

    Gradient patch_gradient[side][side];
    int16_t patch_intensity[side][side];
    Sum xx, xy, yy;
    for (int y = 0; y < side; ++y) {
        const auto* row = reference.data + (position.y + y) * reference.pitch + position.x;
        const auto* grad = gradients + (position.y + y) * gradient_pitch + 2 * position.x;
        for (int x = 0; x < side; ++x) {
            patch_intensity[y][x] = int16_t(sample_intensity(row + x, row + reference.pitch + x,
                                                            position.weights, x));
            patch_gradient[y][x] = sample_gradient(grad + 2 * x, grad + gradient_pitch + 2 * x, position.weights);
        }
        // Keep the vector lanes separate until the window has been accumulated.
        for (int x = 0; x < side; ++x) {
            const auto g = patch_gradient[y][x];
            float& sum_xx = x < 8 ? xx.lanes[x % 4] : xx.tail;
            float& sum_xy = x < 8 ? xy.lanes[x % 4] : xy.tail;
            float& sum_yy = x < 8 ? yy.lanes[x % 4] : yy.tail;
            sum_xx += float(g.x * g.x);
            sum_xy += float(g.x * g.y);
            sum_yy += float(g.y * g.y);
        }
    }
    const float a = xx.value(), b = xy.value(), c = yy.value();
    const float det = c * a - b * b;
    const float diff = a - c;
    const float discriminant = diff * diff + b * (4.f * b);
    const float min_eigen = (c + a - __builtin_sqrtf(discriminant)) / float(2 * side * side);
    if (det < 0x1p-23f || min_eigen < .0001f) {
        if (level == 0) valid = 0;
        return;
    }

    const float inverse = 1.f / det;
    FlowPoint top_left{next.x - radius, next.y - radius};
    FlowPoint previous{};
    for (int iteration = 0; iteration < iterations; ++iteration) {
        const auto target_position = patch_position(top_left);
        if (!padded_patch_fits(target_position, target)) {
            if (level == 0) valid = 0;
            break;
        }
        Sum residual_x, residual_y;
        for (int y = 0; y < side; ++y) {
            const auto* row = target.data + (target_position.y + y) * target.pitch + target_position.x;
            int rx[side], ry[side];
            for (int x = 0; x < side; ++x) {
                const int intensity = sample_intensity(row + x, row + target.pitch + x,
                                                       target_position.weights, x);
                const int residual = intensity - patch_intensity[y][x];
                rx[x] = residual * patch_gradient[y][x].x;
                ry[x] = residual * patch_gradient[y][x].y;
            }
            for (int x = 0; x < 4; ++x) {
                residual_x.lanes[x] += float(rx[x] + rx[x + 4]);
                residual_y.lanes[x] += float(ry[x] + ry[x + 4]);
            }
            for (int x = 8; x < side; ++x) {
                residual_x.tail += float(rx[x]);
                residual_y.tail += float(ry[x]);
            }
        }
        const float bx = residual_x.value(), by = residual_y.value();
        const FlowPoint step{inverse * (b * by - c * bx), inverse * (b * bx - a * by)};
        top_left.x += step.x;
        top_left.y += step.y;
        next = {radius + top_left.x, radius + top_left.y};
        if (step.x * step.x + step.y * step.y <= .01f * .01f) break;
        if (iteration && __builtin_fabsf(previous.x + step.x) < .01 &&
                         __builtin_fabsf(previous.y + step.y) < .01) {
            next.x -= .5f * step.x;
            next.y -= .5f * step.y;
            break;
        }
        previous = step;
    }
}
} // namespace sparse_flow
} // namespace rawbrp
