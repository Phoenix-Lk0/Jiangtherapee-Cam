#pragma once

#include <cstddef>
#include <cstdint>

namespace superraw {

struct FrameExposureStatistics {
    float overexposed;
    float underexposed;
};

inline constexpr float minimum_highlight_fraction = 0.0003f;

inline FrameExposureStatistics full_frame_exposure_statistics(const uint16_t* pixels, std::size_t count,
                                                              uint16_t white) {
    const int over = static_cast<int>(0.99f * white);
    const int under = static_cast<int>(0.02f * white);
    unsigned over_count = 0;
    unsigned under_count = 0;
    for (std::size_t i = 0; i < count; ++i) {
        over_count += pixels[i] > over;
        under_count += pixels[i] < under;
    }
    const float area = static_cast<float>(count);
    return {static_cast<float>(over_count) / area, static_cast<float>(under_count) / area};
}

}  // namespace superraw
