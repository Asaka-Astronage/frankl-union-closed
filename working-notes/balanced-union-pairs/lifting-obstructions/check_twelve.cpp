#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>

// Full support at the absolute lower bound of 12 rows forces 1 or 2
// completions, with the doubling alternating by tag parity.
using Mask = unsigned;
std::array<Mask, 8> cell{};
std::array<std::vector<Mask>, 3> options;
std::array<std::array<Mask, 256>, 256> joins{};
std::uint64_t count;
std::vector<int> witness;
int k, doubled_parity;

void visit(int u) {
    if (u < 0) {
        ++count;
        if (witness.empty()) {
            for (int p = 0; p < (1 << k); ++p)
                for (int t = 0; t < 8; ++t)
                    if (cell[t] & (1u << p)) witness.push_back(8 * p + t);
        }
        return;
    }
    for (Mask candidate : options[1 + (std::popcount(unsigned(u)) % 2 == doubled_parity)]) {
        if (u == 7 && !(candidate & (1u << ((1 << k) - 1)))) continue;
        cell[u] = candidate;
        bool fits = true;
        for (int v = u + 1; v < 8; ++v)
            if (joins[candidate][cell[v]] & ~cell[u | v]) {fits = false; break;}
        if (fits) visit(u - 1);
    }
}

// Independent direct labelled census with tags fixed as bits 0,1,2.
struct FixedTags {
    int n, last;
    std::uint64_t families = 0, fair = 0, skew = 0, positive = 0;
    int minimum = 100;
    std::array<int,32> selected{};
    std::array<int,8> counts{};
    explicit FixedTags(int n) : n(n), last((1<<n)-1) {}

    void visit_rows(int next, Mask used, int length) {
        if (next < 0) {
            ++families;
            for (int i=0; i<3; ++i) {
                int degree=0;
                for (int t=0; t<8; ++t) if ((t>>i)&1) degree+=counts[t];
                if (2*degree!=length) return;
            }
            ++fair;
            if (counts[0]==counts[7]) return;
            ++skew;
            for (int c: counts) if (!c) return;
            ++positive;
            if (length<minimum) minimum=length;
            return;
        }
        if (next!=last) visit_rows(next-1,used,length);
        for (int i=0; i<length; ++i)
            if (!(used & (1u << (next | selected[i])))) return;
        selected[length]=next;
        ++counts[next&7];
        visit_rows(next-1,used | (1u<<next),length+1);
        --counts[next&7];
    }

    void run() {
        visit_rows(last,0,0);
        std::cout<<"direct fixed tags n "<<n<<" families "<<families<<" fair "<<fair
                 <<" skew "<<skew<<" positive skew "<<positive<<" min "
                 <<(positive ? minimum : 0)<<'\n';
    }
};

int main() {
    for (int n=3; n<=5; ++n) FixedTags(n).run();
    for (k = 0; k <= 3; ++k) {
        const unsigned limit = 1u << (1 << k);
        for (auto &v : options) v.clear();
        for (Mask a = 1; a < limit; ++a) {
            for (Mask b = 1; b < limit; ++b) {
                Mask z = 0;
                for (int x = 0; x < (1 << k); ++x) if (a & (1u << x))
                    for (int y = 0; y < (1 << k); ++y) if (b & (1u << y))
                        z |= 1u << (x | y);
                joins[a][b] = z;
            }
            if (std::popcount(a) <= 2 && joins[a][a] == a)
                options[std::popcount(a)].push_back(a);
        }
        for (doubled_parity = 0; doubled_parity <= 1; ++doubled_parity) {
            count = 0; witness.clear();
            visit(7);
            std::cout << "points " << k+3 << " doubled parity " << doubled_parity
                      << " fixed-tag labelled tables " << count << " witness";
            for (int x : witness) std::cout << ' ' << x;
            std::cout << '\n';
        }
    }
}
