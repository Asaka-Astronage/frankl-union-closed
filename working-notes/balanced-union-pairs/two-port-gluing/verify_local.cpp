// Independent fixed-tag enumeration of all UC families on at most five points.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>

using Count = std::uint64_t;
using Support = std::uint32_t;


// Closed probability polygon: x=P(11), y=P(00)-P(11), 2 P(10)=1-2x-y.
// A point in all three *strict* domain halfplanes exists iff each is
// strict at some vertex, since we can average those vertices.
bool regular_feasible(int n, const std::array<int,4>& size, const int degrees[4][3]) {
    using Line=std::array<std::int64_t,3>; // A*x+B*y+C >= 0
    std::vector<Line> lines{{1,0,0},{0,1,0},{-2,-1,1}};
    auto [d,a,b,h]=size;
    std::int64_t scale=d*a*b*h;
    for (int k=0;k<n-2;++k) {
        auto D=scale*degrees[0][k]/d, A=scale*degrees[1][k]/a;
        auto B=scale*degrees[2][k]/b, H=scale*degrees[3][k]/h;
        lines.push_back({2*(A+B-D-H), A+B-scale-2*D, scale-A-B});
    }
    unsigned strict=0;
    for (unsigned i=0;i<lines.size();++i) for (unsigned j=0;j<i;++j) {
        auto [a1,b1,c1]=lines[i];
        auto [a2,b2,c2]=lines[j];
        auto v=a1*b2-a2*b1, x=b1*c2-b2*c1, y=c1*a2-c2*a1;
        if (!v) continue;
        if (v<0) {v=-v;x=-x;y=-y;}
        unsigned active=0;
        bool good=true;
        for (unsigned k=0;k<lines.size();++k) {
            auto [a0,b0,c0]=lines[k];
            auto value=a0*x+b0*y+c0*v;
            if (value<0) {good=false;break;}
            if (k<3 && value>0) active |= 1u<<k;
        }
        if (good) strict |= active;
    }
    return strict==7;
}

struct Census {
    int n, top;
    Count families=0, four=0, viable=0, negative=0, equal=0, all_slopes=0;
    Count any_positive=0, any_equal=0, regular_checks=0;
    explicit Census(int n_) : n(n_), top((1<<n)-1) {}

    void test(Support f) {
        ++families;
        std::array<int,4> size{};
        int degrees[4][3]{};
        for (Support bits=f;bits;bits&=bits-1) {
            int row=std::countr_zero(bits);
            ++size[row&3];
            for (int k=2;k<n;++k) degrees[row&3][k-2]+=(row>>k)&1;
        }
        auto [d,a,b,h]=size;
        if (!(d && a && b && h)) return;
        ++four;
        if (d>h) {
            ++regular_checks;
            assert(!regular_feasible(n,size,degrees));
        }
        int num=0,den=0;
        for (int k=0;k<n-2;++k) {
            int left=(degrees[1][k]*b+degrees[2][k]*a-a*b)*d*h;
            int right=(d*h-degrees[0][k]*h-degrees[3][k]*d)*a*b;
            if (!right) {
                if (left) return;
                continue;
            }
            if (right<0) { left=-left; right=-right; }
            if (left<=0 || (den && left*den!=right*num)) return;
            num=left; den=right;
        }
        ++any_positive;
        assert(h>=d);
        if (h==d) {
            ++any_equal;
            assert(f&1);
            std::array<Support,5> columns{};
            int classes=0;
            for (int i=0;i<n;++i) {
                Support column=0;
                for (Support bits=f;bits;bits&=bits-1) {
                    int row=std::countr_zero(bits);
                    if (row & (1<<i)) column |= Support{1}<<row;
                }
                int j=0;
                while (j<classes && columns[j]!=column) ++j;
                if (j==classes) columns[classes++]=column;
            }
            assert(std::popcount(f)==(1<<classes));
        }
        if (den && num>=den) return;
        ++viable;
        if (!den) ++all_slopes;
        assert(h>=d);
        if (h==d) {
            ++equal;
            assert(a*b<=d*h);
        }
        if (a*b>d*h) ++negative;
    }

    void visit(int row, Support f) {
        if (row<0) {test(f);return;}
        visit(row-1,f);
        for (Support bits=f;bits;bits&=bits-1) {
            int other=std::countr_zero(bits);
            if (!(f & (Support{1} << (row|other)))) return;
        }
        visit(row-1,f | (Support{1} << row));
    }
};

int main() {
    for (int n=2;n<=5;++n) {
        Census c(n);
        c.visit(c.top-1, Support{1} << c.top);
        std::cout << n << " families " << c.families << " full " << c.four
                  << " viable " << c.viable << " all-slopes " << c.all_slopes
                  << " d=h " << c.equal << " ab>dh " << c.negative
                  << " positive-slope " << c.any_positive << " positive-slope d=h " << c.any_equal << " weak-private d>h excluded " << c.regular_checks << '\n';
    }
}
