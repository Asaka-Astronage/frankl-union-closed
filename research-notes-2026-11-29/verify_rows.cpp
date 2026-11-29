// Direct verification of every pairwise union and every threshold of both orders.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <vector>
using Mask=uint64_t;
int main(int argc,char**argv){
    if(argc!=2)return 2;
    std::ifstream file(argv[1]);std::vector<Mask> f;
    for(Mask s;file>>s;)f.push_back(s);
    std::sort(f.begin(),f.end());
    std::unordered_set<Mask> known(f.begin(),f.end());
    if(f.empty()||known.size()!=f.size()||!f.back())return 2;
    Mask top=f.back();int n=64-__builtin_clzll(top);
    if(n>=64||top!=(Mask(1)<<n)-1)return 2;
    std::vector<int> h(f.size());
    for(size_t j=0;j<f.size();++j)for(size_t i=0;i<j;++i){
        Mask u=f[i]|f[j];
        if(u==f[j])h[j]=std::max(h[j],h[i]+1);
        else if(!known.count(u)){std::cerr<<"missing union\n";return 1;}
    }
    std::cout<<"points="<<n<<" members="<<f.size()<<" unordered_distinct_pairs="<<f.size()*(f.size()-1)/2<<"\n";
    for(int mode=0;mode<2;++mode){
        Mask alive=top;
        for(int t=0;t<=n;++t){
            std::array<int,64> c{};int num=0;
            for(size_t j=0;j<f.size();++j)if((mode?h[j]:__builtin_popcountll(f[j]))>=t){
                ++num;for(Mask s=f[j];s;s&=s-1)++c[__builtin_ctzll(s)];
            }
            if(!num)break;
            Mask popular=0;for(int i=0;i<n;++i)if(2*c[i]>=num)popular|=Mask(1)<<i;
            auto old=alive;alive&=popular;
            if(t==0||old!=alive){
                std::cout<<(mode?"height":"size")<<" "<<t<<" rows="<<num<<" surviving="<<std::hex<<alive<<std::dec<<" counts=";
                for(int i=0;i<n;++i)std::cout<<(i?",":"")<<c[i];std::cout<<"\n";
            }
        }
        std::cout<<(mode?"height":"size")<<" common="<<std::hex<<alive<<std::dec<<"\n";
    }
}
