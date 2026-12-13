#pragma once

#include "base/compact_android.hpp"
#include <array>
#include <opencv2/imgproc.hpp>

namespace n7 {

class ReferencePatch {
public:
    ReferencePatch(neural::CompactSession& decoder, AAssetManager* assets, const float* raw,
                   int imageW, int imageH, int left, int top, int right, int bottom, unsigned redPhase)
        : x0(std::max(0, left - 2) & ~1), y0(std::max(0, top - 2) & ~1) {
        // Keep the full cubic stencil through internal tile boundaries.
        const int width = std::min(imageW, right + 2) - x0;
        const int height = std::min(imageH, bottom + 2) - y0;
        auto linear = decoder.decodeLcnnRegion(assets, raw, imageW, imageH, redPhase & 1, redPhase >> 1,
                                               {x0, y0, width, height});
        const cv::Mat nativeRgb(height, width, CV_32FC3, linear.data());
        cv::resize(nativeRgb, rgb, cv::Size(2 * width, 2 * height), 0, 0, cv::INTER_CUBIC);
    }

    std::array<float, 3> sample(unsigned x2, unsigned y2) const {
        const auto& pixel = rgb.at<cv::Vec3f>(y2 - 2 * y0, x2 - 2 * x0);
        return {pixel[0], pixel[1], pixel[2]};
    }

private:
    int x0, y0;
    cv::Mat rgb;
};

} // namespace n7
