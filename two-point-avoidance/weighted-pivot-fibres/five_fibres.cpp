#include <iostream>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <numeric>
#include <bit>


struct Frac {
    long long num, den;
    bool operator>(const Frac& o) const { return num * o.den > o.num * den; }
};

int main() {
    std::vector<uint32_t> tight_masks;
    for (int i = 0; i < 5; ++i) {
        for (int j = i + 1; j < 5; ++j) {
            uint32_t m = (1u << 0) | (1u << (1 << i)) | (1u << (1 << j)) |
                         (1u << ((1 << i) | (1 << j))) | (1u << 31);
            tight_masks.push_back(m);
        }
    }

    std::vector<int> pc(32);
    for (int s = 0; s < 32; ++s) pc[s] = std::popcount(static_cast<unsigned>(s));

    long long total_fibers = 0;
    long long tight_count = 0;
    int min_s5 = 1e9;
    Frac max_r_over_s5 = {-1, 1};
    uint32_t argmax_r = 0;
    Frac max_bit_def = {0, 1};
    uint32_t argmax_bit = 0;

    int min_join_s5 = 1e9;
    uint32_t argmin_join = 0;

    // Descending mask order makes every proper union with a larger row already decided.
    auto dfs = [&](auto&& self, int s, uint32_t cur, int r, int I,
                   int b0, int b1, int b2, int b3, int b4) -> void {
        if (s < 0) {
            total_fibers++;
            int s5 = 5 * I - 9 * r;
            if (s5 < min_s5) min_s5 = s5;
            if (s5 == 0) {
                tight_count++;
                bool found = false;
                for (uint32_t tm : tight_masks) if (cur == tm) found = true;
                if (!found) {
                    std::cerr << "ERROR: unexpected tight fiber " << cur << "\n";
                    exit(1);
                }
            } else {
                Frac fr{r, s5};
                if (fr > max_r_over_s5) { max_r_over_s5 = fr; argmax_r = cur; }
                int bs[5] = {b0, b1, b2, b3, b4};
                for (int i = 0; i < 5; ++i) {
                    int num = r - 5 * bs[i];
                    if (num > 0) {
                        Frac fb{num, s5};
                        if (fb > max_bit_def) { max_bit_def = fb; argmax_bit = cur; }
                    }
                }
                int hit_tight = 0;
                for (uint32_t tm : tight_masks) {
                    if ((cur & tm) == tm) {
                        hit_tight++;
                        if (hit_tight >= 2) break;
                    }
                }
                if (hit_tight >= 2 && s5 < min_join_s5) {
                    min_join_s5 = s5;
                    argmin_join = cur;
                }
            }
            return;
        }
        self(self, s - 1, cur, r, I, b0, b1, b2, b3, b4);
        uint32_t tmp = cur;
        bool ok = true;
        while (tmp) {
            int t = __builtin_ctz(tmp);
            tmp &= tmp - 1;
            if (!(cur & (1u << (s | t)))) { ok = false; break; }
        }
        if (ok) {
            self(self, s - 1, cur | (1u << s), r + 1, I + pc[s],
                 b0 + ((s >> 0) & 1), b1 + ((s >> 1) & 1), b2 + ((s >> 2) & 1),
                 b3 + ((s >> 3) & 1), b4 + ((s >> 4) & 1));
        }
    };

    dfs(dfs, 30, 1u << 31, 1, 5, 1, 1, 1, 1, 1);

    auto g1 = std::gcd(max_r_over_s5.num, max_r_over_s5.den);
    auto g2 = std::gcd(max_bit_def.num, max_bit_def.den);

    std::cout << "=== Exhaustive Verification of ALL [5] Top-Containing UC Fibers ===\n";
    std::cout << "Total fibers:          " << total_fibers << " (expected 2747402)\n";
    std::cout << "min s5 = 5I - 9r:      " << min_s5 << " (expected 0)\n";
    std::cout << "Tight fibers (s5=0):   " << tight_count << " (expected 10, exact 10 pair-cubes)\n";
    std::cout << "Max r / s5 (s5>0):     " << max_r_over_s5.num / g1 << "/" << max_r_over_s5.den / g1
              << " = " << (double)max_r_over_s5.num / max_r_over_s5.den
              << " (mask=" << argmax_r << ", r=" << __builtin_popcount(argmax_r) << ")\n";
    std::cout << "Max (r-5*b_i)/s5:      " << max_bit_def.num / g2 << "/" << max_bit_def.den / g2
              << " = " << (double)max_bit_def.num / max_bit_def.den
              << " (mask=" << argmax_bit << ")\n";
    std::cout << "Min cross-join s5:     " << min_join_s5
              << " (mask=" << argmin_join << ", r=" << __builtin_popcount(argmin_join) << ")\n";
    if (total_fibers != 2747402 || min_s5 != 0 || tight_count != 10 || min_join_s5 != 4 ||
        4 * max_r_over_s5.num != 9 * max_r_over_s5.den || max_bit_def.num != max_bit_def.den) {
        std::cerr << "VERIFICATION FAILED!\n";
        return 1;
    }
    std::cout << "ALL 5 EXHAUSTIVE [5] FIBER LEMMAS VERIFIED PASS!\n";
    return 0;
}
