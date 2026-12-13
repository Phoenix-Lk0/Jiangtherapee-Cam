#include "processor.hpp"
#include "exposure_gain.hpp"
#include "graph.hpp"
#include "vst.hpp"
#include "../vivo_superraw/rawbrp_aligned.hpp"
#include "../vivo_superraw/rawbrp_consensus.hpp"
#include "../vivo_superraw/rawbrp_corner_response.hpp"
#include "../vivo_superraw/rawbrp_frame_statistics.hpp"
#include "../vivo_superraw/rawbrp_global_guide.hpp"
#include "../vivo_superraw/rawbrp_homography.hpp"
#include "../vivo_superraw/rawbrp_sampling.hpp"
#include "../vivo_superraw/rawbrp_sparse_flow.hpp"
#include "../vivo_superraw/rawbrp_tone_guide.hpp"

#include <opencv2/calib3d.hpp>
#include <opencv2/video/tracking.hpp>

#include <mutex>
#include <optional>

extern "C" void jsr_registration_plane(const uint16_t*, int, int, const int32_t*, const int32_t*, uint16_t*);

namespace aihdr {
namespace {
constexpr int White = Brpx::White;
constexpr int Tile = 544;
constexpr int Halo = 16;
constexpr int Step = Tile - 2 * Halo;

cv::Mat read_raw(const std::string& path, cv::Size size) {
    std::ifstream file(path, std::ios::binary);
    cv::Mat image(size, CV_16UC1);
    require(bool(file.read(reinterpret_cast<char*>(image.data), image.total()*2)) && file.peek() == EOF,
            "Invalid RAW byte count for " + path);
    double peak;
    cv::minMaxLoc(image, nullptr, &peak);
    require(peak <= White, "Expected normalized unsigned 14-bit Bayer input");
    return image;
}

cv::Mat gamma_gray(const cv::Mat& gray) {
    std::array<uint8_t,256> gamma{};
    for (size_t i = 0; i < gamma.size(); ++i) gamma[i] = std::round(std::pow(i/255.f, 1.f/2.2f)*255);
    cv::Mat result;
    cv::LUT(gray, cv::Mat(1, 256, CV_8UC1, gamma.data()), result);
    return result;
}

cv::Mat sample_registration_bayer(const cv::Mat& raw) {
    // Decimate four sensor samples at once so all Bayer phases remain intact.
    cv::Mat small((raw.rows/4)*2, (raw.cols/4)*2, CV_16UC1);
    for (int y = 0; y < small.rows; ++y) {
        auto dest = small.ptr<uint16_t>(y);
        const auto source = raw.ptr<uint16_t>((y/2)*4+y%2);
        for (int x = 0; x < small.cols; ++x) dest[x] = source[(x/2)*4+x%2];
    }
    return small;
}

cv::Mat registration_guide_from_samples(const cv::Mat& small) {
    constexpr int32_t phase_gain[] = {256,256,256,256};
    std::array<int32_t,4096> vst;
    for (size_t i = 0; i < vst.size(); ++i) vst[i] = std::round(4080.f*std::sqrt(i/4095.f));
    cv::Mat dense(small.size(), CV_16UC1), guide;
    jsr_registration_plane(small.ptr<uint16_t>(), small.rows, small.cols, phase_gain, vst.data(), dense.ptr<uint16_t>());
    cv::resize(dense, guide, cv::Size(small.cols/2, small.rows/2), 0, 0, cv::INTER_AREA);
    guide.convertTo(guide, CV_8UC1, 1./16);
    return guide;
}

cv::Mat registration_guide(const cv::Mat& raw) {
    return registration_guide_from_samples(sample_registration_bayer(raw));
}

void superraw_sparse_flow(const cv::Mat& reference, const cv::Mat& match,
                          const std::vector<cv::Point2f>& points, std::vector<cv::Point2f>& found,
                          std::vector<uint8_t>& valid) {
    std::vector<cv::Mat> reference_pyramid, match_pyramid;
    const cv::Size window(rawbrp::sparse_flow::side, rawbrp::sparse_flow::side);
    const int reference_level = cv::buildOpticalFlowPyramid(reference, reference_pyramid, window,
                                                           rawbrp::sparse_flow::maximum_level, true);
    const int match_level = cv::buildOpticalFlowPyramid(match, match_pyramid, window,
                                                       rawbrp::sparse_flow::maximum_level, false);
    const int max_level = std::min(reference_level, match_level);
    std::vector<rawbrp::FlowPoint> next(points.size());
    valid.assign(points.size(), 1);
    for (int level = max_level; level >= 0; --level) {
        const auto& a = reference_pyramid[2 * level];
        const auto& b = match_pyramid[level];
        const auto& gradients = reference_pyramid[2 * level + 1];
        const rawbrp::FlowPlane src{a.ptr<uint8_t>(), a.cols, a.rows, int(a.step)};
        const rawbrp::FlowPlane dst{b.ptr<uint8_t>(), b.cols, b.rows, int(b.step)};
        cv::parallel_for_(cv::Range(0, int(points.size())), [&](const cv::Range& range) {
            for (int i = range.start; i < range.end; ++i) {
                const rawbrp::FlowPoint point{points[i].x, points[i].y};
                rawbrp::sparse_flow::track_point(src, dst, gradients.ptr<int16_t>(),
                                                int(gradients.step1()), point, next[i], valid[i],
                                                level, max_level);
            }
        });
    }
    found.resize(points.size());
    for (size_t i = 0; i < next.size(); ++i) found[i] = {next[i].x, next[i].y};
}

std::optional<cv::Matx33d> estimate_superraw(const cv::Mat& reference, const cv::Mat& match,
                                             const std::vector<cv::Point2f>& points) {
    if (points.size() < superraw::kGlobalMinimumTracks) return std::nullopt;
    std::vector<cv::Point2f> found, tracked_candidate, tracked_reference;
    std::vector<uint8_t> valid;
    superraw_sparse_flow(reference, match, points, found, valid);
    tracked_candidate.reserve(points.size());
    tracked_reference.reserve(points.size());
    for (size_t i = 0; i < points.size(); ++i) {
        if (!valid[i]) continue;
        tracked_candidate.push_back(found[i]);
        tracked_reference.push_back(points[i]);
    }
    const int tracks = int(tracked_candidate.size());
    if (tracks < superraw::kGlobalMinimumTracks) return std::nullopt;
    cv::Matx33d matrix;
    std::vector<uint8_t> masks(size_t(tracks) * 2);
    const auto hypot = [](double x, double y) { return std::hypot(x, y); };
    const int inliers = superraw::projective_consensus(
        tracked_candidate.data(), tracked_reference.data(), tracks, matrix.val,
        masks.data(), masks.data() + tracks, hypot, [](double x) { return std::log(x); },
        [](double x, double y) { return std::pow(x, y); }, [](const int*, const uint8_t*, int) {});
    if (inliers < 4) return std::nullopt;
    std::vector<double> scratch(size_t(inliers) * superraw::kGlobalRefineScratchPerPoint);
    if (!superraw::projective_refit(tracked_candidate.data(), tracked_reference.data(), tracks,
                                    masks.data(), matrix.val, scratch.data(), hypot)) return std::nullopt;
    for (double coefficient : matrix.val) {
        if (!std::isfinite(coefficient)) return std::nullopt;
    }
    // The 4/2 guide path maps groups of two Bayer cells to each guide pixel.
    if (!superraw::prepare_global_homography(matrix.val, 2, tracks)) return std::nullopt;
    cv::Matx33d inverse;
    superraw::global_inverse_coefficients(matrix.val, inverse.val);
    return inverse;
}

cv::Matx33d estimate(const cv::Mat& reference, const cv::Mat& match, cv::Size full, bool cross) {
    cv::Mat support;
    cv::inRange(reference, 8, cross ? 238 : 255, support);
    std::vector<cv::Point2f> points, found, back, src, dst;
    cv::goodFeaturesToTrack(reference, points, 900, .006, 8, support);
    const auto identity = cv::Matx33d::eye();
    if (points.size() < 5) return identity;
    std::vector<uint8_t> forward, backward;
    const cv::Size window(19, 19);
    const cv::TermCriteria criteria(cv::TermCriteria::COUNT | cv::TermCriteria::EPS, 20, .01);
    cv::calcOpticalFlowPyrLK(reference, match, points, found, forward, cv::noArray(),
                             window, 3, criteria);
    cv::calcOpticalFlowPyrLK(match, reference, found, back, backward, cv::noArray(),
                             window, 3, criteria);
    for (size_t i = 0; i < points.size(); ++i) {
        if (forward[i] && backward[i] && cv::norm(points[i] - back[i]) < .8) {
            src.push_back(points[i]);
            dst.push_back(found[i]);
        }
    }
    if (src.size() < 5) return identity;
    cv::Mat inliers, model = cv::findHomography(src, dst, cv::RANSAC, 3., inliers, 100, .995);
    if (model.empty() || cv::countNonZero(inliers) < std::max(5, int(src.size()/3))) return identity;
    cv::Matx33d matrix;
    std::memcpy(matrix.val, model.ptr<double>(), sizeof(matrix.val));
    const double w = reference.cols-1, h = reference.rows-1;
    for (auto point : {cv::Vec3d(0,0,1), cv::Vec3d(w,0,1), cv::Vec3d(0,h,1), cv::Vec3d(w,h,1)}) {
        auto warped = matrix*point;
        if (!std::isfinite(warped[2]) || warped[2] < .5 ||
            std::max(std::abs(warped[0]/warped[2]-point[0]), std::abs(warped[1]/warped[2]-point[1]))
                > .15*std::min(w,h)) return identity;
    }
    const double sx = double(full.width)/reference.cols, sy = double(full.height)/reference.rows;
    const cv::Matx33d scale(sx,0,(sx-1)/2, 0,sy,(sy-1)/2, 0,0,1);
    matrix = scale*matrix*scale.inv();
    return matrix * (1. / matrix(2,2));
}

struct TileAxis {
    int origin, crop, destination, length;
};

std::vector<TileAxis> tile_axis(int extent) {
    std::vector<TileAxis> result;
    if (extent <= Tile) {
        // Small synthetic inputs need padding because the model requires a full tile.
        constexpr int small_halo = 32;
        constexpr int small_step = Tile - 2 * small_halo;
        for (int output = 0; output < extent; output += small_step)
            result.push_back({output - small_halo, small_halo, output,
                              std::min(small_step, extent - output)});
        return result;
    }
    const int count = (extent - 2 * Halo - 1) / Step + 1;
    for (int tile = 0; tile < count; ++tile) {
        int origin = tile * Step;
        int crop = tile == 0 ? 0 : Halo;
        int length = tile == 0 ? Tile - Halo : Step;
        if (tile == count - 1) {
            origin = extent - Tile;
            length = extent - tile * Step - Halo;
            crop = Tile - length;
        }
        result.push_back({origin, crop, origin + crop, length});
    }
    return result;
}

cv::Mat infer(adreno::Graph& model, const std::vector<cv::Mat>& frames, const Request& request,
              const Group& group, float norm, StageTimings& time) {
    const auto prepare_start = Clock::now();
    const int w = request.width, h = request.height;
    const float a = std::isnan(group.shot_noise) ? request.shot_noise : group.shot_noise;
    const float v = std::isnan(group.read_variance) ? request.read_variance : group.read_variance;
    require(std::isfinite(a) && a > 0 && std::isfinite(v) && v >= 0, "Invalid exposure-group noise");
    const auto noise = nr_noise(a, v);
    std::array<uint16_t,White+1> encode{};
    std::vector<uint16_t> decode(65536);
    for (int i = 0; i <= White; ++i) {
        // Map the portable black-to-white range onto the firmware's NR grid.
        const float signal = std::round(float(i) * nr_signal_range) / White;
        encode[i] = vst_encode(signal, noise, norm);
    }
    for (int i = 0; i < 65536; ++i)
        decode[i] = vst_decode_rgb(uint16_t(i), noise, norm, model.scale, model.zero_point, White);
    const auto orientation = BayerOrientation::from_cfa(request.cfa);
    cv::Mat image(h,w,CV_16UC3);
    const auto horizontal = tile_axis(w);
    const auto vertical = tile_axis(h);
    time.packing += seconds(prepare_start);
    for (const auto& y : vertical) for (const auto& x : horizontal) {
        const auto pack_start = Clock::now();
        model.pack_bayer(frames, orientation, encode, x.origin, y.origin);
        time.packing += seconds(pack_start);
        auto t = Clock::now();
        const auto output = model.execute();
        time.model += seconds(t);
        t = Clock::now();
        model.decode_crop(output, orientation, {x.crop, y.crop, x.length, y.length}, decode,
                          image(cv::Rect(x.destination, y.destination, x.length, y.length)));
        time.stitching += seconds(t);
        ++time.tiles;
    }
    return image;
}

void apply_wb(cv::Mat& frame, const cv::Vec3f& wb) {
    if (wb == cv::Vec3f(1,1,1)) return;
    cv::parallel_for_(cv::Range(0,frame.rows), [&](const cv::Range& range) {
        for (int y = range.start; y < range.end; ++y) {
            auto row = frame.ptr<cv::Vec3w>(y);
            for (int x = 0; x < frame.cols; ++x)
                for (int c = 0; c < 3; ++c) row[x][c] = std::min(float(White), row[x][c]*wb[c]);
        }
    });
}

cv::Mat sample_green(const cv::Mat& rgb) {
    cv::Mat green((rgb.rows+3)/4,(rgb.cols+3)/4,CV_16UC1);
    for (int y = 0; y < green.rows; ++y) {
        const auto p = rgb.ptr<cv::Vec3w>(4*y);
        auto g = green.ptr<uint16_t>(y);
        for (int x = 0; x < green.cols; ++x) g[x] = p[4*x][1];
    }
    return green;
}

Brpx::Buffer align_exposure(Brpx& brpx, const Brpx::Buffer& anchor, const cv::Mat& candidate, float ratio) {
    const cv::Size full = candidate.size(), size(full.width/4,full.height/4);
    auto candidate_device = brpx.upload(candidate);
    auto g0 = brpx.grayscale(anchor,full,1), g1 = brpx.grayscale(candidate_device,full,ratio);
    auto matrix = estimate(gamma_gray(g0), gamma_gray(g1), full, true);
    auto aligned = brpx.warp(std::move(candidate_device),full,matrix);
    g1 = brpx.grayscale(aligned,full,ratio);
    cv::Mat a, b, flow;
    cv::resize(g0,a,size,0,0,cv::INTER_AREA);
    cv::resize(g1,b,size,0,0,cv::INTER_AREA);
    cv::DISOpticalFlow::create(cv::DISOpticalFlow::PRESET_MEDIUM)->calc(gamma_gray(a),gamma_gray(b),flow);
    require(cv::checkRange(flow), "DIS returned invalid flow");
    int patches = 0;
    float motion = 0;
    auto repaired = brpx.repair(anchor,std::move(aligned),full,g0,g1,flow,ratio,patches,motion);
    return repaired;
}

float write_mosaic(const cv::Mat& log, const Request& request, const std::vector<float>& inverse) {
    float peak = 1;
    for (int y = 0; y < log.rows; ++y) {
        const auto row = log.ptr<cv::Vec3w>(y);
        for (int x = 0; x < log.cols; ++x)
            for (int c = 0; c < 3; ++c) peak = std::max(peak, inverse[row[x][c]] / request.white_balance[c]);
    }
    std::array<int,4> colors{};
    for (int i = 0; i < 4; ++i) colors[i] = std::string("RGB").find(request.cfa[i]);
    cv::Mat mosaic(log.size(),CV_16UC1);
    cv::parallel_for_(cv::Range(0,log.rows), [&](const cv::Range& range) {
        for (int y = range.start; y < range.end; ++y) {
            const auto row = log.ptr<cv::Vec3w>(y);
            auto out = mosaic.ptr<uint16_t>(y);
            for (int x = 0; x < log.cols; ++x) {
                int color = colors[(y%2)*2+x%2];
                out[x] = std::nearbyint(std::clamp((inverse[row[x][color]] / request.white_balance[color])*(White/peak),
                                                   0.f,float(White)));
            }
        }
    });
    std::ofstream file(request.output, std::ios::binary | std::ios::trunc);
    require(bool(file.write(reinterpret_cast<const char*>(mosaic.data), mosaic.total()*2)), "Write linear Bayer");
    return peak;
}

std::array<float,108> coefficients(const std::string& cfa) {
    std::array<float,108> table{};
    for (int phase = 0; phase < 4; ++phase) for (int color = 0; color < 3; ++color) {
        int best = 8, weight = 0;
        auto channel = "RGB"[color];
        auto index = [&](int y, int x) { return 2*((phase/2+y+2)%2)+(phase%2+x+2)%2; };
        for (int y = -1; y <= 1; ++y) for (int x = -1; x <= 1; ++x)
            if (cfa[index(y,x)] == channel) best = std::min(best,y*y+x*x);
        for (int y = -1; y <= 1; ++y) for (int x = -1; x <= 1; ++x)
            if (y*y+x*x == best && cfa[index(y,x)] == channel) ++weight;
        for (int y = -1; y <= 1; ++y) for (int x = -1; x <= 1; ++x)
            if (y*y+x*x == best && cfa[index(y,x)] == channel) table[phase*27+color*9+(y+1)*3+x+1] = 1.f/weight;
    }
    return table;
}

}  // namespace

Result merge(const std::string& assets, Request request) {
    const auto start = Clock::now();
    require(request.width >= 128 && request.height >= 128 && !(request.width % 2 || request.height % 2) &&
            uint64_t(request.height) * request.width <= 30000000, "Invalid Bayer dimensions");
    require(request.cfa == "RGGB" || request.cfa == "BGGR" || request.cfa == "GRBG" || request.cfa == "GBRG",
            "Invalid Bayer pattern");
    require(std::isfinite(request.shot_noise) && std::isfinite(request.read_variance) &&
            request.shot_noise > 0 && request.read_variance >= 0, "Invalid noise coefficients");
    for (float gain : request.white_balance.val) {
        require(std::isfinite(gain) && gain > 0, "Invalid white balance");
    }
    request.white_balance *= 1.f / request.white_balance[1];
    for (float gain : request.white_balance.val) require(std::isfinite(gain) && gain > 0, "Invalid white balance");
    require(!request.groups.empty() && request.groups.size() <= 3, "Invalid exposure group count");
    bool sf = false, mf = false;
    float previous = INFINITY;
    VstNoise base_noise{INFINITY, 0.f};
    for (const auto& group : request.groups) {
        require(group.exposure > 0 && group.exposure < previous && !group.inputs.empty() &&
                group.inputs.size() <= 4 && std::isfinite(group.exposure_seconds) &&
                group.exposure_seconds >= 0.f, "Invalid exposure group");
        previous = group.exposure;
        const float shot = std::isnan(group.shot_noise) ? request.shot_noise : group.shot_noise;
        const float variance = std::isnan(group.read_variance) ? request.read_variance : group.read_variance;
        require(std::isfinite(shot) && shot > 0 && std::isfinite(variance) && variance >= 0,
                "Invalid exposure-group noise");
        if (shot < base_noise.shot) base_noise = {shot, variance};
        sf |= group.inputs.size() == 1;
        mf |= group.inputs.size() > 1;
    }

    // Reuse the lowest-noise capture group as the portable base-ISO calibration.
    const float norm = vst_norm(nr_noise(base_noise.shot, base_noise.variance));
    require(std::isfinite(norm) && norm > 0, "Invalid NR normalization");

    // OpenCV's thread setting is process-wide. Serialize this runner's calls.
    static std::mutex runner_mutex;
    std::lock_guard<std::mutex> lock(runner_mutex);
    const int prior_threads = cv::getNumThreads();
    struct RestoreThreads {
        int value;
        ~RestoreThreads() { cv::setNumThreads(value); }
    } restore{prior_threads};
    cv::setNumThreads(4);
    Brpx gpu;
    gpu.build(assets + "/hdr_156210_exact_blur.cl", {"demosaicFromUpackRaw", "blurDiff", "sobel",
              "getCoarseMotion", "adaptiveErosion", "adaptiveDilationGuide", "blur", "warpFromFlowWithMotion",
              "patchMatch_calcBox", "patchMatch_propagation", "patchMatch_reconstruction", "patchMatch_fillwarp",
              "rebuildmat", "getfusionmaskFromTwo", "getfusionmaskFromThree", "mergeEv0", "mergeEv0N", "mergeEv0NM"});
    gpu.build(assets + "/libvivo_rawbrpx_align-24dcc8.cl", {"warpLRgb"});
    gpu.build(assets + "/mobile.cl", {"warpCfa", "grayRgb"});
    gpu.build(assets + "/model.cl", {"convolution", "join_activations"});
    std::unique_ptr<adreno::Graph> single, multi;
    if (sf) single = std::make_unique<adreno::Graph>(gpu, assets + "/sf.brpx");
    if (mf) multi = std::make_unique<adreno::Graph>(gpu, assets + "/mf.brpx");
    StageTimings time;
    time.setup = seconds(start);
    const cv::Size size(request.width,request.height);
    std::vector<Brpx::Buffer> aligned;
    std::vector<float> gains{1.f};
    Brpx::Buffer bayer_reference(nullptr,nullptr);
    cv::Mat previous_green;
    for (size_t index = 0; index < request.groups.size(); ++index) {
        const auto& group = request.groups[index];
        auto t = Clock::now();
        auto first = read_raw(group.inputs[0],size);
        time.raw_read += seconds(t);
        if (index == 0 && request.groups.size() > 1) {
            t = Clock::now();
            auto rgb = gpu.demosaic(first,coefficients(request.cfa));
            previous_green = sample_green(rgb);
            apply_wb(rgb,request.white_balance);
            bayer_reference = gpu.upload(rgb);
            time.reference_rgb += seconds(t);
        }
        std::vector<cv::Mat> frames{first};
        if (group.inputs.size() > 1) {
            t = Clock::now();
            auto base = registration_guide(first);
            time.registration += seconds(t);
            for (size_t j = 1; j < group.inputs.size(); ++j) {
                t = Clock::now();
                auto candidate = read_raw(group.inputs[j], size);
                time.raw_read += seconds(t);
                t = Clock::now();
                auto transform = estimate(base,registration_guide(candidate),size,false);
                frames.push_back(gpu.warp_cfa(candidate, transform));
                time.registration += seconds(t);
            }
        }
        auto rgb = infer(*(frames.size() == 1 ? single : multi), frames, request, group, norm, time);
        frames.clear();
        first.release();
        if (index > 0) {
            t = Clock::now();
            auto green = sample_green(rgb);
            const float nominal = request.groups[0].exposure/group.exposure;
            if (group.exposure_seconds < .3f) {
                const float refined = gain_from_green(previous_green.ptr<uint16_t>(), green.ptr<uint16_t>(),
                                                      green.total(), nominal/gains.back(), Brpx::InverseWhite);
                gains.push_back(gains.back()*refined);
            } else {
                gains.push_back(nominal);
            }
            const float gain = gains[index]/gains[index-1];
            previous_green = std::move(green);
            apply_wb(rgb,request.white_balance);
            aligned.emplace_back(align_exposure(gpu,index == 1 ? bayer_reference : aligned.back(),rgb,gain));
            if (index == 1) bayer_reference.reset();
            time.exposure_alignment += seconds(t);
        } else {
            t = Clock::now();
            apply_wb(rgb,request.white_balance);
            aligned.emplace_back(gpu.upload(rgb));
            time.reference_rgb += seconds(t);
        }
    }
    auto t = Clock::now();
    auto log = gpu.merge(aligned,size,gains);
    aligned.clear();
    time.merge = seconds(t);
    t = Clock::now();
    std::vector<float> inverse(65536);
    for (size_t i = 0; i < inverse.size(); ++i) inverse[i] = std::exp(i/1024.f)/White;
    float white = write_mosaic(log,request,inverse);
    time.output = seconds(t);
    return {white, seconds(start), time};
}

namespace {

cv::Mat pack_bayer(const cv::Mat& raw) {
    cv::Mat packed(raw.rows/2, raw.cols/2, CV_16UC4);
    cv::parallel_for_(cv::Range(0, packed.rows), [&](const cv::Range& range) {
        for (int y = range.start; y < range.end; ++y) {
            superraw::pack_bayer_row(raw.ptr<uint16_t>(2*y), raw.ptr<uint16_t>(2*y+1),
                                    packed.ptr<uint16_t>(y), packed.cols);
        }
    });
    return packed;
}

cv::Mat normalized_guide(const cv::Mat& raw, float exposure) {
    static_assert(White == superraw::kGlobalGuideWhite);
    cv::Mat guide(raw.rows / 4, raw.cols / 4, CV_8UC1);
    const auto& curve = superraw::default_global_guide_curve();
    const auto scale = superraw::global_guide_exposure(1.f / exposure);
    cv::parallel_for_(cv::Range(0, guide.rows), [&](const cv::Range& range) {
        for (int y = range.start; y < range.end; ++y) {
            const int row = 4 * y;
            superraw::global_guide_row(raw.ptr<uint16_t>(row), raw.ptr<uint16_t>(row + 1),
                                      raw.ptr<uint16_t>(row + 2), raw.ptr<uint16_t>(row + 3),
                                      guide.cols, scale.data(), curve.data(), guide.ptr<uint8_t>(y));
        }
    });
    return guide;
}

cv::Mat aligned_guide(const cv::Mat& packed) {
    cv::Mat guide(packed.rows / 2, packed.cols / 2, CV_8UC1);
    const auto& curve = superraw::default_global_guide_curve();
    cv::parallel_for_(cv::Range(0, guide.rows), [&](const cv::Range& range) {
        for (int y = range.start; y < range.end; ++y) {
            const auto* top = packed.ptr<uint16_t>(2 * y);
            const auto* bottom = packed.ptr<uint16_t>(2 * y + 1);
            auto* row = guide.ptr<uint8_t>(y);
            for (int x = 0; x < guide.cols; ++x) {
                const int offset = 8 * x;
                unsigned gray = 0;
                for (int phase = 0; phase < 4; ++phase) {
                    const int i = offset + phase;
                    gray += (unsigned(top[i]) + top[i + 4] + bottom[i] + bottom[i + 4] + 2) >> 2;
                }
                row[x] = curve[(gray + 2) >> 2];
            }
        }
    });
    return guide;
}

std::vector<cv::Point2f> superraw_corner_points(const cv::Mat& guide, size_t exposure_group,
                                               float reference_gain) {
    cv::Mat support(guide.size(), CV_8UC1), response(guide.size(), CV_16UC1);
    superraw::global_dark_support(guide.ptr<uint8_t>(), guide.cols, guide.rows, guide.step[0],
                                  support.ptr<uint8_t>(), support.step[0]);
    std::vector<superraw::corner_detail::GradientProducts> gradient(3 * guide.cols);
    superraw::global_corner_response(guide.ptr<uint8_t>(), guide.cols, guide.rows, guide.step[0],
                                     response.ptr<uint16_t>(), response.step1(), gradient.data());

    constexpr int maximum_corners = 5000;
    std::vector<superraw::GlobalCorner> peaks(100000);
    std::vector<int> order(20000), score_histogram(65536), links(maximum_corners);
    std::unique_ptr<int[]> heads(new int[guide.total()]);
    std::vector<superraw::GlobalCornerPoint> coordinates(maximum_corners);
    const double level = exposure_group <= 3 ? .012 - .0012 * double(exposure_group) : .0084;
    const float quality = float(level + .005 * double(std::min(reference_gain / 100.f, 1.f)));
    // The default main-camera 4/2 guide has ten-pixel spacing and eight worker bands.
    const superraw::GlobalCornerSettings settings{quality, exposure_group == 1 ? 1.f : .45f, 8, 10};
    const int count = superraw::global_corner_pick(
        response.ptr<uint16_t>(), support.ptr<uint8_t>(), guide.cols, guide.rows, settings,
        coordinates.data(), {peaks.data(), order.data(), score_histogram.data(), heads.get(), links.data()});
    std::vector<cv::Point2f> points;
    points.reserve(count);
    for (int i = 0; i < count; ++i) points.emplace_back(coordinates[i].x, coordinates[i].y);
    return points;
}

cv::Mat warp_packed(const cv::Mat& source, const cv::Matx33d& transform,
                    const superraw::CubicTable& cubic) {
    if (transform == cv::Matx33d::eye()) return source;
    cv::Mat result(source.size(), source.type());
    const auto* pixels = source.ptr<uint16_t>();
    auto* output = result.ptr<uint16_t>();
    const int source_stride = int(source.step1()), output_stride = int(result.step1());
    const int block = superraw::projective_block_size(source.cols, source.rows);
    const int columns = (source.cols + block - 1) / block;
    const int rows = (source.rows + block - 1) / block;
    cv::parallel_for_(cv::Range(0, columns * rows), [&](const cv::Range& range) {
        for (int tile = range.start; tile < range.end; ++tile) {
            const int x = (tile % columns) * block, y = (tile / columns) * block;
            superraw::warp_cubic_block(pixels, output, source.cols, source.rows, source_stride,
                                      output_stride, x, y, block, transform.val, cubic);
        }
    });
    return result;
}

// Portable overlap confidence until the original local-DR-loss producer is
// translated. Only unsaturated measurements can establish inconsistency.
float write_packed_linear(const std::vector<uint16_t>& packed, const Request& request) {
    const auto& inverse = superraw::inverse_log_table();
    const uint16_t maximum = *std::max_element(packed.begin(), packed.end());
    require(maximum < inverse.size(), "RAWBRP log output exceeds inverse-table domain");
    const uint32_t peak = std::max(uint32_t(White), inverse[maximum]);
    const float scale = float(White)/peak;
    std::vector<uint16_t> lut(size_t(maximum)+1);
    for (size_t code = 0; code < lut.size(); ++code) {
        lut[code] = uint16_t(std::min(float(White), std::round(inverse[code]*scale)));
    }
    cv::Mat mosaic(request.height, request.width, CV_16U);
    cv::parallel_for_(cv::Range(0, request.height/2), [&](const cv::Range& range) {
        for (int y = range.start; y < range.end; ++y) {
            const auto* input = packed.data() + size_t(y)*request.width*2;
            auto* top = mosaic.ptr<uint16_t>(2*y);
            auto* bottom = mosaic.ptr<uint16_t>(2*y+1);
            for (int x = 0; x < request.width/2; ++x) {
                top[2*x] = lut[input[4*x]];
                top[2*x+1] = lut[input[4*x+1]];
                bottom[2*x] = lut[input[4*x+2]];
                bottom[2*x+1] = lut[input[4*x+3]];
            }
        }
    });
    std::ofstream file(request.output, std::ios::binary | std::ios::trunc);
    require(bool(file.write(reinterpret_cast<const char*>(mosaic.data), mosaic.total()*2)),
            "Cannot write RAWBRP linear CFA");
    return float(peak)/White;
}

}  // namespace

static Result merge_superraw_impl(const std::string& assets, const Request& request,
                                  SuperRawToneInput* tone, bool keep_aligned_guide_source = false) {
    const auto start = Clock::now();
    require(request.width >= 128 && request.height >= 128 && !(request.width%2 || request.height%2)
            && uint64_t(request.height)*request.width <= 30000000, "Invalid RAWBRP dimensions");
    require(!request.groups.empty() && request.groups.size() <= 3, "Invalid RAWBRP group count");
    require(request.groups.front().exposure == 1.f, "RAWBRP reference exposure must be one");
    float previous_exposure = INFINITY;
    for (const auto& group : request.groups) {
        require(std::isfinite(group.exposure) && group.exposure >= 1.f/128 &&
                group.exposure < previous_exposure && group.inputs.size() == 1,
                "RAWBRP requires one frame per descending exposure group");
        previous_exposure = group.exposure;
    }
    superraw::CubicTable cubic;
    std::ifstream coefficients(assets+"/legacy-cubic-table.bin", std::ios::binary);
    require(bool(coefficients.read(reinterpret_cast<char*>(cubic.data()), sizeof(cubic))) &&
            coefficients.peek() == EOF, "Invalid RAWBRP cubic table");
    const cv::Size size(request.width, request.height);
    StageTimings time;
    time.setup = seconds(start);
    auto t = Clock::now();
    auto reference = read_raw(request.groups[0].inputs[0], size);
    time.raw_read += seconds(t);
    t = Clock::now();
    auto statistics = superraw::full_frame_exposure_statistics(
        reference.ptr<uint16_t>(), reference.total(), White);
    cv::Mat reference_guide;
    if (request.groups.size() > 1 && statistics.overexposed >= superraw::minimum_highlight_fraction) {
        reference_guide = normalized_guide(reference, 1.f);
    }
    time.registration += seconds(t);
    t = Clock::now();
    auto packed_reference = pack_bayer(reference);
    time.packing += seconds(t);
    reference.release();
    const auto cell_size = packed_reference.size();
    t = Clock::now();
    superraw::AlignedMerge merge(cell_size.width, cell_size.height, White,
                                 packed_reference.ptr<uint16_t>(), 1.f);
    time.merge += seconds(t);
    cv::Mat tone_source;
    size_t tone_group = 0;
    if (tone) tone_source = packed_reference;
    packed_reference.release();
    // RAWBRP retains the first group with less than 0.03% overexposure.
    // Shorter groups cannot contribute after this pre-alignment cutoff.
    for (size_t i = 1; i < request.groups.size() &&
         statistics.overexposed >= superraw::minimum_highlight_fraction; ++i) {
        const auto& group = request.groups[i];
        t = Clock::now();
        auto next = read_raw(group.inputs[0], size);
        time.raw_read += seconds(t);
        t = Clock::now();
        statistics = superraw::full_frame_exposure_statistics(next.ptr<uint16_t>(), next.total(), White);
        const auto points = superraw_corner_points(reference_guide, i, request.reference_gain);
        const auto match = normalized_guide(next, group.exposure / request.groups[i - 1].exposure);
        const auto matrix = estimate_superraw(reference_guide, match, points);
        time.registration += seconds(t);
        if (!matrix) break;
        t = Clock::now();
        auto packed = pack_bayer(next);
        time.packing += seconds(t);
        next.release();
        t = Clock::now();
        auto aligned = warp_packed(packed, *matrix, cubic);
        if (i + 1 < request.groups.size() && statistics.overexposed >= superraw::minimum_highlight_fraction) {
            reference_guide = aligned_guide(aligned);
        }
        time.registration += seconds(t);
        packed.release();
        // RAWBRP's Bayer workers consume the primary exposure weights from getWmat.
        t = Clock::now();
        merge.append(aligned.ptr<uint16_t>(), 1.f/group.exposure, 0, false, false);
        time.merge += seconds(t);
        if (tone) {
            tone_source = aligned;
            tone_group = i;
        }
    }
    t = Clock::now();
    float white = 0.f;
    if (tone) {
        cv::Mat guide(tone_source.rows / 2, tone_source.cols / 2, CV_16UC4);
        for (int y = 0; y < guide.rows; ++y) {
            superraw::tone_guide_half_row(tone_source.ptr<uint16_t>(2 * y),
                                         tone_source.ptr<uint16_t>(2 * y + 1),
                                         guide.ptr<uint16_t>(y), guide.cols);
        }
        tone->log_bayer = std::move(merge).take_packed_log();
        tone->shading_guide = std::move(guide);
        if (keep_aligned_guide_source) tone->aligned_guide_source = std::move(tone_source);
        tone->source_group = tone_group;
    } else {
        white = write_packed_linear(merge.packed_log(), request);
    }
    time.output = seconds(t);
    return {white, seconds(start), time};
}

Result merge_superraw(const std::string& assets, Request request) {
    return merge_superraw_impl(assets, request, nullptr);
}

SuperRawToneInput prepare_superraw_tone(const std::string& assets, const Request& request,
                                        bool keep_aligned_guide_source) {
    require((request.width | request.height) % 4 == 0, "Invalid SuperRAW tone guide dimensions");
    SuperRawToneInput tone;
    const auto result = merge_superraw_impl(assets, request, &tone, keep_aligned_guide_source);
    tone.wall_seconds = result.wall_seconds;
    tone.stages = result.stages;
    return tone;
}

}  // namespace aihdr
