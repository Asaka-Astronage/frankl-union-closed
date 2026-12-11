// Enumerate the compatible six-dimensional slices that can realize sparse
// equality or a violation in dimension seven. All masks use bit x for row x.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using Mask=std::uint64_t;
using Key=std::pair<int,int>;
int pop(Mask x){return __builtin_popcountll(x);}
int first(Mask x){return __builtin_ctzll(x);}
Mask bit(int x){return Mask(1)<<x;}
int B(int m){int k=31-__builtin_clz((unsigned)m);return (k+2)*m-(2<<k);}
struct Slice{Mask f;int size,cost;};
bool eligible(int a,int x,int b,int y){
    int N=a+b;
    return N<64 && 7*(x+y)<=6*B(N) && x+y+b<=B(N);
}
bool has_twins(Mask low,Mask high,const Mask cols[6]){
    for(int i=0;i<6;i++){
        if(!(low&cols[i]) && !(high&~cols[i]))return true;
        for(int k=0;k<i;k++)if(!((low|high)&(cols[i]^cols[k])))return true;
    }
    return false;
}
int main(){
    Mask cols[6]={};
    for(int i=0;i<6;i++)for(int x=0;x<64;x++)if(x&(1<<i))cols[i]|=bit(x);
    std::vector<Slice> highs;
    std::set<Key> high_keys;
    Slice s;
    std::ifstream hi("high_slices.txt");
    while(hi>>s.f>>s.size>>s.cost){highs.push_back(s);high_keys.emplace(s.size,s.cost);}
    std::array<int,6> p={0,1,2,3,4,5};
    std::vector<std::array<Mask,64>> images;
    do{
        std::array<Mask,64> perm;
        for(int x=0;x<64;x++){
            int z=0;
            for(int i=0;i<6;i++)if(x&(1<<i))z|=1<<p[i];
            perm[x]=bit(z);
        }
        images.push_back(perm);
    }while(std::next_permutation(p.begin(),p.end()));
    std::map<Key,std::vector<Mask>> lows;
    lows[{1,0}]={1};
    for(int n=2;n<=6;n++){
        std::ifstream lo("low_slices"+std::to_string(n)+".txt");
        while(lo>>s.f>>s.size>>s.cost){
            bool needed=false;
            for(auto h:high_keys)if(eligible(s.size,s.cost,h.first,h.second)){needed=true;break;}
            if(!needed)continue;
            std::set<Mask> orbit;
            for(const auto& perm:images){
                Mask f=0;
                for(Mask v=s.f;v;v&=v-1)f|=perm[first(v)];
                orbit.insert(f);
            }
            auto& bucket=lows[{s.size,s.cost}];
            bucket.insert(bucket.end(),orbit.begin(),orbit.end());
        }
    }
    std::uint64_t tests[64]={},compatible[64]={},ties[64]={},unexplained[64]={},violations[64]={};
    for(auto h:highs){
        Mask allowed=0;
        for(int x=0;x<64;x++){
            bool ok=true;
            for(Mask v=h.f;v;v&=v-1)if(!(h.f&bit(x|first(v)))){ok=false;break;}
            if(ok)allowed|=bit(x);
        }
        for(const auto& bucket:lows){
            int a=bucket.first.first,x=bucket.first.second,N=a+h.size;
            if(!eligible(a,x,h.size,h.cost))continue;
            tests[N]+=bucket.second.size();
            for(Mask f:bucket.second){
                if(f&~allowed)continue;
                compatible[N]++;
                int gap=x+h.cost+h.size+pop(f&h.f)-B(N);
                if(gap<0)violations[N]++;
                if(gap==0){
                    ties[N]++;
                    if(!has_twins(f,h.f,cols))unexplained[N]++;
                }
            }
        }
    }
    std::ofstream log("glue7.tsv");
    log<<"N\ttested\tcompatible\tequal\ttwin_free_equal\tviolations\n";
    for(int N=2;N<64;N++)
        log<<N<<'\t'<<tests[N]<<'\t'<<compatible[N]<<'\t'<<ties[N]<<'\t'<<unexplained[N]<<'\t'<<violations[N]<<'\n';
}
