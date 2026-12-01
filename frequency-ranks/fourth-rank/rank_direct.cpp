// Directly enumerate sorted singleton sizes. No boxes or floating point arithmetic.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>

using Integer = std::int64_t;
constexpr int unit = 4096;
std::array<int, 600> log_floor, log_ceil;

struct Census {
    int marked, transversal, degree, cap, required_sum;
    Integer ambient;
    std::array<int, 6> arm{};
    Integer tuples = 0, passed_counts = 0, survived = 0;

    void check(int total) {
        ++tuples;
        const int full = (1 << transversal) - 1;
        std::array<int, 64> minimum{};
        std::array<int, 6> available{}, incidence{};
        available.fill(degree);
        int overlap = 0;
        for (int s = 1; s <= full; ++s) {
            const int size = std::popcount(static_cast<unsigned>(s));
            int count = 1;
            for (int i = 0; i < transversal; ++i) {
                if (!(s & (1 << i))) continue;
                if (size == 1) count = arm[i];
                else {
                    Integer product = Integer(arm[i]) * minimum[s ^ (1 << i)];
                    count = std::max(count, int(1 + (product - 1) / ambient));
                }
            }
            if (s == full) count = std::max(count, 1 + marked - transversal);
            minimum[s] = count;
            if (size > 2) overlap += (size - 2) * count;
            for (int i = 0; i < transversal; ++i) {
                if (!(s & (1 << i))) continue;
                incidence[i] += count;
                if (size != 2) available[i] -= count;
            }
        }
        if (32 + 2 * (total - overlap) < (13 - 2 * transversal) * degree) return;
        if (*std::max_element(incidence.begin(), incidence.begin() + transversal) > degree) return;
        ++passed_counts;
        const int hidden = std::max(0, degree + 1 - 3 * (1 << (transversal - 2)));
        Integer lower = 0, upper = 0;
        for (int i = 0; i < transversal; ++i) {
            const int other = total - arm[i];
            const int entropy = std::max(0, log_floor[arm[i]] - 3 * unit);
            lower += Integer(arm[i]) * std::max(0, other - hidden) * entropy;
            Integer row = Integer(other) * (log_ceil[available[i]] - log_floor[other]);
            for (int j = 0; j < transversal; ++j)
                if (i != j) row += Integer(arm[j]) * log_ceil[arm[j]];
            if (row < Integer(std::max(0, other - hidden)) * entropy) return;
            upper += arm[i] * row;
            if (arm[i] < 8) continue;
            for (int j = 0; j < i; ++j) {
                if (arm[j] < 8) continue;
                const int rest = total - std::max(arm[i], arm[j]);
                lower += Integer(9 * unit / 4) * arm[i] * arm[j] * std::max(0, rest - hidden) / rest;
            }
        }
        if (1618 * lower <= 1000 * upper) ++survived;
    }
    void enumerate(int next, int sum, int least) {
        if (sum + (transversal - next) * cap < required_sum) return;
        if (next == transversal) {
            check(sum);
            return;
        }
        for (int k = least; k <= cap; ++k) {
            arm[next] = k;
            enumerate(next + 1, sum + k, k);
        }
    }
};

int main() {
    std::ifstream table("direct_logs.txt");
    for (int i = 1; i < 600; ++i)
        if (!(table >> log_floor[i] >> log_ceil[i])) return 2;
    Integer survivors = 0;
    for (int t = 4; t <= 6; ++t) {
        Integer candidates = 0, after = 0, remaining = 0;
        for (int b = t; b <= 55; ++b) for (int d = std::max(5,b); d <= 55; ++d) {
            const int q = b - t;
            const Integer H = Integer(1) << (3 + q);
            const int cap = std::min<Integer>(H, d - q - (1 << (t - 1)) + 1);
            int penalties = (t - 2) * q;
            for (int s = 1; s < (1 << t); ++s)
                penalties += std::max(0, std::popcount(static_cast<unsigned>(s)) - 2);
            const int rhs = (13 - 2 * t) * d - 32 + 2 * penalties;
            Census instance{b,t,d,cap,(rhs+1)/2,H};
            instance.enumerate(0,0,1);
            candidates += instance.tuples;
            after += instance.passed_counts;
            remaining += instance.survived;
        }
        std::cout << "t=" << t << " exact tuples=" << candidates << " pass incidence=" << after
                  << " pass entropy=" << remaining << '\n';
        survivors += remaining;
    }
    return survivors != 0;
}
