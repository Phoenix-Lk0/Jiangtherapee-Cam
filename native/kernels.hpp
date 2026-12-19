
typedef unsigned short ushort;
typedef float float4 __attribute__((ext_vector_type(4)));
typedef float float8 __attribute__((ext_vector_type(8)));
typedef ushort ushort8 __attribute__((ext_vector_type(8)));
typedef short short8 __attribute__((ext_vector_type(8)));
#define __global
#define __kernel static inline
#define mad24(x,y,z) ((x)*(y)+(z))
#define floor(x) __builtin_floorf(x)
#define convert_float8(x) __builtin_convertvector(x,float8)
#define convert_short8(x) __builtin_convertvector(x,short8)
#define min(a,b) ((a)<(b)?(a):(b))
#define max(a,b) ((a)>(b)?(a):(b))
#define clamp(x,l,h) min(h,max(l,x))
#define get_global_id(x) ((x)?gy:gx)

static inline float dot(float4 a,float4 b){auto c=a*b;return (c.x+c.y)+(c.z+c.w);}
static inline ushort8 vload8(int i, const ushort *p){ushort8 v;__builtin_memcpy(&v,p+i*8,16);return v;}
static inline short8 vload8(int i, const short *p){short8 v;__builtin_memcpy(&v,p+i*8,16);return v;}
static inline ushort8 abs(short8 v){return __builtin_convertvector(__builtin_elementwise_abs(v),ushort8);}
static inline short convert_short_sat_rte(float v){return short(__builtin_roundevenf(clamp(v,-32768.f,32767.f)));}
static inline ushort8 convert_ushort8_sat_rte(float8 v){return __builtin_convertvector(__builtin_elementwise_roundeven(v),ushort8);}
static inline ushort8 ext8(ushort8 v,ushort k){v.s0=k;return v.s12345670;}



#define EPS 0.001F

#define GET_MEANDIFF(ux, uy, vsrc1, mean_diff)                                                                                               \
    i_i1 = clamp(i + uy + border_size, i_lower_limit, i_upper_limit);                                                                        \
    j_i1 = clamp(j + ux + border_size, j_lower_limit, j_upper_limit);                                                                        \
    {                                                                                                                                        \
        float di = i_i1 - floor(i_i1);                                                                                                       \
        float dj = j_i1 - floor(j_i1);                                                                                                       \
        w11 = di       * dj;                                                                                                                 \
        w10 = di       * (1 - dj);                                                                                                           \
        w01 = (1 - di) * dj;                                                                                                                 \
        w00 = 1.f - w11 - w10 - w01;                                                                                                         \
    }                                                                                                                                        \
                                                                                                                                             \
    i1p_ptr = i1_ptr + (int)i_i1 * i1_stride + (int)j_i1;                                                                                    \
    i1_vec2 = vload8(0, i1p_ptr);                                                                                                            \
    i1_val2 = i1p_ptr[patch_size];                                                                                                           \
    i1_sum = 0;                                                                                                                              \
                                                                                                                                             \
    for (int m = 0; m < 8; m++)                                                                                                              \
    {                                                                                                                                        \
        i1_vec1 = i1_vec2;                                                                                                                   \
        i1_vec2 = vload8(0, i1p_ptr + (m + 1) * i1_stride);                                                                                  \
        i1_val1 = i1_val2;                                                                                                                   \
        i1_val2 = i1p_ptr[(m + 1) * i1_stride + patch_size];                                                                                 \
                                                                                                                                             \
        vec = w00 * convert_float8(i1_vec1) + w01 * convert_float8(ext8(i1_vec1,i1_val1)) +                        \
              w10 * convert_float8(i1_vec2) + w11 * convert_float8(ext8(i1_vec2,i1_val2));                         \
                                                                                                                                             \
        vsrc1[m] = convert_ushort8_sat_rte(vec);                                                                                             \
        i1_sum += (dot(vec.lo, 1.0f) + dot(vec.hi, 1.0f));                                                                                   \
    }                                                                                                                                        \
    mean_diff = convert_short_sat_rte((i1_sum - i0_sum) / 64.f);

#define COMPUTE_SSD(vsrc1, mean_diff, ssd)                                                                            \
    sum_diff = 0.f;                                                                                                   \
    for (int m = 0; m < 8; m++)                                                                                       \
    {                                                                                                                 \
        ushort8 diff = abs(convert_short8(vsrc1[m]) - convert_short8(vsrc0[m]) - mean_diff);                          \
        sum_diff += convert_float8(diff);                                                                             \
    }                                                                                                                 \
    ssd = dot(sum_diff.lo, 1.f) + dot(sum_diff.hi, 1.f);

#define COMPUTE_SSD1(vsrc1, mean_diff, ssd)                                                                           \
    sum_diff = 0.f;                                                                                                   \
    for (int m = 0; m < 8; m++)                                                                                       \
    {                                                                                                                 \
        short8 v0 = convert_short8(vload8(0, &i0_ptr[i0_idx + m * i0_stride]));                                       \
        ushort8 diff = abs(convert_short8(vsrc1[m]) - v0 - mean_diff);                                                \
        sum_diff += convert_float8(diff);                                                                             \
    }                                                                                                                 \
    ssd = dot(sum_diff.lo, 1.f) + dot(sum_diff.hi, 1.f);

