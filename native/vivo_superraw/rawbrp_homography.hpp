#pragma once

#include <cmath>

namespace superraw {

constexpr double kGlobalReprojectionThreshold = 2.7;
constexpr int kGlobalRansacIterations = 2000;
constexpr float kGlobalRansacConfidence = .995f;
constexpr int kGlobalMinimumTracks = 70;

inline bool prepare_global_homography(double* model, int ratio, int tracks) {
    model[2] *= ratio;
    model[5] *= ratio;
    model[6] /= ratio;
    model[7] /= ratio;

    const double determinant = std::fma(model[0], model[4], -model[1] * model[3]);
    return !(model[0] < 0. || model[0] > 1.5462 || model[4] < 0. || model[4] > 1.5462 ||
             model[1] < -1.3258 || model[1] > 1.3258 || model[3] < -1.3258 || model[3] > 1.3258 ||
             std::abs(model[2]) > 1000. || std::abs(model[5]) > 750. || determinant < 0.) &&
           tracks >= kGlobalMinimumTracks;
}

inline void global_inverse_coefficients(const double* model, double* inverse) {
    const double a = model[0], b = model[1], c = model[2];
    const double d = model[3], e = model[4], f = model[5];
    const double g = model[6], h = model[7], i = model[8];
    inverse[0] = e*i - f*h;
    inverse[1] = c*h - b*i;
    inverse[2] = b*f - c*e;
    inverse[3] = f*g - d*i;
    inverse[4] = a*i - c*g;
    inverse[5] = c*d - a*f;
    inverse[6] = d*h - e*g;
    inverse[7] = b*g - a*h;
    inverse[8] = a*e - b*d;
}

}  // namespace superraw
