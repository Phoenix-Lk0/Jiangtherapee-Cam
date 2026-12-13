#include "processor.hpp"
#include "runtime.hpp"

#include <fstream>
#include <jni.h>

namespace {
std::string utf8(JNIEnv* env, jstring value) {
    aihdr::require(value != nullptr, "Missing AIHDR path or CFA");
    const char* text = env->GetStringUTFChars(value, nullptr);
    aihdr::require(text != nullptr, "Cannot read AIHDR path");
    try {
        std::string result(text);
        env->ReleaseStringUTFChars(value, text);
        return result;
    } catch (...) {
        env->ReleaseStringUTFChars(value, text);
        throw;
    }
}
}

static jdoubleArray fuse_impl(bool superraw,
    JNIEnv* env, jclass, jstring assets, jstring output, jint width, jint height, jstring cfa,
    jfloatArray shot_noise, jfloatArray read_variance, jfloat red, jfloat green, jfloat blue,
    jobjectArray frames, jintArray counts, jfloatArray exposure, jfloatArray exposure_seconds,
    jfloat reference_gain = 1.f, jstring aligned_output = nullptr) {
    try {
        aihdr::require(frames && counts && exposure && (superraw || (shot_noise && read_variance)),
                       "Missing AIHDR bracket");
        const jsize groups = env->GetArrayLength(counts);
        const jsize frame_count = env->GetArrayLength(frames);
        aihdr::require(groups >= 1 && groups <= 3 && groups == env->GetArrayLength(exposure) &&
                       (!shot_noise || groups == env->GetArrayLength(shot_noise)) &&
                       (!read_variance || groups == env->GetArrayLength(read_variance)) &&
                       (!exposure_seconds || groups == env->GetArrayLength(exposure_seconds)) &&
                       frame_count >= 1 && frame_count <= 12, "Invalid AIHDR bracket");
        jint sizes[3]{};
        jfloat ratios[3]{}, shot[3]{NAN, NAN, NAN}, read[3]{NAN, NAN, NAN}, seconds[3]{};
        env->GetIntArrayRegion(counts, 0, groups, sizes);
        env->GetFloatArrayRegion(exposure, 0, groups, ratios);
        if (shot_noise) env->GetFloatArrayRegion(shot_noise, 0, groups, shot);
        if (read_variance) env->GetFloatArrayRegion(read_variance, 0, groups, read);
        if (exposure_seconds) env->GetFloatArrayRegion(exposure_seconds, 0, groups, seconds);
        if (env->ExceptionCheck()) return nullptr;
        aihdr::Request request{width, height, utf8(env, cfa), utf8(env, output), shot[0], read[0],
                               {red, green, blue}, {}, reference_gain};
        int frame = 0;
        for (int group = 0; group < groups; ++group) {
            aihdr::require(sizes[group] > 0 && sizes[group] <= 4 && sizes[group] <= frame_count - frame,
                           "Invalid AIHDR frame count");
            aihdr::Group bracket{ratios[group], {}, shot[group], read[group], seconds[group]};
            for (int i = 0; i < sizes[group]; ++i) {
                auto path = static_cast<jstring>(env->GetObjectArrayElement(frames, frame++));
                if (env->ExceptionCheck()) return nullptr;
                bracket.inputs.push_back(utf8(env, path));
                env->DeleteLocalRef(path);
            }
            request.groups.push_back(std::move(bracket));
        }
        aihdr::require(frame == frame_count, "Unused AIHDR frames");
        int source_group = 0;
        aihdr::Result result;
        if (aligned_output) {
            const auto tone = aihdr::prepare_superraw_tone(utf8(env, assets), request, true);
            const auto write = [](const std::string& path, const void* data, size_t size) {
                std::ofstream file(path, std::ios::binary | std::ios::trunc);
                file.write(static_cast<const char*>(data), size);
                file.close();
                aihdr::require(bool(file), "Cannot write SuperRAW tone input");
            };
            write(request.output, tone.log_bayer.data(), tone.log_bayer.size() * sizeof(uint16_t));
            const auto& source = tone.aligned_guide_source;
            aihdr::require(source.isContinuous(), "Non-contiguous SuperRAW tone input");
            write(utf8(env, aligned_output), source.data, source.total() * source.elemSize());
            result = {1.f, tone.wall_seconds, tone.stages};
            source_group = static_cast<int>(tone.source_group);
        } else {
            result = superraw ? aihdr::merge_superraw(utf8(env, assets), std::move(request))
                              : aihdr::merge(utf8(env, assets), std::move(request));
        }
        const auto& stages = result.stages;
        const jdouble metrics[] = {result.linear_white, result.wall_seconds, stages.model,
                                   double(stages.tiles), stages.setup, stages.raw_read,
                                   stages.registration, stages.reference_rgb, stages.packing,
                                   stages.stitching, stages.exposure_alignment, stages.merge, stages.output,
                                   double(source_group)};
        const jsize metric_count = sizeof(metrics) / sizeof(metrics[0]) - (aligned_output ? 0 : 1);
        auto values = env->NewDoubleArray(metric_count);
        if (values) env->SetDoubleArrayRegion(values, 0, metric_count, metrics);
        return values;
    } catch (const std::exception& error) {
        if (!env->ExceptionCheck()) {
            jclass exception = env->FindClass("java/io/IOException");
            if (exception) env->ThrowNew(exception, error.what());
        }
        return nullptr;
    }
}

