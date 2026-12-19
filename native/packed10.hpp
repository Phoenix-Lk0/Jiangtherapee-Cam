#pragma once
namespace n7 {
// Android RAW10: four MSBs bytes followed by a byte of low pairs, pixel 0 first.
// arm64 Android and the x64 verification host store the result little endian.
inline void unpack10(const unsigned char* __restrict src, unsigned short* __restrict dst,
                     unsigned groups) {
    for (unsigned i=0; i<groups; ++i,src+=5,dst+=4) {
        unsigned low=src[4];
        dst[0]=(src[0]<<2)|(low&3);
        dst[1]=(src[1]<<2)|((low>>2)&3);
        dst[2]=(src[2]<<2)|((low>>4)&3);
        dst[3]=(src[3]<<2)|(low>>6);
    }
}
}
