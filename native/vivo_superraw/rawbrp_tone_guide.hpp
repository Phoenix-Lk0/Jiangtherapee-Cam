#pragma once

#include <cstddef>
#include <cstdint>

#if defined(__aarch64__)
#include <arm_neon.h>
#endif

namespace superraw {

// Downsample interleaved Bayer quads by two in each dimension. Each phase
// remains independent, and the integer sum is rounded once, half up.
inline void tone_guide_half_row(const uint16_t* top, const uint16_t* bottom,
                                uint16_t* output, size_t quads) {
    size_t quad = 0;
#if defined(__aarch64__)
    for (; quad + 1 < quads; quad += 2) {
        const auto top_a = vreinterpretq_u64_u16(vld1q_u16(top + 8 * quad));
        const auto top_b = vreinterpretq_u64_u16(vld1q_u16(top + 8 * quad + 8));
        const auto bottom_a = vreinterpretq_u64_u16(vld1q_u16(bottom + 8 * quad));
        const auto bottom_b = vreinterpretq_u64_u16(vld1q_u16(bottom + 8 * quad + 8));
        const auto a = vreinterpretq_u16_u64(vzip1q_u64(top_a, top_b));
        const auto b = vreinterpretq_u16_u64(vzip2q_u64(top_a, top_b));
        const auto c = vreinterpretq_u16_u64(vzip1q_u64(bottom_a, bottom_b));
        const auto d = vreinterpretq_u16_u64(vzip2q_u64(bottom_a, bottom_b));
        auto low = vaddl_u16(vget_low_u16(a), vget_low_u16(b));
        auto high = vaddl_high_u16(a, b);
        low = vaddq_u32(low, vaddl_u16(vget_low_u16(c), vget_low_u16(d)));
        high = vaddq_u32(high, vaddl_high_u16(c, d));
        vst1q_u16(output + 4 * quad, vrshrn_high_n_u32(vrshrn_n_u32(low, 2), high, 2));
    }
#endif
    for (; quad < quads; ++quad) {
        for (size_t phase = 0; phase < 4; ++phase) {
            const size_t sample = 8 * quad + phase;
            const uint32_t sum = uint32_t(top[sample]) + top[sample + 4]
                               + bottom[sample] + bottom[sample + 4];
            output[4 * quad + phase] = static_cast<uint16_t>((sum + 2) / 4);
        }
    }
}

}  // namespace superraw
