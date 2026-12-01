#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
using Bits = std::uint32_t;

struct Search {
    int n, top;
    std::array<Bits, 5> columns{};
    long long families = 0, eligible = 0, violations = 0;
    int best_num = 1, best_den = 1;
    Bits best = 0;
    explicit Search(int n) : n(n), top((1<<n)-1) {
        for (int x=1; x<=top; ++x)
            for (int i=0; i<n; ++i)
                if ((x>>i)&1) columns[i] |= Bits(1)<<x;
    }
    void check(Bits f) {
        ++families;
        int m=__builtin_popcount(f), d=0;
        for (int i=0;i<n;++i) d=std::max(d,__builtin_popcount(f&columns[i]));
        bool hit=false;
        for (int i=0;i<n;++i) for(int j=0;j<n;++j)
            if(i!=j && __builtin_popcount(f&columns[i])==d && !(f&~(columns[i]|columns[j]))) hit=true;
        if(!hit) return;
        ++eligible;
        if(3*d<2*m) ++violations;
        if(d*best_den<m*best_num) {best_num=d;best_den=m;best=f;}
    }
    void visit(int x, Bits f, Bits forced) {
        if (x==top) {check(f|(Bits(1)<<top));return;}
        if (!(forced&(Bits(1)<<x))) visit(x+1,f,forced);
        for (Bits b=f;b;b&=b-1) forced |= Bits(1)<<(x|__builtin_ctz(b));
        visit(x+1,f|(Bits(1)<<x),forced);
    }
    void run() {
        visit(1,0,0);
        int g=std::gcd(best_num,best_den);
        std::cout<<"n="<<n<<" full-support empty-free="<<families<<" eligible="<<eligible
                 <<" failures="<<violations<<" min="<<best_num/g<<"/"<<best_den/g<<" example";
        for(int x=1;x<=top;++x)if(best&(Bits(1)<<x))std::cout<<" "<<x;
        std::cout<<"\n";
    }
};
int main(){for(int n=2;n<=5;++n) Search(n).run();}
