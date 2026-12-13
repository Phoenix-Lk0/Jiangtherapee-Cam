#pragma once

#include <cmath>
#include <cstddef>
#include <cstdint>

#if defined(__aarch64__)
#include <arm_neon.h>
#endif

namespace superraw {
namespace corner_detail {

struct GradientProducts {
    int xx, yy, xy;
};

inline void gradient_products(const uint8_t* top, const uint8_t* center, const uint8_t* bottom,
                              int width, GradientProducts* output) {
    const auto store = [&](int x, int left, int right) {
        const int dx = top[right] - top[left] + 2 * (center[right] - center[left]) +
                       bottom[right] - bottom[left];
        const int dy = bottom[left] - top[left] + 2 * (bottom[x] - top[x]) +
                       bottom[right] - top[right];
        output[x] = {(dx * dx) >> 5, (dy * dy) >> 5, (dx * dy) >> 5};
    };
    // Derivatives reflect at the boundary. Smoothing below repeats the edge.
    store(0, 1, 1);
    for (int x = 1; x < width - 1; ++x) store(x, x - 1, x + 1);
    store(width - 1, width - 2, width - 2);
}

inline int rounded_half_sum(int a, int b) {
    return (a + b + 1) >> 1;
}

inline int smooth(const GradientProducts* top, const GradientProducts* center,
                  const GradientProducts* bottom, int x, int left, int right,
                  int GradientProducts::* component) {
    const int corners = rounded_half_sum(rounded_half_sum(top[left].*component, top[right].*component),
                                         rounded_half_sum(bottom[left].*component, bottom[right].*component));
    const int edges = rounded_half_sum(rounded_half_sum(top[x].*component, bottom[x].*component),
                                       rounded_half_sum(center[left].*component, center[right].*component));
    return (center[x].*component + 7 * rounded_half_sum(corners, edges)) >> 3;
}

inline void response_row(const GradientProducts* top, const GradientProducts* center,
                         const GradientProducts* bottom, int width, uint16_t* output) {
    const auto tensor = [&](int x) {
        const int left = x > 0 ? x - 1 : 0;
        const int right = x < width - 1 ? x + 1 : width - 1;
        return GradientProducts{
            smooth(top, center, bottom, x, left, right, &GradientProducts::xx) >> 1,
            smooth(top, center, bottom, x, left, right, &GradientProducts::yy) >> 1,
            smooth(top, center, bottom, x, left, right, &GradientProducts::xy),
        };
    };
    int x = 0;
#if defined(__aarch64__)
    for (; x + 4 <= width; x += 4) {
        alignas(16) int32_t sums[4], radicands[4];
        for (int lane = 0; lane < 4; ++lane) {
            const auto t = tensor(x + lane);
            const int delta = t.xx - t.yy;
            sums[lane] = t.xx + t.yy;
            radicands[lane] = delta * delta + t.xy * t.xy;
        }
        const auto root = vsqrtq_f32(vaddq_f32(vcvtq_f32_s32(vld1q_s32(radicands)), vdupq_n_f32(.5f)));
        const auto value = vsubq_s32(vld1q_s32(sums), vcvtq_s32_f32(root));
        vst1_u16(output + x, vqmovun_s32(value));
    }
#endif
    for (; x < width; ++x) {
        const auto t = tensor(x);
        const int delta = t.xx - t.yy;
        const int root = int(std::sqrt(float(delta * delta + t.xy * t.xy) + .5f));
        const int value = t.xx + t.yy - root;
        output[x] = value > 0 ? uint16_t(value) : 0;
    }
}

}  // namespace corner_detail

// The guide has at least two rows and columns. Strides are in elements.
inline void global_corner_response(const uint8_t* guide, int width, int height,
                                   std::ptrdiff_t guide_stride, uint16_t* response,
                                   std::ptrdiff_t response_stride, corner_detail::GradientProducts* scratch) {
    const auto row = [&](int y) { return guide + y * guide_stride; };
    const auto products = [&](int y) { return scratch + std::ptrdiff_t(y % 3) * width; };
    const auto prepare = [&](int y) {
        const int top = y > 0 ? y - 1 : 1;
        const int bottom = y < height - 1 ? y + 1 : height - 2;
        corner_detail::gradient_products(row(top), row(y), row(bottom), width, products(y));
    };
    prepare(0);
    for (int y = 0; y < height; ++y) {
        const int top = y > 0 ? y - 1 : 0;
        const int bottom = y < height - 1 ? y + 1 : height - 1;
        if (bottom != y) prepare(bottom);
        corner_detail::response_row(products(top), products(y), products(bottom), width,
                                    response + y * response_stride);
    }
}

struct GlobalCorner {
    uint16_t x, y, score;
};

struct GlobalCornerThreshold {
    int target;
    float attenuation;
};

inline GlobalCornerThreshold global_corner_threshold(int density, int above_initial_threshold,
                                                     float candidate_scale, int subsampling) {
    const int low = int(candidate_scale * 900.f / float(subsampling));
    int target = low;
    if (density > 2) {
        const int high = int(candidate_scale * 5500.f / float(subsampling));
        target = density >= 22 ? high : low + ((density - 2) * (high - low) + 10) / 20;
    }
    const int start = 1000 / subsampling;
    const int end = 10000 / subsampling;
    float attenuation = 1.f;
    if (above_initial_threshold <= start) {
        attenuation = .6814f;
    } else if (above_initial_threshold < end) {
        attenuation = float(above_initial_threshold - start) * .3186f / float(end - start) + .6814f;
    }
    return {target, attenuation};
}

inline int global_corner_attenuated_peak(float& quality, int peak, float attenuation) {
    quality *= attenuation;
    const int threshold = int(quality * float(peak));
    return threshold > 0 ? threshold : 1;
}

// Stock tightens the existing peak list in place when its count exceeds the cap.
inline int global_corner_cap_candidates(GlobalCorner* candidates, int count, int limit, int density,
                                        uint32_t peak, uint32_t threshold) {
    if (count <= limit) return count;
    uint32_t cutoff = count / 2 >= limit ? uint32_t(density) : threshold;
    const uint32_t range = peak - cutoff;
    uint32_t intervals = range > 32 ? range : 32;
    if (density >= 35) {
        intervals = 32;
    } else if (density > 4) {
        intervals = uint32_t(int32_t((intervals - 32) * uint32_t(35 - density) + 15) / 31 + 32);
    }
    for (int pass = 0; pass < 300; ++pass) {
        const uint32_t step = peak - cutoff;
        cutoff += step >= intervals ? step / intervals : 1;
        int kept = 0;
        for (int i = 0; i < count; ++i) {
            if (candidates[i].score > cutoff) candidates[kept++] = candidates[i];
        }
        if (kept <= limit) return kept;
        count = kept;
    }
    return 0;
}

// Stock scans one worker's row range and retains ties in a 3x3 neighborhood.
inline std::size_t global_corner_candidates(const uint16_t* response, int width, int height,
                                            const uint8_t* mask, int begin, int end, uint16_t threshold,
                                            GlobalCorner* output, std::size_t capacity) {
    std::size_t count = 0;
    for (int y = begin > 0 ? begin : 1; y < end && y < height - 1; ++y) {
        const auto* middle = response + std::ptrdiff_t(y) * width;
        const auto* above = middle - width;
        const auto* below = middle + width;
        for (int x = 1; x < width - 1; ++x) {
            const uint16_t score = middle[x];
            if (score >= threshold && (!mask || mask[std::ptrdiff_t(y) * width + x]) &&
                score >= middle[x - 1] && score >= middle[x + 1] &&
                score >= above[x - 1] && score >= above[x] && score >= above[x + 1] &&
                score >= below[x - 1] && score >= below[x] && score >= below[x + 1]) {
                if (count == capacity) return count;
                output[count++] = {uint16_t(x), uint16_t(y), score};
            }
        }
        if (capacity - count < std::size_t(width)) break;
    }
    return count;
}

// The stock descending counting sort visits later peaks first at equal scores.
inline void global_corner_order(const GlobalCorner* candidates, int count, int* order, int* histogram) {
    if (count <= 0) return;
    uint16_t low = candidates[0].score;
    uint16_t high = low;
    for (int i = 1; i < count; ++i) {
        const uint16_t score = candidates[i].score;
        if (score < low) low = score;
        if (score > high) high = score;
    }
    for (int score = low; score <= high; ++score) histogram[score] = 0;
    for (int i = 0; i < count; ++i) ++histogram[candidates[i].score];
    for (int score = int(low) + 1; score <= high; ++score) histogram[score] += histogram[score - 1];
    for (int i = count - 1; i >= 0; --i) order[count - histogram[candidates[i].score]--] = i;
}

struct GlobalCornerPoint {
    float x, y;
};

inline int global_corner_grid_extent(int extent, int distance) {
    return ((65536 / distance) * (extent + distance - 1)) >> 16;
}

// A cell links to already selected points. Scratch has one head per cell and
// one link per possible output point.
inline int global_corner_select(const GlobalCorner* candidates, int count, const int* order,
                                int width, int height, int distance, int maximum,
                                GlobalCornerPoint* output, int* heads, int* links) {
    const int limit = maximum > 0 && maximum < count ? maximum : count;
    if (distance <= 0) {
        for (int i = 0; i < limit; ++i) {
            const auto& point = candidates[order[i]];
            output[i] = {float(point.x), float(point.y)};
        }
        return limit;
    }
    const int reciprocal = 65536 / distance;
    const int columns = global_corner_grid_extent(width, distance);
    const int rows = global_corner_grid_extent(height, distance);
    for (int i = 0; i < columns * rows; ++i) heads[i] = -1;
    const int radius_squared = distance * distance;
    int kept = 0;
    for (int i = 0; i < count && kept < limit; ++i) {
        const auto& point = candidates[order[i]];
        const int cell_x = (int(point.x) * reciprocal) >> 16;
        const int cell_y = (int(point.y) * reciprocal) >> 16;
        const int first_x = cell_x > 0 ? cell_x - 1 : 0;
        const int first_y = cell_y > 0 ? cell_y - 1 : 0;
        const int last_x = cell_x + 1 < columns ? cell_x + 1 : columns - 1;
        const int last_y = cell_y + 1 < rows ? cell_y + 1 : rows - 1;
        bool overlaps = false;
        for (int y = first_y; y <= last_y && !overlaps; ++y) {
            for (int x = first_x; x <= last_x && !overlaps; ++x) {
                for (int j = heads[y * columns + x]; j >= 0; j = links[j]) {
                    const int dx = int(point.x) - int(output[j].x);
                    const int dy = int(point.y) - int(output[j].y);
                    if (dx * dx + dy * dy < radius_squared) {
                        overlaps = true;
                        break;
                    }
                }
            }
        }
        if (overlaps) continue;
        auto& head = heads[cell_y * columns + cell_x];
        output[kept] = {float(point.x), float(point.y)};
        links[kept] = head;
        head = kept++;
    }
    return kept;
}

struct GlobalCornerSettings {
    float quality;
    float candidate_scale;
    int workers;
    int distance;
};

struct GlobalCornerWorkspace {
    GlobalCorner* candidates;  // 100,000
    int* order;                // 20,000
    int* histogram;            // 65,536
    int* heads;                // At most width * height if spacing falls to one.
    int* links;                // 5,000
};

// SuperRAW supplies a packed 0/255 support mask from the global guide stage.
inline int global_corner_pick(const uint16_t* response, const uint8_t* mask, int width, int height,
                              const GlobalCornerSettings& settings, GlobalCornerPoint* output,
                              GlobalCornerWorkspace scratch) {
    const int area = width * height;
    uint32_t sum = 0;
    int usable = 0;
    int peak = 0;
    for (int i = 0; i < area; ++i) {
        const int score = response[i];
        sum += uint32_t(score);
        if (mask[i]) {
            ++usable;
            if (score > peak) peak = score;
        }
    }
    if (peak == 0) return 0;
    const int density = int(sum / uint32_t(usable));
    int initial = int(settings.quality * float(peak));
    if (initial == 0) initial = 1;
    if (initial >= peak) initial = peak - 1;
    int above = 0;
    for (int i = 0; i < area; ++i) above += response[i] > initial && mask[i];
    const auto plan = global_corner_threshold(density, above, settings.candidate_scale, 1);
    float quality = settings.quality;
    int count = 0;
    int threshold = 1;
    for (int pass = 0; pass < 7; ++pass) {
        threshold = global_corner_attenuated_peak(quality, peak, plan.attenuation);
        count = 0;
        for (int worker = 0; worker < settings.workers; ++worker) {
            count += int(global_corner_candidates(response, width, height, mask, height * worker / settings.workers,
                height * (worker + 1) / settings.workers, uint16_t(threshold), scratch.candidates + count,
                100000 / settings.workers));
        }
        if (threshold == 1 || count > plan.target || double(std::abs(plan.attenuation - 1.f)) < 1e-6) break;
    }
    count = global_corner_cap_candidates(scratch.candidates, count, 20000, density, uint32_t(peak),
                                         uint32_t(threshold));
    global_corner_order(scratch.candidates, count, scratch.order, scratch.histogram);
    const int spacing = settings.distance;
    int kept = global_corner_select(scratch.candidates, count, scratch.order, width, height, spacing,
                                    5000, output, scratch.heads, scratch.links);
    if (spacing > 0 && count > 20 && kept < 50) {
        const int reduced = (kept * spacing + 25) / 50;
        kept = global_corner_select(scratch.candidates, count, scratch.order, width, height,
                                    reduced > 0 ? reduced : 1, 5000, output, scratch.heads, scratch.links);
    }
    return kept;
}

}  // namespace superraw
