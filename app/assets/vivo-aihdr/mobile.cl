#pragma OPENCL FP_CONTRACT OFF

static int reflect101(int coordinate, int length) {
    int period = 2 * (length - 1);
    int position = coordinate % period;
    if (position < 0) position += period;
    return min(position, period - position);
}

__kernel void warpCfa(__global const ushort* raw, __global ushort* output,
                      __constant const float* transforms, int width, int height) {
    int x = get_global_id(0);
    int y = get_global_id(1);
    int phase_x = x & 1;
    int phase_y = y & 1;
    __constant const float* m = transforms + 9 * (2 * phase_y + phase_x);
    float sx = x >> 1;
    float sy = y >> 1;
    float w = m[6] * sx + m[7] * sy + m[8];
    float scaled_inverse = w != 0 ? 32.0f / w : 0;
    int qx = convert_int_rte((m[0] * sx + m[1] * sy + m[2]) * scaled_inverse);
    int qy = convert_int_rte((m[3] * sx + m[4] * sy + m[5]) * scaled_inverse);
    int x0 = 2 * reflect101(qx >> 5, width / 2) + phase_x;
    int x1 = 2 * reflect101((qx >> 5) + 1, width / 2) + phase_x;
    int y0 = (2 * reflect101(qy >> 5, height / 2) + phase_y) * width;
    int y1 = (2 * reflect101((qy >> 5) + 1, height / 2) + phase_y) * width;
    int fx = qx & 31;
    int fy = qy & 31;
    uint top = raw[y0 + x0] * (32 - fx) + raw[y0 + x1] * fx;
    uint bottom = raw[y1 + x0] * (32 - fx) + raw[y1 + x1] * fx;
    output[y * width + x] = (top * (32 - fy) + bottom * fy + 512) >> 10;
}

__kernel void grayRgb(__global const ushort* source, __global uchar* output,
                      int width, float gain) {
    int x = get_global_id(0);
    int y = get_global_id(1);
    int top = (2 * y) * width + 2 * x;
    int bottom = top + width;
    uint3 sum = convert_uint3(vload3(top, source)) + convert_uint3(vload3(top + 1, source))
              + convert_uint3(vload3(bottom, source)) + convert_uint3(vload3(bottom + 1, source));
    uint3 base = sum >> 2;
    uint3 remainder = sum & 3;
    int3 round_up = (remainder > 2) | ((remainder == 2) & ((base & 1) != 0));
    float3 rgb = fmin(convert_float3(base + convert_uint3(round_up & 1)) * gain, (float3)16383);
    float luminance = (.299f * rgb.x + .587f * rgb.y + .114f * rgb.z) * (255.f / 16383.f);
    output[y * (width / 2) + x] = convert_uchar_rte(luminance);
}
