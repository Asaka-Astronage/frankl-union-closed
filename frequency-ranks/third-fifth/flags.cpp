// Certify the third frequency on six points after upward compression of two head coordinates.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>

using Mask = uint32_t;
using Score = std::array<int,4>;
struct Layer { Mask mask; Score score; };

bool dominated(const Score& a, const Score& b) {
    for (int j=0;j<4;++j) if (a[j]>b[j]) return false;
    return true;
}
int main() {
    std::vector<Layer> layers;
    for (Mask m=1;m<(1u<<16);m+=2) {
        bool closed=true;
        for(int x=0;x<16 && closed;++x) if (m&(1u<<x))
            for(int y=0;y<x;++y) if ((m&(1u<<y)) && !(m&(1u<<(x|y)))) {closed=false;break;}
        if (!closed) continue;
        Score s{};
        for(int j=0;j<4;++j) for(int x=0;x<16;++x) if(m&(1u<<x))
            s[j]+=5*((x>>j)&1)-2;
        layers.push_back({m,s});
    }
    int tops=0, intervals=0, tested=0;
    for (const auto& top:layers) {
        if (!(top.mask&(1u<<15))) continue;
        bool sep=true;
        for(int i=0;i<4;++i) for(int j=0;j<i;++j) {
            bool diff=false;
            for(int x=0;x<16;++x) if ((top.mask&(1u<<x)) && (((x>>i)^(x>>j))&1)) diff=true;
            if (!diff) sep=false;
        }
        if(!sep) continue;
        ++tops;
        std::vector<Layer> contained;
        for(const auto& l:layers) if(!(l.mask & ~top.mask)) contained.push_back(l);
        for(const auto& bot:contained) {
            ++intervals;
            std::vector<Score> front;
            for(const auto& mid:contained) {
                if(bot.mask & ~mid.mask) continue;
                bool drop=false;
                for(const auto& v:front) if(dominated(v,mid.score)) {drop=true;break;}
                if(drop) continue;
                front.erase(std::remove_if(front.begin(),front.end(),[&](auto& v) {
                    return dominated(mid.score,v);
                }),front.end());
                front.push_back(mid.score);
            }
            for(size_t i=0;i<front.size();++i) for(size_t j=i;j<front.size();++j) {
                ++tested;
                bool ok=false;
                for(int x=0;x<4;++x)
                    if(top.score[x]+bot.score[x]+front[i][x]+front[j][x]>=0) ok=true;
                if(!ok) {
                    std::cerr<<"counterexample in interval "<<bot.mask<<" "<<top.mask<<"\n";
                    return 1;
                }
            }
        }
    }
    std::cout<<"n=6, k=3, target 2/5. Layers="<<layers.size()<<", separating top layers="
             <<tops<<", intervals="<<intervals<<", unordered frontier pairs="<<tested
             <<", violations=0\n";
}