#define ITERATION(dux, duy, mean_diff)                                                                                \
    dux = 0;                                                                                                          \
    duy = 0;                                                                                                          \
    for (int m = 0; m < 8; m++)                                                                                       \
    {                                                                                                                 \
        vec = convert_float8(vload8(0, &i0_ptr[i0_idx + m * i0_stride]));                                             \
        float8 diff = convert_float8(vsrc1[m]) - vec - (float)mean_diff;                                              \
                                                                                                                      \
        i0x_vec = convert_float8(vload8(0, i0x_ptr + i0x_idx + m * i0x_stride));                                      \
        i0y_vec = convert_float8(vload8(0, i0y_ptr + i0x_idx + m * i0x_stride));                                      \
                                                                                                                      \
        dux += dot(diff.lo, i0x_vec.lo);                                                                              \
        dux += dot(diff.hi, i0x_vec.hi);                                                                              \
        duy += dot(diff.lo, i0y_vec.lo);                                                                              \
        duy += dot(diff.hi, i0y_vec.hi);                                                                              \
    }

__kernel void GetDisMat(__global float  *sx,      
                        __global float  *sy,  
                        __global float  *dis,
                        __global ushort *i0_ptr, 
                        __global ushort *i1_ptr,
                        int i0_stride,  
                        int i1_stride,  
                        int flow_stride,
                        int patch_step, 
                        int border_size,
                        float i_lower_limit, 
                        float i_upper_limit,
                        float j_lower_limit, 
                        float j_upper_limit,
                        int hs, 
                        int ws,int gx,int gy)
{
    int js = get_global_id(0);
    int is = get_global_id(1);

    if (is >= hs || js >= ws)
    {
        return;
    }

    int i = is * patch_step;
    int j = js * patch_step;

    float8 vec, sum_diff;
    float w00, w01, w10, w11, i_i1, j_i1, min_ssd;
    float i0_sum = 0, i1_sum = 0;
    ushort *i1p_ptr;
    short mean_diff;
    ushort8 i1_vec1, i1_vec2;
    ushort i1_val1, i1_val2;
    short mean_value = 0;
    int patch_size = patch_step;
    int i0_idx   = mad24(i, i0_stride, j);
    int flow_idx = mad24(is, flow_stride, js);

    ushort8 vsrc0, vsrc1[8];
    float min_ux = sx[flow_idx];
    float min_uy = sy[flow_idx];

    i_i1 = clamp(i + min_uy + border_size, i_lower_limit, i_upper_limit);
    j_i1 = clamp(j + min_ux + border_size, j_lower_limit, j_upper_limit);

    float di = i_i1 - floor(i_i1);
    float dj = j_i1 - floor(j_i1);
    w11 = di       * dj;
    w10 = di       * (1 - dj);
    w01 = (1 - di) * dj;
    w00 = 1.f - w11 - w10 - w01;

    i1p_ptr = i1_ptr + (int)i_i1 * i1_stride + (int)j_i1;
    i1_vec2 = vload8(0, i1p_ptr);
    i1_val2 = i1p_ptr[patch_size];
    i1_sum = 0;

    for (int m = 0; m < 8; m++)
    {
        i1_vec1 = i1_vec2;
        i1_vec2 = vload8(0, i1p_ptr + (m + 1) * i1_stride);
        i1_val1 = i1_val2;
        i1_val2 = i1p_ptr[(m + 1) * i1_stride + patch_size];

        vec = w00 * convert_float8(i1_vec1) + w01 * convert_float8(ext8(i1_vec1,i1_val1)) + 
              w10 * convert_float8(i1_vec2) + w11 * convert_float8(ext8(i1_vec2,i1_val2));

        vsrc1[m] = convert_ushort8_sat_rte(vec);
        i1_sum += (dot(vec.lo, 1.0f) + dot(vec.hi, 1.0f));
    }

    mean_diff = convert_short_sat_rte((i1_sum - i0_sum) / 64.f);

    sum_diff = 0.f;
    for (int m = 0; m < 8; m++)
    {
        vsrc0 = vload8(0, &i0_ptr[i0_idx + m * i0_stride]);
        ushort8 diff = abs(convert_short8(vsrc1[m]) - convert_short8(vsrc0) - mean_value);
        sum_diff += convert_float8(diff);
    }
    min_ssd = dot(sum_diff.lo, 1.f) + dot(sum_diff.hi, 1.f);

    dis[flow_idx] = min_ssd;
    return;
}