extern "C" JNIEXPORT jdoubleArray JNICALL Java_com_prismraw_camera_VivoAihdr_fuse(
    JNIEnv* env, jclass type, jstring assets, jstring output, jint width, jint height, jstring cfa,
    jfloatArray shot_noise, jfloatArray read_variance, jfloat red, jfloat green, jfloat blue,
    jobjectArray frames, jintArray counts, jfloatArray exposure, jfloatArray exposure_seconds) {
    return fuse_impl(false, env, type, assets, output, width, height, cfa, shot_noise, read_variance,
                     red, green, blue, frames, counts, exposure, exposure_seconds);
}

extern "C" JNIEXPORT jdoubleArray JNICALL Java_com_prismraw_camera_VivoAihdr_fuseSuperRaw(
    JNIEnv* env, jclass type, jstring assets, jstring output, jint width, jint height, jstring cfa,
    jfloatArray shot_noise, jfloatArray read_variance, jfloat red, jfloat green, jfloat blue,
    jobjectArray frames, jintArray counts, jfloatArray exposure) {
    return fuse_impl(true, env, type, assets, output, width, height, cfa, shot_noise, read_variance,
                     red, green, blue, frames, counts, exposure, nullptr);
}

extern "C" JNIEXPORT jdoubleArray JNICALL Java_com_prismraw_camera_VivoAihdr_fuseSuperRawWithGain(
    JNIEnv* env, jclass type, jstring assets, jstring output, jint width, jint height, jstring cfa,
    jfloatArray shot_noise, jfloatArray read_variance, jfloat red, jfloat green, jfloat blue,
    jobjectArray frames, jintArray counts, jfloatArray exposure, jfloat reference_gain) {
    return fuse_impl(true, env, type, assets, output, width, height, cfa, shot_noise, read_variance,
                     red, green, blue, frames, counts, exposure, nullptr, reference_gain);
}

extern "C" JNIEXPORT jdoubleArray JNICALL Java_com_prismraw_camera_VivoAihdr_prepareSuperRawTone(
    JNIEnv* env, jclass type, jstring assets, jstring output, jint width, jint height, jstring cfa,
    jfloatArray shot_noise, jfloatArray read_variance, jfloat red, jfloat green, jfloat blue,
    jobjectArray frames, jintArray counts, jfloatArray exposure, jfloat reference_gain,
    jstring aligned_output) {
    return fuse_impl(true, env, type, assets, output, width, height, cfa, shot_noise, read_variance,
                     red, green, blue, frames, counts, exposure, nullptr, reference_gain, aligned_output);
}
