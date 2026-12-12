// Called after the enumeration code has defined the peeling and mask operations.
#include <array>
#include <cassert>
#include <cstring>
#include <zlib.h>
#include "logs.inc"

using I64 = long long;
static gzFile output;
static std::array<std::array<int16_t,8>,256> expansion;
static Mask previous;
static int sizes[7], pairs[7], layers, best;
static I64 min_score[65][65], max_score[65][65];
static Mask min_family[65][65], max_family[65][65];
static unsigned long long total[65][65], half[65][65], chains[65][65];
static void start_table() {
    char path[80]; std::snprintf(path,sizeof(path),"data/families%d.bin.gz",n);
    output=gzopen(path,"wb1"); if (!output) std::abort();
    gzbuffer(output,1<<18);
    for (int i=0;i<256;++i) for (int b=0;b<8;++b) expansion[i][b]=(i>>b)&1;
}
// Subset zeta transform, square, then invert to recover all ordered union counts.
template<int stride,bool inverse> static inline void transform(int16_t* a) {
    for (int j=0;j<64;j+=2*stride) for(int k=0;k<stride;++k)
        a[j+stride+k]+=(inverse?-1:1)*a[j+k];
    if constexpr(stride<32) transform<2*stride,inverse>(a);
}
static void bare_profile(Mask f, int orbit) {
    alignas(16) int16_t u[64];
    Mask bits=f;
    for(int k=0;k<8;k++,bits>>=8) std::memcpy(u+8*k,expansion[bits&255].data(),16);
    transform<1,false>(u);
    for(auto &x:u) x*=x;
    transform<1,true>(u);
    best=0;
    for(int i=0;i<n;i++) best=std::max(best,count(f&coord[i]));
    layers=0;
    for(Mask rest=f;rest;) {
        Mask next=peel(rest),layer=rest^next;
        int mass=0;
        for(Mask a=layer;a;a&=a-1) mass+=u[first(a)];
        sizes[layers]=count(layer); pairs[layers++]=mass; rest=next;
    }
    // Little-endian delta mask, highest frequency numerator, layer count, orbit,
    // then the layer sizes and pair counts. The top layer follows by subtraction.
    unsigned char row[32]; int pos=0;
    Mask delta=f^previous; previous=f;
    for(int k=0;k<8;k++,delta>>=8) row[pos++]=delta&255;
    row[pos++]=best; row[pos++]=layers; row[pos++]=orbit&255; row[pos++]=orbit>>8;
    for(int k=0;k<layers-1;k++) {
        row[pos++]=sizes[k]; row[pos++]=pairs[k]&255; row[pos++]=pairs[k]>>8;
    }
    if(gzwrite(output,row,pos)!=pos) std::abort();
}
static void record(Mask f,int orbit) {
    ++classes; labelled+=orbit;
    const int empty=f&1;
    if (!empty) bare_profile(f,orbit);
    int m=count(f), largest=best, ishalf=0;
    for(int i=0;i<n;i++) if(2*count(f&coord[i])==m) ishalf=1;
    // An interval for K in bits: score/(m*m*2^36) +/- 3/2^36.
    I64 score=-(I64)m*m*log_lo[m];
    for(int h=0;h<layers;h++) {
        int a=sizes[h],v=pairs[h]+2*empty*a;
        score+=(I64)v*(log_lo[v]-log_lo[a]);
    }
    auto &num=total[m][largest];
    if(!num || score<min_score[m][largest]) {
        min_score[m][largest]=score; min_family[m][largest]=f;
    }
    if(!num || score>max_score[m][largest]) {
        max_score[m][largest]=score; max_family[m][largest]=f;
    }
    ++num; half[m][largest]+=ishalf; chains[m][largest]+=(layers+empty==m);
}
static void end_table() {
    if(gzclose(output)!=Z_OK) std::abort();
    std::printf("# n=%d classes=%llu labelled=%llu\n",n,classes,labelled);
    std::puts("m\tfreq\tcount\thalf_point\tchains\tmin_score\tmax_score\tmin_mask\tmax_mask");
    for(int m=1;m<=64;m++) for(int k=1;k<=m;k++) if(total[m][k])
        std::printf("%d\t%d\t%llu\t%llu\t%llu\t%lld\t%lld\t%llx\t%llx\n",
            m,k,total[m][k],half[m][k],chains[m][k],min_score[m][k],max_score[m][k],
            (unsigned long long)min_family[m][k],(unsigned long long)max_family[m][k]);
}
