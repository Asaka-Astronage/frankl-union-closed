// Enumerate singleton supports after all coordinates outside S have been compressed.
// Each output profile lists the degrees still compatible with the incidence bounds.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <vector>

namespace {
constexpr int max_points = 8;
struct Profiles {
    int b, s, dimensions, full, max_degree;
    std::array<int, max_points> columns{}, support_sizes{}, fixed_degrees{}, histories{};
    long long visited = 0, surviving = 0;

    Profiles(int low_points, int hit_size, int cutoff)
        : b(low_points), s(hit_size), dimensions(4 + b - s), full((1 << s) - 1),
          max_degree(cutoff) {
        std::fill_n(fixed_degrees.begin(), s, 1 << (s - 1));
    }

    void test(int fixed_rows, int full_traces) {
        ++visited;
        const int reserve = std::max(0, b - s + 1 - full_traces);
        const int cells = 1 << dimensions;
        std::vector<int> degrees;
        for (int d = 1; d <= max_degree; ++d) {
            const int min_rows = (17 + b) * d / b + 1;
            int total_slack = 0, total_singles = 0, imbalance = 0;
            bool feasible = true;
            for (int i = 0; i < s; ++i) {
                const int slack = d - fixed_degrees[i] - reserve;
                const int known = 1 + support_sizes[i];
                const int harris = d * cells / (cells + std::max(0, min_rows - 16 - d));
                const int singles =
                    std::min({slack, (1 << support_sizes[i]) - known, harris - known});
                if (singles < 0) {
                    feasible = false;
                    break;
                }
                total_slack += slack;
                total_singles += singles;
                imbalance = std::min(imbalance, singles - slack);
            }
            const int added = std::min((total_slack + total_singles) / 2, total_slack + imbalance);
            if (feasible && 16 + fixed_rows + reserve + added >= min_rows)
                degrees.push_back(d);
        }
        if (degrees.empty())
            return;
        ++surviving;
        for (int j = 0; j < dimensions; ++j)
            std::cout << columns[j] << ' ';
        std::cout << '|';
        for (int d : degrees)
            std::cout << ' ' << d;
        std::cout << '\n';
    }

    bool can_append(int mask) const {
        // Lexicographically least sorted columns under relabelling S. For equal
        // histories, a 1 at a higher-numbered bit can be moved to a lower one.
        for (int i = 0; i < s; ++i)
            if (!(mask & (1 << i)))
                for (int k = i + 1; k < s; ++k)
                    if ((mask & (1 << k)) && histories[i] == histories[k])
                        return false;
        return true;
    }

    void enumerate(int j, int first, int fixed_rows, int full_traces) {
        if (j == dimensions) {
            test(fixed_rows, full_traces);
            return;
        }
        for (int mask = first; mask <= full; ++mask) {
            if (!can_append(mask))
                continue;
            columns[j] = mask;
            const int cube = 1 << __builtin_popcount(static_cast<unsigned>(mask));
            for (int i = 0; i < s; ++i)
                if (mask & (1 << i)) {
                    ++support_sizes[i];
                    fixed_degrees[i] += cube / 2;
                    histories[i] |= 1 << j;
                }
            enumerate(j + 1, mask, fixed_rows + cube - 1, full_traces + (mask == full));
            for (int i = 0; i < s; ++i)
                if (mask & (1 << i)) {
                    --support_sizes[i];
                    fixed_degrees[i] -= cube / 2;
                    histories[i] ^= 1 << j;
                }
        }
    }
};
} // namespace

int main(int argc, char **argv) {
    if (argc != 4)
        return 2;
    int b = std::atoi(argv[1]), s = std::atoi(argv[2]), d = std::atoi(argv[3]);
    if (b < 4 || b > 8 || s < 4 || s > b || d < 0 || d > 178)
        return 2;
    Profiles scan(b, s, d);
    scan.enumerate(0, 0, scan.full, 1);
    std::cout << "profiles " << scan.visited << " surviving " << scan.surviving << '\n';
}