__kernel void CalDiff(__global float  *sx,      
                      __global float  *sy, 
                      __global float  *sx_tmp,
                      __global float  *sy_tmp,
                      __global float  *dis1,
                      __global float  *dis2,   
                      int flow_stride,
                      int hs, 
                      int ws,int gx,int gy)
{
    int js = get_global_id(0);
    int is = get_global_id(1);

    if (is >= hs || js >= ws)
    {
        return;
    }

    int flow_idx = mad24(is, flow_stride, js);

    if (((dis2[flow_idx] - dis1[flow_idx]) / 64) < 96.0f)
    {
        sx[flow_idx] = sx_tmp[flow_idx];
        sy[flow_idx] = sy_tmp[flow_idx];
    }

    return;    
}

__kernel void InverseSearchFwd1(__global float  *sx,      __global float  *sy,
                                __global ushort *i0_ptr,  __global ushort *i1_ptr,
                                __global float  *sx_tmp,  __global float  *sy_tmp,
                                int i0_stride,   int i1_stride,  int flow_stride,
                                int patch_size,  int patch_step, int border_size,
                                float i_lower_limit, float i_upper_limit,
                                float j_lower_limit, float j_upper_limit,
                                int hs, int ws, int enlarge,int gx,int gy)
{
    int js = get_global_id(0);
    int is = get_global_id(1);

    if (is >= hs || js >= ws)
    {
        return;
    }

    int i = is * patch_step;
    int j = js * patch_step;

    int i0_idx   = mad24(i, i0_stride, j);
    int i1_idx   = mad24(i, i1_stride, j);
    int flow_idx = mad24(is, flow_stride, js);

    ushort8 vsrc0[8], vsrc1[8];
    ushort *i1p_ptr;
    ushort8 i1_vec1, i1_vec2;
    ushort i1_val1, i1_val2;

    float8 vec, sum_diff;
    float i0_sum = 0, i1_sum = 0;
    float w00, w01, w10, w11, i_i1, j_i1;
    short mean_diff;
    float cur_ssd, min_ssd;
    float min_ux = sx[flow_idx];
    float min_uy = sy[flow_idx];


    for (int k = 0; k < 8; k++)
    {
        vsrc0[k] = vload8(0, &i0_ptr[i0_idx + k * i0_stride]);
        vec = convert_float8(vsrc0[k]);
        i0_sum += (dot(vec.lo, 1.f) + dot(vec.hi, 1.f));
    }

    GET_MEANDIFF(min_ux, min_uy, vsrc1, mean_diff);
    COMPUTE_SSD(vsrc1, mean_diff, min_ssd);

    if (enlarge)
    {
        float sx_vec[4] = {sx[flow_idx] - 1.f, sx[flow_idx], sx[flow_idx] + 1.f, sx[flow_idx]};
        float sy_vec[4] = {sy[flow_idx], sy[flow_idx] - 1.f, sy[flow_idx], sy[flow_idx] + 1.f};

        for (int k = 0; k < 4; k++)
        {
            GET_MEANDIFF(sx_vec[k], sy_vec[k], vsrc1, mean_diff);
            COMPUTE_SSD(vsrc1, mean_diff, cur_ssd);

            if (cur_ssd < min_ssd)
            {
                min_ssd = cur_ssd;
                min_ux = sx_vec[k];
                min_uy = sy_vec[k];
            }
        }
    }

    int flow_idx0 = mad24(is, flow_stride, max(js - 1, 0));

    GET_MEANDIFF(sx[flow_idx0], sy[flow_idx0], vsrc1, mean_diff);
    COMPUTE_SSD(vsrc1, mean_diff, cur_ssd);

    if (cur_ssd < min_ssd)
    {
        min_ssd = cur_ssd;
        min_ux = sx[flow_idx0];
        min_uy = sy[flow_idx0];
    }

    flow_idx0 = mad24(max(is - 1, 0), flow_stride, js);

    GET_MEANDIFF(sx[flow_idx0], sy[flow_idx0], vsrc1, mean_diff);
    COMPUTE_SSD(vsrc1, mean_diff, cur_ssd);

    if (cur_ssd < min_ssd)
    {
        min_ssd = cur_ssd;
        min_ux = sx[flow_idx0];
        min_uy = sy[flow_idx0];
    }

    sx_tmp[flow_idx] = min_ux;
    sy_tmp[flow_idx] = min_uy;
}

