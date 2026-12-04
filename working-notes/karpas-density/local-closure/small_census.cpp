// Enumerate P1 families in increasing bit-mask order. A missing set with two
// selected immediate predecessors is forbidden. Test local unions at leaves.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
using Bits = std::uint64_t;
struct Census {
    int n, N;
    std::array<Bits,32> parents{};
    std::array<Bits,5> columns{};
    std::array<int,4> best{};
    explicit Census(int dimension) : n(dimension), N(1<<n) {
        for (int a=0; a<N; ++a) for (int i=0; i<n; ++i) if ((a>>i)&1) {
            parents[a] |= Bits(1) << (a^(1<<i));
            columns[i] |= Bits(1) << a;
        }
    }
    void count(int a, Bits family, int shadow) {
        if (a < N) {
            int p=std::popcount(family & parents[a]);
            if (p<=1) count(a+1, family, shadow+(p>0));
            count(a+1, family|(Bits(1)<<a), shadow);
            return;
        }
        if (family<2) return;
        int members=std::popcount(family);
        if (members < *std::min_element(best.begin(),best.end())) return;
        for (int i=0; i<n; ++i) if (2*std::popcount(columns[i]&family)>=members) return;
        best[0]=std::max(best[0],members);
        if (2*shadow>N) return;  // UC3 implies P2
        best[1]=std::max(best[1],members);
        if (members<=std::min(best[2],best[3])) return;
        int least=n+1;
        for (int x=0; x<N; ++x) if ((family>>x)&1)
            for (int y=x+1; y<N; ++y) if (((family>>y)&1) && !((family>>(x|y))&1))
                least=std::min(least,std::popcount(unsigned(x^y)));
        for (int t=3; t<=4; ++t) if (least>t) best[t-1]=std::max(best[t-1],members);
    }
};
int main() {
    for (int n=3; n<=5; ++n) {
        Census c(n); c.count(0,0,0);
        std::cout << n;
        for (int m:c.best) std::cout << ' ' << m;
        std::cout << '\n';
    }
}
