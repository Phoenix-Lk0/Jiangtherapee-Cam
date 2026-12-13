#pragma once

#include "rawbrp_reprojection.hpp"

namespace superraw {

template <class Point>
bool dlt_normalization(const Point* points, int count, double (&center)[2], double (&scale)[2]) {
    center[0] = center[1] = 0.;
    for (int i = 0; i < count; ++i) {
        center[0] += points[i].x;
        center[1] += points[i].y;
    }
    center[0] /= count;
    center[1] /= count;
    double spread[2] = {};
    for (int i = 0; i < count; ++i) {
        spread[0] += std::abs(points[i].x - center[0]);
        spread[1] += std::abs(points[i].y - center[1]);
    }
    constexpr double epsilon = std::numeric_limits<double>::epsilon();
    if (spread[0] < epsilon || spread[1] < epsilon) return false;
    scale[0] = count / spread[0];
    scale[1] = count / spread[1];
    return true;
}

template <class Point>
bool dlt_normal(const Point* moving, const Point* reference, int count,
                double (&normal)[9][9], double (&from_reference)[9], double (&to_moving)[9]) {
    double moving_center[2], reference_center[2], moving_scale[2], reference_scale[2];
    if (count < 4 || !dlt_normalization(moving, count, moving_center, moving_scale) ||
        !dlt_normalization(reference, count, reference_center, reference_scale)) return false;
    for (int i = 0; i < 9; ++i) from_reference[i] = to_moving[i] = 0.;
    for (int i = 0; i < 2; ++i) {
        from_reference[4 * i] = 1. / reference_scale[i];
        from_reference[3 * i + 2] = reference_center[i];
        to_moving[4 * i] = moving_scale[i];
        to_moving[3 * i + 2] = moving_scale[i] * -moving_center[i];
    }
    from_reference[8] = to_moving[8] = 1.;
    for (int i = 0; i < 9; ++i) {
        for (int j = i; j < 9; ++j) normal[i][j] = 0.;
    }
    for (int k = 0; k < count; ++k) {
        const double x = moving_scale[0] * (moving[k].x - moving_center[0]);
        const double y = moving_scale[1] * (moving[k].y - moving_center[1]);
        const double u = reference_scale[0] * -(reference[k].x - reference_center[0]);
        const double v = reference_scale[1] * -(reference[k].y - reference_center[1]);
        const double horizontal[9] = {x, y, 1., 0., 0., 0., u * x, u * y, u};
        const double vertical[9] = {0., 0., 0., x, y, 1., v * x, v * y, v};
        for (int i = 0; i < 9; ++i) {
            for (int j = i; j < 9; ++j) {
                normal[i][j] += std::fma(horizontal[i], horizontal[j], vertical[i] * vertical[j]);
            }
        }
    }
    for (int i = 0; i < 9; ++i) {
        for (int j = i + 1; j < 9; ++j) normal[j][i] = normal[i][j];
    }
    return true;
}

inline void dlt_transform(const double* left, const double* right, double* product) {
    for (int i = 0; i < 3; ++i) {
        for (int j = 0; j < 3; ++j) {
            double value = 0.;
            for (int k = 0; k < 3; ++k) value = std::fma(left[i * 3 + k], right[k * 3 + j], value);
            product[i * 3 + j] = value;
        }
    }
}

template <class Point, class Hypot>
bool projective_dlt(const Point* moving, const Point* reference, int count, double* model, Hypot hypot) {
    double normal[9][9], from_reference[9], to_moving[9];
    if (!dlt_normal(moving, reference, count, normal, from_reference, to_moving)) return false;
    double values[9], vectors[9][9], partial[9];
    projective_eigen(normal, values, vectors, hypot);
    dlt_transform(from_reference, vectors[8], partial);
    dlt_transform(partial, to_moving, model);
    const double inverse = 1. / model[8];
    for (int i = 0; i < 9; ++i) model[i] *= inverse;
    return true;
}

}  // namespace superraw