__kernel void InverseSearchBwd1(__global float  *sx,      __global float  *sy,
                                __global ushort *i0_ptr,  __global ushort *i1_ptr,
                                __global float  *sx_tmp,  __global float  *sy_tmp,
                                int i0_stride,   int i1_stride,  int flow_stride,
                                int patch_size,  int patch_step, int border_size,
                                float i_lower_limit, float i_upper_limit,
                                float j_lower_limit, float j_upper_limit,
                                int hs, int ws, int enlarge,int gx,int gy)
{
    int js = get_global_id(0);
    int is = get_global_id(1);

    if (is >= hs || js >= ws)
    {
        return;
    }

    int i = is * patch_step;
    int j = js * patch_step;

    int i0_idx   = mad24(i, i0_stride, j);
    int i1_idx   = mad24(i, i1_stride, j);
    int flow_idx = mad24(is, flow_stride, js);

    ushort8 vsrc0[8], vsrc1[8];
    ushort *i1p_ptr;
    ushort8 i1_vec1, i1_vec2;
    ushort i1_val1, i1_val2;

    float8 vec, sum_diff;
    float i0_sum = 0, i1_sum = 0;
    float w00, w01, w10, w11, i_i1, j_i1;
    short mean_diff;
    float cur_ssd, min_ssd;
    float min_ux = sx[flow_idx];
    float min_uy = sy[flow_idx];


    for (int k = 0; k < 8; k++)
    {
        vsrc0[k] = vload8(0, &i0_ptr[i0_idx + k * i0_stride]);
        vec = convert_float8(vsrc0[k]);
        i0_sum += (dot(vec.lo, 1.f) + dot(vec.hi, 1.f));
    }

    GET_MEANDIFF(min_ux, min_uy, vsrc1, mean_diff);
    COMPUTE_SSD(vsrc1, mean_diff, min_ssd);

    if (enlarge)
    {
        float sx_vec[4] = {sx[flow_idx] - 1.f, sx[flow_idx], sx[flow_idx] + 1.f, sx[flow_idx]};
        float sy_vec[4] = {sy[flow_idx], sy[flow_idx] - 1.f, sy[flow_idx], sy[flow_idx] + 1.f};

        for (int k = 0; k < 4; k++)
        {
            GET_MEANDIFF(sx_vec[k], sy_vec[k], vsrc1, mean_diff);
            COMPUTE_SSD(vsrc1, mean_diff, cur_ssd);

            if (cur_ssd < min_ssd)
            {
                min_ssd = cur_ssd;
                min_ux = sx_vec[k];
                min_uy = sy_vec[k];
            }
        }
    }

    int flow_idx0 = mad24(is, flow_stride, min(js + 1, ws - 1));

    GET_MEANDIFF(sx[flow_idx0], sy[flow_idx0], vsrc1, mean_diff);
    COMPUTE_SSD(vsrc1, mean_diff, cur_ssd);

    if (cur_ssd < min_ssd)
    {
        min_ssd = cur_ssd;
        min_ux = sx[flow_idx0];
        min_uy = sy[flow_idx0];
    }

    flow_idx0 = mad24(min(is + 1, hs - 1), flow_stride, js);

    GET_MEANDIFF(sx[flow_idx0], sy[flow_idx0], vsrc1, mean_diff);
    COMPUTE_SSD(vsrc1, mean_diff, cur_ssd);

    if (cur_ssd < min_ssd)
    {
        min_ssd = cur_ssd;
        min_ux = sx[flow_idx0];
        min_uy = sy[flow_idx0];
    }

    sx_tmp[flow_idx] = min_ux;
    sy_tmp[flow_idx] = min_uy;
}

__kernel void InverseSearchFwd2(__global float  *sx,      __global float  *sy,
                                __global ushort *i0_ptr,  __global ushort *i1_ptr,
                                __global short  *i0x_ptr, __global short  *i0y_ptr,
                                __global float  *i0xx_sum, __global float  *i0yy_sum,
                                __global float  *i0xy_sum, __global float  *sx_tmp,
                                __global float  *sy_tmp,
                                int i0_stride,   int i1_stride,  int flow_stride, int i0x_stride,
                                int inv_stride,  int patch_size, int patch_step,  int border_size,
                                int num_inner_iter,  int hs,  int ws,
                                float i_lower_limit, float i_upper_limit,
                                float j_lower_limit, float j_upper_limit,int gx,int gy)
{
    int js = get_global_id(0);
    int is = get_global_id(1);

    if (is >= hs || js >= ws)
    {
        return;
    }

    int i = is * patch_step;
    int j = js * patch_step;

    int i0_idx   = mad24(i, i0_stride, j);
    int i1_idx   = mad24(i, i1_stride, j);
    int i0x_idx  = mad24(i, i0x_stride, j);
    int inv_idx  = mad24(is, inv_stride, js);
    int flow_idx = mad24(is, flow_stride, js);

    ushort8 vsrc1[8];
    ushort *i1p_ptr;
    ushort8 i1_vec1, i1_vec2;
    ushort i1_val1, i1_val2;

    float8 vec, sum_diff, i0x_vec, i0y_vec;
    float i0_sum = 0, i1_sum = 0;
    float w00, w01, w10, w11, i_i1, j_i1;
    short mean_diff;
    float cur_ssd, min_ssd, dux, duy;
    float min_ux = sx_tmp[flow_idx];
    float min_uy = sy_tmp[flow_idx];

    float h11 = i0yy_sum[inv_idx];
    float h22 = i0xx_sum[inv_idx];
    float h12 = i0xy_sum[inv_idx];


    for (int k = 0; k < 8; k++)
    {
        vec = convert_float8(vload8(0, &i0_ptr[i0_idx + k * i0_stride]));
        i0_sum += (dot(vec.lo, 1.f) + dot(vec.hi, 1.f));
    }

    GET_MEANDIFF(min_ux, min_uy, vsrc1, mean_diff);
    COMPUTE_SSD1(vsrc1, mean_diff, min_ssd);

    for (int t = 0; t < num_inner_iter; t++)
    {
        ITERATION(dux, duy, mean_diff);

        float dx = h11 * dux + h12 * duy;
        float dy = h12 * dux + h22 * duy;
        float cur_ux = min_ux - dx;
        float cur_uy = min_uy - dy;

        GET_MEANDIFF(cur_ux, cur_uy, vsrc1, mean_diff);
        COMPUTE_SSD1(vsrc1, mean_diff, cur_ssd);

        if (cur_ssd < min_ssd)
        {
            min_ssd = cur_ssd;
            min_ux = cur_ux;
            min_uy = cur_uy;
        }
        else
        {
            break;
        }
    }

    float delta_x = min_ux - sx_tmp[flow_idx];
    float delta_y = min_uy - sy_tmp[flow_idx];
    const float max_flow = 1.5f;
    delta_x = clamp(delta_x, -max_flow, max_flow);
    delta_y = clamp(delta_y, -max_flow, max_flow);

    sx[flow_idx] = sx_tmp[flow_idx] + delta_x;
    sy[flow_idx] = sy_tmp[flow_idx] + delta_y;
}

