#include <algorithm>
#include <array>
#include <bit>
#include <fstream>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>

using Mask = uint64_t;
#ifndef COLUMN_COUNT
#define COLUMN_COUNT 5
#endif
constexpr int n=COLUMN_COUNT, nr=1<<n;
using Degrees = std::array<int,n>;
int max_size;
constexpr Mask one=1;
int pop(Mask x) { return std::popcount(x); }
int low(Mask x) { return std::countr_zero(x); }
std::array<Mask,n> point{};
Mask merge_row[nr][8][256]{};

struct Group {
    int s;
    Degrees f;
    std::vector<Mask> families;
};
std::vector<Group> groups;
std::unordered_map<uint64_t,int> index_by_key;
std::array<std::vector<int>,1<<n> by_abundant;
std::vector<int> first;
uint64_t families=0, joins=0;
void record(Mask F) {
    ++families;
    const int s=pop(F);
    if(s<2) return;
    Degrees f;
    uint64_t key=s;
    for(int i=0;i<n;++i) { f[i]=pop(F&point[i]); key=128*key+f[i]; }
    auto [it,fresh]=index_by_key.emplace(key,groups.size());
    if(fresh) {
        int high=0;
        for(int i=0;i<n;++i) if(2*f[i]>=s) high|=1<<i;
        by_abundant[high].push_back(groups.size());
        if(std::is_sorted(f.begin(),f.end())) first.push_back(groups.size());
        groups.push_back({s,f,{}});
    }
    groups[it->second].families.push_back(F);
}
void generate(int j,Mask F,int size) {
    record(F);
    if(size==max_size) return;
    for(int z=j;z>=0;--z) {
        bool ok=true;
        for(Mask t=F;t;t&=t-1) if(!(F&(one<<(z|low(t))))) {ok=false;break;}
        if(ok) generate(z-1,F|(one<<z),size+1);
    }
}
int count_join(Mask F, Mask G, int limit) {
    Mask result=0;
    for(;F;F&=F-1) {
        const auto &j=merge_row[low(F)];
        for(int b=0;b<8;++b) result|=j[b][(G>>(8*b))&255];
        if(pop(result)>=limit) break;
    }
    return pop(result);
}
int main(int argc,char**argv) {
    if(argc!=3)return 1;
    max_size=std::atoi(argv[1]);
    if(max_size<2 || max_size>nr)return 1;
    for(int i=0;i<n;++i) for(int j=0;j<nr;++j) if(j&(1<<i)) point[i]|=one<<j;
    for(int i=0;i<nr;++i) for(int b=0;b<8;++b) for(Mask k=1;k<256;++k)
        merge_row[i][b][k]=merge_row[i][b][k&(k-1)]|(one<<(i|(8*b+low(k))));
    generate(nr-1,0,0);
    std::cout<<"families "<<families<<" signatures "<<groups.size()<<" sorted "<<first.size()<<std::endl;
    std::ifstream bounds(argv[2]);
    if(!bounds) return 1;
    std::vector<std::vector<std::vector<int>>> cut(max_size+1,
        std::vector<std::vector<int>>(max_size+1));
    int ca,cb,cp,cd;
    while(bounds>>ca>>cb>>cp>>cd) if(ca<=max_size && cb<=max_size) {
        if(cut[ca][cb].empty()) cut[ca][cb].resize(ca*cb,-1);
        cut[ca][cb][cp]=cd;
    }
    for(int id:first) {
        const auto &A=groups[id];
        int free=0;
        for(int i=0;i<n;++i) if(2*A.f[i]<A.s) free|=1<<i;
        for(int sub=free;;sub=(sub-1)&free) {
            for(int jd:by_abundant[sub]) {
                const auto &B=groups[jd];
                if(B.s>A.s) continue;
                int P=0;
                for(int i=0;i<n;++i) P=std::max(P,A.f[i]*B.s+B.f[i]*A.s);
                if(P>=A.s*B.s)continue;
                const int limit=cut.at(A.s).at(B.s).at(P);
                if(limit<0)return 4;
                for(Mask F:A.families) for(Mask G:B.families) {
                    int d=count_join(F,G,nr+1);
                    ++joins;
                    if(d<=limit) {
                        std::cout<<"witness "<<F<<" "<<G<<" d="<<d<<" bound="<<limit<<std::endl;
                        return 2;
                    }
                }
            }
            if(sub==0) break;
        }
    }
    std::cout<<"balanced low pairs "<<joins<<" witnesses 0"<<std::endl;
}
