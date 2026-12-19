// Packed MSB-first LinearRaw, row padding is never shared across rows.
#include <stdint.h>
#include <stddef.h>

int jtl_unpack10(const uint8_t *src, size_t bytes, uint16_t *dst,
                 size_t count, size_t samples, size_t rows) {
    if (!rows || !samples || samples > (SIZE_MAX-7)/10) return 0;
    size_t stride=(10*samples+7)/8;
    if (bytes/rows!=stride || bytes%rows || count/rows!=samples || count%rows) return 0;
    for (size_t y=0;y<rows;++y) {
        const uint8_t *p=src+y*stride;
        uint16_t *q=dst+y*samples;
        size_t i=0;
        for (;i+4<=samples;i+=4,p+=5) {
            q[i]=(p[0]<<2)|(p[1]>>6);
            q[i+1]=((p[1]&63)<<4)|(p[2]>>4);
            q[i+2]=((p[2]&15)<<6)|(p[3]>>2);
            q[i+3]=((p[3]&3)<<8)|p[4];
        }
        for (int k=0;i<samples;++i,++k)
            q[i]=(((p[k]<<8)|p[k+1])>>(6-2*k))&1023;
    }
    return 1;
}
