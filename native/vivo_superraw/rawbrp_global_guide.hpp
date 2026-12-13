#pragma once

#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>

namespace superraw {

constexpr int kGlobalGuideWhite = 16383;

inline const std::array<uint8_t, kGlobalGuideWhite + 1>& default_global_guide_curve() {
    // PD2547MA main-camera default curve through lux index 360. The
    // low-lux entries in the portrait and manual profiles use the same knots.
    static const auto curve = [] {
        constexpr std::array<uint16_t, 257> knots{
            0, 13, 26, 39, 52, 65, 78, 91, 104, 117, 130, 142, 155, 167, 180, 192,
            204, 216, 228, 240, 251, 262, 274, 285, 296, 306, 317, 327, 337, 347, 357, 367,
            376, 385, 394, 403, 411, 420, 428, 436, 444, 451, 459, 466, 473, 480, 487, 494,
            500, 507, 513, 519, 525, 531, 537, 542, 548, 554, 559, 564, 569, 575, 580, 585,
            590, 594, 599, 604, 608, 613, 617, 622, 626, 630, 634, 639, 643, 647, 651, 655,
            658, 662, 666, 670, 674, 677, 681, 684, 688, 692, 695, 699, 702, 705, 709, 712,
            716, 719, 722, 726, 729, 732, 735, 738, 742, 745, 748, 751, 754, 757, 760, 763,
            766, 769, 772, 774, 777, 780, 783, 786, 788, 791, 794, 797, 799, 802, 805, 807,
            810, 812, 815, 817, 820, 822, 825, 827, 830, 832, 834, 837, 839, 841, 844, 846,
            848, 850, 853, 855, 857, 859, 861, 863, 866, 868, 870, 872, 874, 876, 878, 880,
            882, 884, 886, 888, 889, 891, 893, 895, 897, 899, 901, 902, 904, 906, 908, 910,
            911, 913, 915, 916, 918, 920, 921, 923, 925, 926, 928, 929, 931, 933, 934, 936,
            937, 939, 940, 942, 943, 945, 946, 948, 949, 951, 952, 954, 955, 956, 958, 959,
            961, 962, 963, 965, 966, 968, 969, 970, 972, 973, 974, 975, 977, 978, 979, 981,
            982, 983, 985, 986, 987, 988, 990, 991, 992, 993, 995, 996, 997, 998, 999, 1001,
            1002, 1003, 1004, 1006, 1007, 1008, 1009, 1010, 1012, 1013, 1014, 1015, 1016, 1018, 1019, 1020,
            1024,
        };
        constexpr float scale = float(kGlobalGuideWhite) / knots.back();
        constexpr float step = float(knots.back() + 1) / (knots.size() - 1) * scale;
        std::array<uint8_t, kGlobalGuideWhite + 1> lut{};
        int left = 0;
        for (size_t i = 1; i < knots.size(); ++i) {
            const int right = i + 1 == knots.size() ? kGlobalGuideWhite : int(float(i) * step);
            const int lo = int(knots[i - 1] * scale), hi = int(knots[i] * scale);
            for (int x = left + 1; x <= right; ++x) {
                const int weighted = lo * (right - x) + hi * (x - left);
                const float mapped = float(weighted) / float(right - left);
                lut[x] = uint8_t(mapped * 255.f / kGlobalGuideWhite + 0.5f);
            }
            left = right;
        }
        return lut;
    }();
    return curve;
}

inline std::array<uint16_t, kGlobalGuideWhite + 1> global_guide_exposure(float gain) {
    // The global worker uses the same fixed-point multiply in its vector and
    // scalar paths. The local worker uses floating point at the row tail.
    const int shift = int(std::log(std::ceil(double(gain) + 0.0001)) / std::log(2.0) + 1.0);
    const uint32_t multiplier = uint32_t(float(0x80000000u >> shift) * gain);
    std::array<uint16_t, kGlobalGuideWhite + 1> exposure{};
    for (size_t i = 0; i < exposure.size(); ++i) {
        const auto mapped = uint32_t((uint64_t(i) * multiplier) >> (31 - shift));
        exposure[i] = uint16_t(std::min(uint32_t(kGlobalGuideWhite), mapped));
    }
    return exposure;
}

inline void global_guide_row(const uint16_t* row0, const uint16_t* row1,
                             const uint16_t* row2, const uint16_t* row3, int width,
                             const uint16_t* exposure, const uint8_t* curve, uint8_t* output) {
    for (int x = 0; x < width; ++x) {
        const int offset = 4 * x;
        const auto bin_phase = [offset, exposure](const uint16_t* a, const uint16_t* b, int phase) {
            const int i = offset + phase;
            return exposure[(unsigned(a[i]) + a[i + 2] + b[i] + b[i + 2] + 2) >> 2];
        };
        const unsigned gray = bin_phase(row0, row2, 0) + bin_phase(row0, row2, 1) +
                              bin_phase(row1, row3, 0) + bin_phase(row1, row3, 1);
        output[x] = curve[(gray + 2) >> 2];
    }
}

// The caller supplies distinct 8-bit planes with at least one full tile per axis.
inline void global_dark_support(const uint8_t* source, int width, int height, int source_stride,
                                uint8_t* mask, int mask_stride) {
    constexpr int tile = 8;
    constexpr int dark_limit = 20;
    constexpr int lower_knot = 7;
    for (int row = 0; row < height; row += tile) {
        const int y = std::min(row, height - tile);
        for (int column = 0; column < width; column += tile) {
            const int x = std::min(column, width - tile);
            int brightest = 0;
            int sum = 0;
            int sum_squares = 0;
            for (int j = 0; j < tile; ++j) {
                const auto* pixels = source + (y + j) * source_stride + x;
                for (int i = 0; i < tile; ++i) {
                    const int pixel = pixels[i];
                    brightest = std::max(brightest, pixel);
                    sum += pixel;
                    sum_squares += pixel * pixel;
                }
            }

            uint8_t support = 255;
            if (brightest <= dark_limit) {
                const int mean = (sum + 32) >> 6;
                const int squared_error = sum_squares - 2 * mean * sum + tile * tile * mean * mean;
                const int rounded_variance = (squared_error + 32) >> 6;
                const int threshold = 2 + (3 * (dark_limit - std::max(mean, lower_knot)) + 6) / 13;
                support = rounded_variance >= threshold ? 255 : 0;
            }
            // Partial edge tiles are anchored to the edge and overwrite the overlap.
            for (int j = 0; j < tile; ++j) {
                std::fill_n(mask + (y + j) * mask_stride + x, tile, support);
            }
        }
    }
}

}  // namespace superraw
