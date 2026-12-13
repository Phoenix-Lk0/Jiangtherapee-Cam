#pragma once

#include <opencv2/core.hpp>
#include <limits>
#include <string>
#include <vector>

namespace aihdr {
struct Group {
    float exposure;
    std::vector<std::string> inputs;
    float shot_noise = std::numeric_limits<float>::quiet_NaN();
    float read_variance = std::numeric_limits<float>::quiet_NaN();
    float exposure_seconds = 0.f;
};

struct Request {
    int width, height;
    std::string cfa;
    std::string output;
    float shot_noise, read_variance;
    cv::Vec3f white_balance;
    std::vector<Group> groups;
    float reference_gain = 1.f;
};

struct StageTimings {
    double setup = 0, raw_read = 0, registration = 0, reference_rgb = 0;
    double packing = 0, model = 0, stitching = 0, exposure_alignment = 0;
    double merge = 0, output = 0;
    int tiles = 0;
};

struct Result {
    float linear_white;
    double wall_seconds;
    StageTimings stages;
};

struct SuperRawToneInput {
    std::vector<uint16_t> log_bayer;
    cv::Mat shading_guide;
    cv::Mat aligned_guide_source;
    size_t source_group = 0;
    double wall_seconds = 0;
    StageTimings stages;
};

Result merge(const std::string& assets, Request request);
Result merge_superraw(const std::string& assets, Request request);
SuperRawToneInput prepare_superraw_tone(const std::string& assets, const Request& request,
                                        bool keep_aligned_guide_source = false);
}
