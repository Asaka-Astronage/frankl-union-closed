// Search boxes of sorted singleton-trace sizes. All logarithms are integer brackets.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>

using Counts = std::array<int, 7>;
using Integer = std::int64_t;
constexpr int scale = 1024;
std::array<int, 1001> log_floor, log_ceil;

struct Search {
    int low_points, transversal, degree;
    Integer outside_patterns;
    Integer boxes = 0;
    Counts witness{};

    bool possible(Counts low, Counts high) {
        ++boxes;
        for (int i = 1; i < transversal; ++i)
            low[i] = std::max(low[i], low[i - 1]);
        for (int i = transversal - 2; i >= 0; --i)
            high[i] = std::min(high[i], high[i + 1]);
        for (int i = 0; i < transversal; ++i)
            if (low[i] > high[i]) return false;

        const int total_low = std::accumulate(low.begin(), low.begin() + transversal, 0);
        const int full = (1 << transversal) - 1;
        std::array<int, 128> multiplicity{};
        Counts incidences{}, large_incidences{};
        int penalty = 0;
        for (int subset = 1; subset <= full; ++subset) {
            const int size = std::popcount(static_cast<unsigned>(subset));
            int minimum = 1;
            for (unsigned bits = subset; bits; bits &= bits - 1) {
                int i = std::countr_zero(bits);
                if (size == 1) {
                    minimum = low[i];
                } else {
                    Integer product = Integer(multiplicity[subset ^ (1 << i)]) * low[i];
                    minimum = std::max(minimum, int((product + outside_patterns - 1) / outside_patterns));
                }
            }
            if (subset == full) minimum = std::max(minimum, 1 + low_points - transversal);
            multiplicity[subset] = minimum;
            if (size >= 3) penalty += (size - 2) * minimum;
            for (unsigned bits = subset; bits; bits &= bits - 1) {
                int i = std::countr_zero(bits);
                incidences[i] += minimum;
                if (size >= 3) large_incidences[i] += minimum;
            }
        }
        for (int i = 0; i < transversal; ++i) {
            if (incidences[i] > degree) return false;
            high[i] = std::min(high[i], low[i] + degree - incidences[i]);
        }
        const int total_high = std::accumulate(high.begin(), high.begin() + transversal, 0);
        if ((13 - 2 * transversal) * degree > 32 + 2 * (total_high - penalty)) return false;

        const int hidden_budget = std::max(0, degree + 1 - 3 * (1 << (transversal - 2)));
        Integer lower = 0, upper = 0;
        for (int i = 0; i < transversal; ++i) {
            const int other_low = total_low - low[i];
            const int exposed = std::max(0, other_low - hidden_budget);
            const int entropy = std::max(0, log_floor[low[i]] - 3 * scale);
            lower += Integer(low[i]) * exposed * entropy;
            const int budget = degree - low[i] - large_incidences[i];
            if (budget < transversal - 1) return false;

            // Every actual pair count is >= 1. Increase all coefficients to the
            // high endpoints before applying the weighted logarithm inequality.
            const int other_high = total_high - high[i];
            Integer bound = Integer(other_high) * (log_ceil[budget] - log_floor[other_high]);
            for (int j = 0; j < transversal; ++j)
                if (i != j) bound += Integer(high[j]) * log_ceil[high[j]];
            if (bound < Integer(exposed) * entropy) return false;
            upper += high[i] * bound;
        }
        for (int i = 0; i < transversal; ++i) {
            for (int j = i + 1; j < transversal; ++j) {
                if (low[i] < 8 || low[j] < 8) continue;
                const int rest = total_low - std::max(low[i], low[j]);
                lower += Integer(9) * scale * low[i] * low[j] * std::max(0, rest - hidden_budget) / (4 * rest);
            }
        }
        if (1618 * lower > 1000 * upper) return false;

        int pivot = 0;
        for (int j = 1; j < transversal; ++j)
            if (high[j] - low[j] > high[pivot] - low[pivot]) pivot = j;
        if (high[pivot] == low[pivot]) {
            witness = low;
            return true;
        }
        const int mid = (low[pivot] + high[pivot]) / 2;
        Counts left_high = high;
        left_high[pivot] = mid;
        if (possible(low, left_high)) return true;
        low[pivot] = mid + 1;
        return possible(low, high);
    }

    bool run() {
        Counts low{}, high{};
        low.fill(1);
        high.fill(std::min<Integer>(outside_patterns,
                  degree - (1 << (transversal - 1)) + 1 - low_points + transversal));
        return possible(low, high);
    }
};

int main(int argc, char** argv) {
    std::ifstream table("log_bounds.txt");
    for (int i = 1; i <= 1000; ++i)
        if (!(table >> log_floor[i] >> log_ceil[i])) return 2;
    const int min_points = argc > 1 ? std::atoi(argv[1]) : 4;
    const int max_points = argc > 2 ? std::atoi(argv[2]) : 55;
    bool any_survivor = false;
    for (int b = min_points; b <= max_points; ++b) {
        for (int t = 4; t <= std::min(b, 7); ++t) {
            int survivors = 0;
            Integer boxes = 0;
            for (int d = std::max(5, b - t + (1 << (t - 1))); d <= 55; ++d) {
                // Parent and transversal bound from round 14.
                const int rows = 8 + b - t + (1 << t) - 1 + t * (d - b + t - (1 << (t - 1)));
                if (13 * d > 4 * rows) continue;
                Search search{b, t, d, Integer(1) << (3 + b - t)};
                if (search.run()) {
                    ++survivors;
                    any_survivor = true;
                    std::cerr << "survivor b=" << b << " t=" << t << " d=" << d << " sizes";
                    for (int i = 0; i < t; ++i) std::cerr << ' ' << search.witness[i];
                    std::cerr << '\n';
                }
                boxes += search.boxes;
            }
            std::cout << "b=" << b << " t=" << t << " boxes=" << boxes
                      << " feasible_d=" << survivors << '\n';
        }
    }
    return any_survivor;
}
