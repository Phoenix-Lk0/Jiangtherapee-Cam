#pragma once

#include <algorithm>
#include <cmath>
#include <limits>
#include <utility>

namespace superraw {

inline void projective_residual(const double* model, double x, double y, double u, double v,
                                double* errors, double* jacobian) {
    const double z = std::fma(model[6], x, model[7] * y) + 1.;
    const double inverse_z = std::abs(z) > std::numeric_limits<double>::epsilon() ? 1. / z : 0.;
    const double px = (std::fma(model[0], x, model[1] * y) + model[2]) * inverse_z;
    const double py = (std::fma(model[3], x, model[4] * y) + model[5]) * inverse_z;
    errors[0] = px - u;
    errors[1] = py - v;
    if (!jacobian) return;

    const double dx = inverse_z * x, dy = inverse_z * y;
    const double nx = inverse_z * -x, ny = inverse_z * -y;
    jacobian[0] = dx;
    jacobian[1] = dy;
    jacobian[2] = inverse_z;
    jacobian[3] = jacobian[4] = jacobian[5] = 0.;
    jacobian[6] = nx * px;
    jacobian[7] = ny * px;
    jacobian[8] = jacobian[9] = jacobian[10] = 0.;
    jacobian[11] = dx;
    jacobian[12] = dy;
    jacobian[13] = inverse_z;
    jacobian[14] = nx * py;
    jacobian[15] = ny * py;
}

inline double projective_initial_loss(const double* errors, int rows) {
#if defined(__clang__)
#pragma clang fp contract(off)
#endif
    double loss = 0.;
    const int paired_rows = rows & ~1;
    for (int k = 0; k < paired_rows; ++k) loss += errors[k] * errors[k];
    if (paired_rows != rows) loss = std::fma(errors[paired_rows], errors[paired_rows], loss);
    return loss;
}

inline double projective_trial_loss(const double* errors, int rows) {
    double loss = 0.;
    for (int k = 0; k < rows; ++k) loss = std::fma(errors[k], errors[k], loss);
    return loss;
}

inline void projective_normal_equations(const double* jacobian, const double* errors, int rows,
                                         double (&normal)[8][8], double (&gradient)[8]) {
    for (int i = 0; i < 8; ++i) {
        gradient[i] = 0.;
        for (int j = i; j < 8; ++j) normal[i][j] = 0.;
    }
    for (int k = 0; k < rows; ++k) {
        const double* row = jacobian + k * 8;
        const double residual = errors[k];
        for (int i = 0; i < 8; ++i) {
            gradient[i] = std::fma(row[i], residual, gradient[i]);
            for (int j = i; j < 8; ++j) normal[i][j] = std::fma(row[i], row[j], normal[i][j]);
        }
    }
    for (int i = 0; i < 8; ++i) {
        for (int j = i + 1; j < 8; ++j) normal[j][i] = normal[i][j];
    }
}

inline void projective_spectral_step(const double* eigenvalues, const double (*eigenvectors)[8],
                                      const double* gradient, double* step) {
    double threshold = 0.;
    for (int i = 0; i < 8; ++i) {
        threshold += eigenvalues[i];
        step[i] = 0.;
    }
    threshold *= 2. * std::numeric_limits<double>::epsilon();
    for (int i = 0; i < 8; ++i) {
        if (std::abs(eigenvalues[i]) <= threshold) continue;
        const double* eigenvector = eigenvectors[i];
        double projection = 0.;
        for (int j = 0; j < 8; ++j) projection = std::fma(eigenvector[j], gradient[j], projection);
        projection *= 1. / eigenvalues[i];
        for (int j = 0; j < 8; ++j) step[j] = std::fma(projection, eigenvector[j], step[j]);
    }
}

template <int Size, class Hypot>
void projective_eigen(double (&matrix)[Size][Size], double (&values)[Size],
                      double (&vectors)[Size][Size], Hypot hypot) {
    static_assert(Size > 1);
    int row_max[Size] = {}, col_max[Size] = {};
    const auto update_row = [&](int row) {
        if (row == Size - 1) return;
        int best = row + 1;
        for (int j = best + 1; j < Size; ++j) {
            if (std::abs(matrix[row][j]) > std::abs(matrix[row][best])) best = j;
        }
        row_max[row] = best;
    };
    const auto update_col = [&](int col) {
        int best = 0;
        for (int i = 1; i < col; ++i) {
            if (std::abs(matrix[i][col]) > std::abs(matrix[best][col])) best = i;
        }
        col_max[col] = best;
    };
    for (int i = 0; i < Size; ++i) {
        values[i] = matrix[i][i];
        for (int j = 0; j < Size; ++j) vectors[i][j] = i == j ? 1. : 0.;
        update_row(i);
        update_col(i);
    }

    for (int iteration = 0; iteration < 30 * Size * Size; ++iteration) {
        int row = 0, col = row_max[0];
        for (int i = 1; i < Size - 1; ++i) {
            if (std::abs(matrix[i][row_max[i]]) > std::abs(matrix[row][col])) {
                row = i;
                col = row_max[i];
            }
        }
        for (int j = 1; j < Size; ++j) {
            if (std::abs(matrix[col_max[j]][j]) > std::abs(matrix[row][col])) {
                row = col_max[j];
                col = j;
            }
        }
        const double pivot = matrix[row][col];
        if (std::abs(pivot) <= std::numeric_limits<double>::epsilon()) break;
        const double half_gap = (values[col] - values[row]) * .5;
        const double t = std::abs(half_gap) + hypot(pivot, half_gap);
        const double norm = hypot(pivot, t);
        const double cosine = t / norm;
        double sine = pivot / norm;
        double correction = pivot * (pivot / t);
        if (half_gap < 0.) {
            correction = -correction;
            sine = -sine;
        }
        matrix[row][col] = 0.;
        values[row] -= correction;
        values[col] += correction;
        const auto rotate = [&](double& first, double& second) {
            const double new_first = std::fma(first, cosine, sine * -second);
            second = std::fma(first, sine, cosine * second);
            first = new_first;
        };
        for (int i = 0; i < row; ++i) rotate(matrix[i][row], matrix[i][col]);
        for (int i = row + 1; i < col; ++i) rotate(matrix[row][i], matrix[i][col]);
        for (int i = col + 1; i < Size; ++i) rotate(matrix[row][i], matrix[col][i]);
        for (int i = 0; i < Size; ++i) rotate(vectors[row][i], vectors[col][i]);
        update_row(row);
        update_col(row);
        update_row(col);
        update_col(col);
    }

    for (int i = 0; i < Size - 1; ++i) {
        int best = i;
        for (int j = i + 1; j < Size; ++j) {
            if (values[j] > values[best]) best = j;
        }
        if (i == best) continue;
        std::swap(values[i], values[best]);
        std::swap(vectors[i], vectors[best]);
    }
}

template <class Point, class Hypot>
int projective_refine(const Point* moving, const Point* reference, int count, double* model,
                      int maximum_iterations, double* scratch, Hypot hypot) {
    constexpr double epsilon = std::numeric_limits<double>::epsilon();
    constexpr double tolerance = 0x1p-23;
    const int rows = 2 * count;
    double* const errors = scratch;
    double* const trial_errors = scratch + rows;
    double* const jacobian = scratch + 2 * rows;
    const auto evaluate = [&](const double* h, double* residuals, double* jac) {
        for (int i = 0; i < count; ++i) {
            projective_residual(h, moving[i].x, moving[i].y, reference[i].x, reference[i].y,
                                 residuals + i * 2, jac ? jac + i * 16 : nullptr);
        }
    };
    double normal[8][8], gradient[8], diagonal[8];
    evaluate(model, errors, jacobian);
    projective_normal_equations(jacobian, errors, rows, normal, gradient);
    for (int i = 0; i < 8; ++i) diagonal[i] = normal[i][i];
    double loss = projective_initial_loss(errors, rows);
    double damping = 1., cutoff = .75;
    for (int iteration = 1; iteration <= maximum_iterations; ++iteration) {
        double damped[8][8], eigenvalues[8], eigenvectors[8][8], step[8], trial[8];
        for (int i = 0; i < 8; ++i) {
            for (int j = 0; j < 8; ++j) damped[i][j] = normal[i][j];
            damped[i][i] = std::fma(damping, diagonal[i], normal[i][i]);
        }
        projective_eigen(damped, eigenvalues, eigenvectors, hypot);
        projective_spectral_step(eigenvalues, eigenvectors, gradient, step);
        double step_max = 0.;
        for (int i = 0; i < 8; ++i) {
            trial[i] = model[i] - step[i];
            step_max = std::max(step_max, std::abs(step[i]));
        }
        evaluate(trial, trial_errors, nullptr);
        const double trial_loss = projective_trial_loss(trial_errors, rows);
        double predicted_reduction = 0.;
        for (int i = 0; i < 8; ++i) {
            double product = 0.;
            for (int j = 0; j < 8; ++j) product = std::fma(normal[i][j], step[j], product);
            predicted_reduction = std::fma(step[i], 2. * gradient[i] - product, predicted_reduction);
        }
        const double gain = (loss - trial_loss) / (std::abs(predicted_reduction) > epsilon ? predicted_reduction : 1.);
        if (gain > .75) {
            damping *= .5;
            if (damping < cutoff) damping = 0.;
        } else if (gain < .25) {
            double step_gradient = 0.;
            for (int i = 0; i < 8; ++i) step_gradient = std::fma(step[i], gradient[i], step_gradient);
            const double denominator = std::abs(step_gradient) > epsilon ? step_gradient : 1.;
            double multiplier = std::clamp((trial_loss - loss) / denominator + 2., 2., 10.);
            if (damping == 0.) {
                // The damped system has no added diagonal, so its spectrum is already available.
                double threshold = 0.;
                for (double value : eigenvalues) threshold += value;
                threshold *= 2. * epsilon;
                double inverse_max = epsilon;
                for (int i = 0; i < 8; ++i) {
                    double entry = 0.;
                    for (int j = 0; j < 8; ++j) {
                        if (std::abs(eigenvalues[j]) <= threshold) continue;
                        const double v = eigenvectors[j][i];
                        entry = std::fma(v / eigenvalues[j], v, entry);
                    }
                    inverse_max = std::max(inverse_max, std::abs(entry));
                }
                cutoff = damping = 1. / inverse_max;
                multiplier *= .5;
            }
            damping *= multiplier;
        }

        if (trial_loss < loss) {
            std::copy(trial, trial + 8, model);
            loss = trial_loss;
            evaluate(model, errors, jacobian);
            projective_normal_equations(jacobian, errors, rows, normal, gradient);
        }
        if (iteration == maximum_iterations) return -iteration;
        double error_max = 0.;
        for (int i = 0; i < rows; ++i) error_max = std::max(error_max, std::abs(errors[i]));
        if (step_max < tolerance || error_max < tolerance) return iteration;
    }
    return 0;
}

}  // namespace superraw