__kernel void InverseSearchBwd2(__global float  *sx,      __global float  *sy,
                                __global ushort *i0_ptr,  __global ushort *i1_ptr,
                                __global short  *i0x_ptr, __global short  *i0y_ptr,
                                __global float  *i0xx_sum, __global float  *i0yy_sum,
                                __global float  *i0xy_sum, __global float  *sx_tmp,
                                __global float  *sy_tmp,
                                int i0_stride,   int i1_stride,  int flow_stride, int i0x_stride,
                                int inv_stride,  int patch_size, int patch_step,  int border_size,
                                int num_inner_iter,  int hs,  int ws,
                                float i_lower_limit, float i_upper_limit,
                                float j_lower_limit, float j_upper_limit,int gx,int gy)
{
    int js = get_global_id(0);
    int is = get_global_id(1);

    if (is >= hs || js >= ws)
    {
        return;
    }

    int i = is * patch_step;
    int j = js * patch_step;

    int i0_idx   = mad24(i, i0_stride, j);
    int i1_idx   = mad24(i, i1_stride, j);
    int i0x_idx  = mad24(i, i0x_stride, j);
    int inv_idx  = mad24(is, inv_stride, js);
    int flow_idx = mad24(is, flow_stride, js);

    ushort8 vsrc1[8];
    ushort *i1p_ptr;
    ushort8 i1_vec1, i1_vec2;
    ushort i1_val1, i1_val2;

    float8 vec, sum_diff, i0x_vec, i0y_vec;
    float i0_sum = 0, i1_sum = 0;
    float w00, w01, w10, w11, i_i1, j_i1;
    short mean_diff;
    float cur_ssd, min_ssd, dux, duy;
    float min_ux = sx_tmp[flow_idx];
    float min_uy = sy_tmp[flow_idx];

    float h11 = i0yy_sum[inv_idx];
    float h22 = i0xx_sum[inv_idx];
    float h12 = i0xy_sum[inv_idx];


    for (int k = 0; k < 8; k++)
    {
        vec = convert_float8(vload8(0, &i0_ptr[i0_idx + k * i0_stride]));
        i0_sum += (dot(vec.lo, 1.f) + dot(vec.hi, 1.f));
    }

    GET_MEANDIFF(min_ux, min_uy, vsrc1, mean_diff);
    COMPUTE_SSD1(vsrc1, mean_diff, min_ssd);

    for (int t = 0; t < num_inner_iter; t++)
    {
        ITERATION(dux, duy, mean_diff);

        float dx = h11 * dux + h12 * duy;
        float dy = h12 * dux + h22 * duy;
        float cur_ux = min_ux - dx;
        float cur_uy = min_uy - dy;

        GET_MEANDIFF(cur_ux, cur_uy, vsrc1, mean_diff);
        COMPUTE_SSD1(vsrc1, mean_diff, cur_ssd);

        if (cur_ssd < min_ssd)
        {
            min_ssd = cur_ssd;
            min_ux = cur_ux;
            min_uy = cur_uy;
        }
        else
        {
            break;
        }
    }

    float delta_x = min_ux - sx_tmp[flow_idx];
    float delta_y = min_uy - sy_tmp[flow_idx];
    const float max_flow = 1.5f;
    delta_x = clamp(delta_x, -max_flow, max_flow);
    delta_y = clamp(delta_y, -max_flow, max_flow);

    sx[flow_idx] = sx_tmp[flow_idx] + delta_x;
    sy[flow_idx] = sy_tmp[flow_idx] + delta_y;
}
__kernel void InheritU16(__global float *src_x,
                         __global float *src_y,
                         __global float *dst_x,
                         __global float *dst_y,
                         int src_width,
                         int src_height,
                         int dst_width,
                         int dst_height,
                         int src_stride,
                         int dst_stride,int gx,int gy)
{
    int dx = get_global_id(0);
    int dy = get_global_id(1);

    if (dx >= dst_width || dy >= dst_height)
    {
        return;
    }

    int src_index = mad24(min(dy >> 1, src_height - 1), src_stride, min(dx >> 1, src_width - 1));
    int dst_index = mad24(dy, dst_stride, dx);

    dst_x[dst_index] = src_x[src_index] * 2.f;
    dst_y[dst_index] = src_y[src_index] * 2.f;
}
static inline float4 median1(float4* v) {
{float4 a=v[1], b=v[2];v[1]=__builtin_elementwise_min(a,b);v[2]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[5];v[4]=__builtin_elementwise_min(a,b);v[5]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[8];v[7]=__builtin_elementwise_min(a,b);v[8]=__builtin_elementwise_max(a,b);}
{float4 a=v[0], b=v[1];v[0]=__builtin_elementwise_min(a,b);v[1]=__builtin_elementwise_max(a,b);}
{float4 a=v[3], b=v[4];v[3]=__builtin_elementwise_min(a,b);v[4]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[7];v[6]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[1], b=v[2];v[1]=__builtin_elementwise_min(a,b);v[2]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[5];v[4]=__builtin_elementwise_min(a,b);v[5]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[8];v[7]=__builtin_elementwise_min(a,b);v[8]=__builtin_elementwise_max(a,b);}
{float4 a=v[0], b=v[3];v[0]=__builtin_elementwise_min(a,b);v[3]=__builtin_elementwise_max(a,b);}
{float4 a=v[5], b=v[8];v[5]=__builtin_elementwise_min(a,b);v[8]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[7];v[4]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[3], b=v[6];v[3]=__builtin_elementwise_min(a,b);v[6]=__builtin_elementwise_max(a,b);}
{float4 a=v[1], b=v[4];v[1]=__builtin_elementwise_min(a,b);v[4]=__builtin_elementwise_max(a,b);}
{float4 a=v[2], b=v[5];v[2]=__builtin_elementwise_min(a,b);v[5]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[7];v[4]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[2];v[4]=__builtin_elementwise_min(a,b);v[2]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[4];v[6]=__builtin_elementwise_min(a,b);v[4]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[2];v[4]=__builtin_elementwise_min(a,b);v[2]=__builtin_elementwise_max(a,b);}
return v[4];}
static inline float4 median2(float4* v) {
{float4 a=v[0], b=v[1];v[0]=__builtin_elementwise_min(a,b);v[1]=__builtin_elementwise_max(a,b);}
{float4 a=v[3], b=v[4];v[3]=__builtin_elementwise_min(a,b);v[4]=__builtin_elementwise_max(a,b);}
{float4 a=v[2], b=v[4];v[2]=__builtin_elementwise_min(a,b);v[4]=__builtin_elementwise_max(a,b);}
{float4 a=v[2], b=v[3];v[2]=__builtin_elementwise_min(a,b);v[3]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[7];v[6]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[5], b=v[7];v[5]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[5], b=v[6];v[5]=__builtin_elementwise_min(a,b);v[6]=__builtin_elementwise_max(a,b);}
{float4 a=v[9], b=v[10];v[9]=__builtin_elementwise_min(a,b);v[10]=__builtin_elementwise_max(a,b);}
{float4 a=v[8], b=v[10];v[8]=__builtin_elementwise_min(a,b);v[10]=__builtin_elementwise_max(a,b);}
{float4 a=v[8], b=v[9];v[8]=__builtin_elementwise_min(a,b);v[9]=__builtin_elementwise_max(a,b);}
{float4 a=v[12], b=v[13];v[12]=__builtin_elementwise_min(a,b);v[13]=__builtin_elementwise_max(a,b);}
{float4 a=v[11], b=v[13];v[11]=__builtin_elementwise_min(a,b);v[13]=__builtin_elementwise_max(a,b);}
{float4 a=v[11], b=v[12];v[11]=__builtin_elementwise_min(a,b);v[12]=__builtin_elementwise_max(a,b);}
{float4 a=v[15], b=v[16];v[15]=__builtin_elementwise_min(a,b);v[16]=__builtin_elementwise_max(a,b);}
{float4 a=v[14], b=v[16];v[14]=__builtin_elementwise_min(a,b);v[16]=__builtin_elementwise_max(a,b);}
{float4 a=v[14], b=v[15];v[14]=__builtin_elementwise_min(a,b);v[15]=__builtin_elementwise_max(a,b);}
{float4 a=v[18], b=v[19];v[18]=__builtin_elementwise_min(a,b);v[19]=__builtin_elementwise_max(a,b);}
{float4 a=v[17], b=v[19];v[17]=__builtin_elementwise_min(a,b);v[19]=__builtin_elementwise_max(a,b);}
{float4 a=v[17], b=v[18];v[17]=__builtin_elementwise_min(a,b);v[18]=__builtin_elementwise_max(a,b);}
{float4 a=v[21], b=v[22];v[21]=__builtin_elementwise_min(a,b);v[22]=__builtin_elementwise_max(a,b);}
{float4 a=v[20], b=v[22];v[20]=__builtin_elementwise_min(a,b);v[22]=__builtin_elementwise_max(a,b);}
{float4 a=v[20], b=v[21];v[20]=__builtin_elementwise_min(a,b);v[21]=__builtin_elementwise_max(a,b);}
{float4 a=v[23], b=v[24];v[23]=__builtin_elementwise_min(a,b);v[24]=__builtin_elementwise_max(a,b);}
{float4 a=v[2], b=v[5];v[2]=__builtin_elementwise_min(a,b);v[5]=__builtin_elementwise_max(a,b);}
{float4 a=v[3], b=v[6];v[3]=__builtin_elementwise_min(a,b);v[6]=__builtin_elementwise_max(a,b);}
{float4 a=v[0], b=v[6];v[0]=__builtin_elementwise_min(a,b);v[6]=__builtin_elementwise_max(a,b);}
{float4 a=v[0], b=v[3];v[0]=__builtin_elementwise_min(a,b);v[3]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[7];v[4]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[1], b=v[7];v[1]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[1], b=v[4];v[1]=__builtin_elementwise_min(a,b);v[4]=__builtin_elementwise_max(a,b);}
{float4 a=v[11], b=v[14];v[11]=__builtin_elementwise_min(a,b);v[14]=__builtin_elementwise_max(a,b);}
{float4 a=v[8], b=v[14];v[8]=__builtin_elementwise_min(a,b);v[14]=__builtin_elementwise_max(a,b);}
{float4 a=v[8], b=v[11];v[8]=__builtin_elementwise_min(a,b);v[11]=__builtin_elementwise_max(a,b);}
{float4 a=v[12], b=v[15];v[12]=__builtin_elementwise_min(a,b);v[15]=__builtin_elementwise_max(a,b);}
{float4 a=v[9], b=v[15];v[9]=__builtin_elementwise_min(a,b);v[15]=__builtin_elementwise_max(a,b);}
{float4 a=v[9], b=v[12];v[9]=__builtin_elementwise_min(a,b);v[12]=__builtin_elementwise_max(a,b);}
{float4 a=v[13], b=v[16];v[13]=__builtin_elementwise_min(a,b);v[16]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[16];v[10]=__builtin_elementwise_min(a,b);v[16]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[13];v[10]=__builtin_elementwise_min(a,b);v[13]=__builtin_elementwise_max(a,b);}
{float4 a=v[20], b=v[23];v[20]=__builtin_elementwise_min(a,b);v[23]=__builtin_elementwise_max(a,b);}
{float4 a=v[17], b=v[23];v[17]=__builtin_elementwise_min(a,b);v[23]=__builtin_elementwise_max(a,b);}
{float4 a=v[17], b=v[20];v[17]=__builtin_elementwise_min(a,b);v[20]=__builtin_elementwise_max(a,b);}
{float4 a=v[21], b=v[24];v[21]=__builtin_elementwise_min(a,b);v[24]=__builtin_elementwise_max(a,b);}
{float4 a=v[18], b=v[24];v[18]=__builtin_elementwise_min(a,b);v[24]=__builtin_elementwise_max(a,b);}
{float4 a=v[18], b=v[21];v[18]=__builtin_elementwise_min(a,b);v[21]=__builtin_elementwise_max(a,b);}
{float4 a=v[19], b=v[22];v[19]=__builtin_elementwise_min(a,b);v[22]=__builtin_elementwise_max(a,b);}
{float4 a=v[8], b=v[17];v[8]=__builtin_elementwise_min(a,b);v[17]=__builtin_elementwise_max(a,b);}
{float4 a=v[9], b=v[18];v[9]=__builtin_elementwise_min(a,b);v[18]=__builtin_elementwise_max(a,b);}
{float4 a=v[0], b=v[18];v[0]=__builtin_elementwise_min(a,b);v[18]=__builtin_elementwise_max(a,b);}
{float4 a=v[0], b=v[9];v[0]=__builtin_elementwise_min(a,b);v[9]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[19];v[10]=__builtin_elementwise_min(a,b);v[19]=__builtin_elementwise_max(a,b);}
{float4 a=v[1], b=v[19];v[1]=__builtin_elementwise_min(a,b);v[19]=__builtin_elementwise_max(a,b);}
{float4 a=v[1], b=v[10];v[1]=__builtin_elementwise_min(a,b);v[10]=__builtin_elementwise_max(a,b);}
{float4 a=v[11], b=v[20];v[11]=__builtin_elementwise_min(a,b);v[20]=__builtin_elementwise_max(a,b);}
{float4 a=v[2], b=v[20];v[2]=__builtin_elementwise_min(a,b);v[20]=__builtin_elementwise_max(a,b);}
{float4 a=v[2], b=v[11];v[2]=__builtin_elementwise_min(a,b);v[11]=__builtin_elementwise_max(a,b);}
{float4 a=v[12], b=v[21];v[12]=__builtin_elementwise_min(a,b);v[21]=__builtin_elementwise_max(a,b);}
{float4 a=v[3], b=v[21];v[3]=__builtin_elementwise_min(a,b);v[21]=__builtin_elementwise_max(a,b);}
{float4 a=v[3], b=v[12];v[3]=__builtin_elementwise_min(a,b);v[12]=__builtin_elementwise_max(a,b);}
{float4 a=v[13], b=v[22];v[13]=__builtin_elementwise_min(a,b);v[22]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[22];v[4]=__builtin_elementwise_min(a,b);v[22]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[13];v[4]=__builtin_elementwise_min(a,b);v[13]=__builtin_elementwise_max(a,b);}
{float4 a=v[14], b=v[23];v[14]=__builtin_elementwise_min(a,b);v[23]=__builtin_elementwise_max(a,b);}
{float4 a=v[5], b=v[23];v[5]=__builtin_elementwise_min(a,b);v[23]=__builtin_elementwise_max(a,b);}
{float4 a=v[5], b=v[14];v[5]=__builtin_elementwise_min(a,b);v[14]=__builtin_elementwise_max(a,b);}
{float4 a=v[15], b=v[24];v[15]=__builtin_elementwise_min(a,b);v[24]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[24];v[6]=__builtin_elementwise_min(a,b);v[24]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[15];v[6]=__builtin_elementwise_min(a,b);v[15]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[16];v[7]=__builtin_elementwise_min(a,b);v[16]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[19];v[7]=__builtin_elementwise_min(a,b);v[19]=__builtin_elementwise_max(a,b);}
{float4 a=v[13], b=v[21];v[13]=__builtin_elementwise_min(a,b);v[21]=__builtin_elementwise_max(a,b);}
{float4 a=v[15], b=v[23];v[15]=__builtin_elementwise_min(a,b);v[23]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[13];v[7]=__builtin_elementwise_min(a,b);v[13]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[15];v[7]=__builtin_elementwise_min(a,b);v[15]=__builtin_elementwise_max(a,b);}
{float4 a=v[1], b=v[9];v[1]=__builtin_elementwise_min(a,b);v[9]=__builtin_elementwise_max(a,b);}
{float4 a=v[3], b=v[11];v[3]=__builtin_elementwise_min(a,b);v[11]=__builtin_elementwise_max(a,b);}
{float4 a=v[5], b=v[17];v[5]=__builtin_elementwise_min(a,b);v[17]=__builtin_elementwise_max(a,b);}
{float4 a=v[11], b=v[17];v[11]=__builtin_elementwise_min(a,b);v[17]=__builtin_elementwise_max(a,b);}
{float4 a=v[9], b=v[17];v[9]=__builtin_elementwise_min(a,b);v[17]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[10];v[4]=__builtin_elementwise_min(a,b);v[10]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[12];v[6]=__builtin_elementwise_min(a,b);v[12]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[14];v[7]=__builtin_elementwise_min(a,b);v[14]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[6];v[4]=__builtin_elementwise_min(a,b);v[6]=__builtin_elementwise_max(a,b);}
{float4 a=v[4], b=v[7];v[4]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[12], b=v[14];v[12]=__builtin_elementwise_min(a,b);v[14]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[14];v[10]=__builtin_elementwise_min(a,b);v[14]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[7];v[6]=__builtin_elementwise_min(a,b);v[7]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[12];v[10]=__builtin_elementwise_min(a,b);v[12]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[10];v[6]=__builtin_elementwise_min(a,b);v[10]=__builtin_elementwise_max(a,b);}
{float4 a=v[6], b=v[17];v[6]=__builtin_elementwise_min(a,b);v[17]=__builtin_elementwise_max(a,b);}
{float4 a=v[12], b=v[17];v[12]=__builtin_elementwise_min(a,b);v[17]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[17];v[7]=__builtin_elementwise_min(a,b);v[17]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[10];v[7]=__builtin_elementwise_min(a,b);v[10]=__builtin_elementwise_max(a,b);}
{float4 a=v[12], b=v[18];v[12]=__builtin_elementwise_min(a,b);v[18]=__builtin_elementwise_max(a,b);}
{float4 a=v[7], b=v[12];v[7]=__builtin_elementwise_min(a,b);v[12]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[18];v[10]=__builtin_elementwise_min(a,b);v[18]=__builtin_elementwise_max(a,b);}
{float4 a=v[12], b=v[20];v[12]=__builtin_elementwise_min(a,b);v[20]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[20];v[10]=__builtin_elementwise_min(a,b);v[20]=__builtin_elementwise_max(a,b);}
{float4 a=v[10], b=v[12];v[10]=__builtin_elementwise_min(a,b);v[12]=__builtin_elementwise_max(a,b);}
return v[12];}
