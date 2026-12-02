#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <vector>

// A bit at index s represents the nonempty subset with point mask s, 1..31.
using Family = std::uint32_t;
using Degrees = std::array<int, 5>;
using Permutation = std::array<int, 5>;

Family bit(int s) { return Family(1) << s; }
int size_of(Family bits) { return __builtin_popcount(bits); }
int first_bit(Family bits) { return __builtin_ctz(bits); }

void require(bool ok, const char* detail) {
    if (!ok) throw std::runtime_error(detail);
}

template<class Visitor>
void extend_family(Family family, int start, int top, Visitor& visit) {
    visit(family);
    for (int a = start; a <= top; ++a) {
        if (family & bit(a)) continue;
        Family grown = family | bit(a);
        for (Family rows = family; rows; rows &= rows - 1)
            grown |= bit(a | first_bit(rows));
        // a is the first newly added subset. Previously skipped subsets stay absent.
        extend_family(grown, a + 1, top, visit);
    }
}

Family rename_points(Family family, const Permutation& perm) {
    Family renamed = 0;
    for (; family; family &= family - 1) {
        int row = 0;
        for (int s = first_bit(family); s; s &= s - 1)
            row |= 1 << perm[first_bit(s)];
        renamed |= bit(row);
    }
    return renamed;
}

Family canonical(Family family, int b) {
    Permutation perm{0, 1, 2, 3, 4};
    Family best = family;
    do { best = std::min(best, rename_points(family, perm)); }
    while (std::next_permutation(perm.begin(), perm.begin() + b));
    return best;
}

struct Problem {
    int head_size, low_size, numerator, denominator;
    bool fixed_size;
};

void check_lift(Family traces, Problem p, int expected_size, int d) {
    const int h = p.head_size, n = h + p.low_size, C = 1 << h;
    std::vector<int> rows;
    for (int a = 0; a < C; ++a) rows.push_back(a);
    for (Family bits = traces; bits; bits &= bits - 1)
        rows.push_back((first_bit(bits) << h) | (C - 1));
    std::set<int> unique(rows.begin(), rows.end());
    require(int(unique.size()) == expected_size && unique.size() == rows.size(), "wrong rows");
    int support = 0;
    for (int a : rows) {
        support |= a;
        for (int b : rows) require(unique.count(a | b), "union missing");
    }
    require(support == (1 << n) - 1, "wrong support");
    std::vector<int> degrees;
    for (int i = 0; i < n; ++i) {
        int freq = 0;
        for (int a : rows) freq += (a >> i) & 1;
        for (int j = 0; j < i; ++j) {
            bool different = false;
            for (int a : rows) different |= ((a >> i) ^ (a >> j)) & 1;
            require(different, "equal point columns");
        }
        degrees.push_back(freq);
    }
    require(*std::min_element(degrees.begin(), degrees.begin() + h) > d, "head not intrinsic");
    std::sort(degrees.rbegin(), degrees.rend());
    require(degrees[h] == d && p.denominator * d == p.numerator * expected_size,
            "rank or frequency mismatch");
}

void print_classes(const std::map<Family, int>& classes, int b) {
    for (auto [family, orbit] : classes) {
        Permutation perm{0, 1, 2, 3, 4};
        int stabilizer = 0, permutations = 0;
        do {
            ++permutations;
            stabilizer += rename_points(family, perm) == family;
        } while (std::next_permutation(perm.begin(), perm.begin() + b));
        require(orbit * stabilizer == permutations, "orbit-stabilizer mismatch");
        std::cout << "representative=" << family << " orbit=" << orbit << " low_rows=";
        for (Family bits = family; bits; bits &= bits - 1) {
            if (bits != family) std::cout << ",";
            std::cout << first_bit(bits);
        }
        std::cout << "\n";
    }
}

void classify(Problem problem) {
    const auto [h, b, p, r, fixed] = problem;
    const int top = (1 << b) - 1, C = 1 << h;
    std::array<Family, 5> point_columns{};
    std::array<Family, 32> misses{};
    for (int s = 1; s <= top; ++s) {
        for (int i = 0; i < b; ++i)
            if (s & (1 << i)) point_columns[i] |= bit(s);
        for (int t = 1; t <= top; ++t)
            if (!(s & t)) misses[t] |= bit(s);
    }
    // 2M - sum(degrees of the b low points) <= C (2+b).
    require(2*r > b*p, "size bound requires positive denominator");
    const int upper_M = std::min(1 << (h+b), r*C*(b+2)/(2*r-b*p));
    const int highest_d = fixed ? p : p*upper_M/r;
    const int lowest_d = fixed ? p : 1;
    int nonempty = 0, separating = 0, labeled = 0;
    std::map<Family, int> classes;
    std::map<std::pair<int, int>, int> parameters;
    auto visit = [&](Family family) {
        if (!family) return;
        ++nonempty;
        if (!(family & bit(top))) return;
        const int trace_count = size_of(family);
        Degrees base_degree{};
        for (int i = 0; i < b; ++i) {
            const Family col = family & point_columns[i];
            for (int j = 0; j < i; ++j)
                if (col == (family & point_columns[j])) return;
            base_degree[i] = size_of(col);
        }
        ++separating;
        int first_d = std::max(lowest_d, *std::max_element(base_degree.begin(), base_degree.begin()+b));
        if (first_d > highest_d) return;
        // For hitting sets of the same size, the largest baseline incidence sum
        // gives the best upper bound on the number of additional rows.
        std::array<int, 6> baseline;
        baseline.fill(-1);
        for (int t = 1; t <= top; ++t) {
            if (misses[t] & family) continue;
            int sum = 0;
            for (int i = 0; i < b; ++i)
                if (t & (1 << i)) sum += base_degree[i];
            int k = size_of(t);
            baseline[k] = std::max(baseline[k], sum);
        }
        for (int d = first_d; d <= highest_d; ++d) {
            int required = (r*d + p-1)/p;
            int extra = (C-1)*trace_count;
            for (int k = 1; k <= b; ++k)
                if (baseline[k] >= 0) extra = std::min(extra, k*d - baseline[k]);
            if (C + trace_count + extra < required) continue;
            require(extra == 0 && required == C + trace_count && r*d == p*required,
                    "survivor needs explicit multiplicity lifting");
            // Every nonempty trace now has just one row, and the head cube is full.
            check_lift(family, problem, required, d);
            ++parameters[{d, required}];
            ++labeled;
            ++classes[canonical(family, b)];
        }
    };
    extend_family(0, 1, top, visit);
    std::cout << "h=" << h << " b=" << b << " bound_M=" << upper_M
              << " checked_d=" << lowest_d << ".." << highest_d
              << " nonempty_D=" << nonempty << " full_separating_D=" << separating << "\n";
    for (auto [pair, n] : parameters)
        std::cout << "d=" << pair.first << " M=" << pair.second << " labeled=" << n << "\n";
    std::cout << "verified_labeled=" << labeled << " classes=" << classes.size() << "\n";
    print_classes(classes, b);
}

int main() {
    classify({3, 4, 4, 13, true});
    classify({4, 5, 5, 22, false});
    classify({4, 4, 4, 21, false});
}
