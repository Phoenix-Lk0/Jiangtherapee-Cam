#pragma once

#include "rawbrp_dlt.hpp"
#include "rawbrp_homography.hpp"

#include <cstdint>

namespace superraw {

template <class Point>
bool projective_last_collinear(const Point* p) {
    constexpr double epsilon = std::numeric_limits<float>::epsilon();
    for (int i = 1; i < 3; ++i) {
        const double x = p[i].x - p[3].x;
        const double y = p[i].y - p[3].y;
        for (int j = 0; j < i; ++j) {
            const double u = p[j].x - p[3].x;
            const double v = p[j].y - p[3].y;
            const double cross = std::fma(u, y, x * -v);
            if (std::abs(cross) <= ((std::abs(x) + std::abs(y)) + std::abs(u) + std::abs(v)) * epsilon) {
                return true;
            }
        }
    }
    return false;
}

template <class Point>
double projective_orientation(const Point& a, const Point& b, const Point& c) {
    const double ax = a.x, ay = a.y, bx = b.x, by = b.y, cx = c.x, cy = c.y;
    return std::fma(bx, cy, -by * cx) + std::fma(ax, by - cy, ay * -(bx - cx));
}

template <class Point>
bool projective_quad(const Point* moving, const Point* reference) {
    if (projective_last_collinear(moving) || projective_last_collinear(reference)) return false;
    constexpr int triplets[4][3] = {{0, 1, 2}, {1, 2, 3}, {0, 2, 3}, {0, 1, 3}};
    int reversals = 0;
    for (const auto& t : triplets) {
        reversals += projective_orientation(moving[t[0]], moving[t[1]], moving[t[2]]) *
                     projective_orientation(reference[t[0]], reference[t[1]], reference[t[2]]) < 0.;
    }
    return reversals == 0 || reversals == 4;
}

template <class Point>
bool projective_sample(const Point* moving, const Point* reference, int count, uint64_t& rng,
                       Point (&subset_moving)[4], Point (&subset_reference)[4], int (&indices)[4]) {
    constexpr int maximum_draws = 10000;
    for (int draw = 0; draw < maximum_draws; ++draw) {
        for (int i = 0; i < 4; ++i) {
            int index;
            bool duplicate;
            do {
                rng = uint64_t(uint32_t(rng)) * 0xf83f630aULL + (rng >> 32);
                index = uint32_t(rng) % uint32_t(count);
                duplicate = false;
                for (int j = 0; j < i; ++j) duplicate |= indices[j] == index;
            } while (duplicate);
            indices[i] = index;
            subset_moving[i] = moving[index];
            subset_reference[i] = reference[index];
        }
        if (projective_quad(subset_moving, subset_reference)) return true;
    }
    return false;
}

template <class Point>
int projective_score(const Point* moving, const Point* reference, int count, const double* model, uint8_t* mask) {
    constexpr float limit = float(kGlobalReprojectionThreshold * kGlobalReprojectionThreshold);
    float h[8];
    for (int i = 0; i < 8; ++i) h[i] = float(model[i]);
    int inliers = 0;
    for (int i = 0; i < count; ++i) {
        const float x = moving[i].x, y = moving[i].y;
        const float w = 1.f / (std::fma(h[6], x, h[7] * y) + 1.f);
        const float dx = std::fma(w, std::fma(h[0], x, h[1] * y) + h[2], -reference[i].x);
        const float dy = std::fma(w, std::fma(h[3], x, h[4] * y) + h[5], -reference[i].y);
        mask[i] = std::fma(dx, dx, dy * dy) <= limit;
        inliers += mask[i];
    }
    return inliers;
}

template <class Point, class Hypot, class Log, class Pow, class Trial>
int projective_consensus(const Point* moving, const Point* reference, int count, double* winner,
                         uint8_t* best_mask, uint8_t* trial_mask, Hypot hypot, Log log, Pow pow, Trial observe) {
    if (count < 4) return 0;
    if (count == 4) {
        if (!projective_dlt(moving, reference, count, winner, hypot)) return 0;
        std::fill_n(best_mask, count, uint8_t(1));
        return count;
    }
    uint64_t rng = UINT64_MAX;
    int best_count = 0;
    int limit = kGlobalRansacIterations;
    constexpr double minimum = std::numeric_limits<double>::min();
    for (int iteration = 0; iteration < limit; ++iteration) {
        Point m[4], r[4];
        int indices[4];
        if (!projective_sample(moving, reference, count, rng, m, r, indices)) break;
        double model[9];
        if (!projective_dlt(m, r, 4, model, hypot)) continue;
        const int found = projective_score(moving, reference, count, model, trial_mask);
        observe(indices, trial_mask, found);
        if (found < 4 || found <= best_count) continue;
        best_count = found;
        std::copy_n(trial_mask, count, best_mask);
        std::copy_n(model, 9, winner);
        const double outliers = double(count - found) / count;
        const double miss = 1. - pow(1. - outliers, 4.);
        if (miss < minimum) break;
        const double numerator = log(1. - double(kGlobalRansacConfidence));
        const double denominator = log(miss);
        if (denominator < 0. && limit * -denominator > -numerator) {
            limit = int(std::round(numerator / denominator));
        }
    }
    return best_count;
}

inline constexpr int kGlobalRefineIterations = 10;
inline constexpr int kGlobalRefineScratchPerPoint = 20;

template <class Point, class Hypot>
bool projective_refit(Point* moving, Point* reference, int count, const uint8_t* mask,
                      double* model, double* scratch, Hypot hypot) {
    int inliers = 0;
    for (int i = 0; i < count; ++i) {
        if (!mask[i]) continue;
        moving[inliers] = moving[i];
        reference[inliers] = reference[i];
        ++inliers;
    }
    if (!projective_dlt(moving, reference, inliers, model, hypot)) return false;
    if (count > 4) {
        projective_refine(moving, reference, inliers, model, kGlobalRefineIterations, scratch, hypot);
    }
    return true;
}

}  // namespace superraw
