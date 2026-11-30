// A full-support family is encoded by a bit for each subset of [n], 0 <= n <= 6.
// Orderly generation by cardinality layers, following Brinkmann and Deklerck.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>

using Mask = std::uint64_t;
using Group = std::vector<int>;
constexpr Mask bit(int i) { return Mask{1} << i; }
int count(Mask m) { return __builtin_popcountll(m); }
int first(Mask m) { return __builtin_ctzll(m); }

struct Counts {
    Mask iso = 0, labeled = 0, tight = 0, fair = 0, tightLabeled = 0, fairLabeled = 0;
    std::map<std::vector<int>, int> shapes;
};

class Census {
    int n, top;
    std::vector<std::array<int, 64>> actions;
    Group whole;
    std::array<Mask, 7> layers{}, columns{};
    Counts withEmpty, withoutEmpty;

    Mask image(Mask sets, int perm) const {
        Mask result = 0;
        for (; sets; sets &= sets - 1) result |= bit(actions[perm][first(sets)]);
        return result;
    }

    void test(Mask rows, Mask weight, Counts &totals) {
        ++totals.iso;
        totals.labeled += weight;
        const int m = count(rows);
        bool fair = true;
        for (int i = 0; i < n; ++i) {
            int twice = 2 * count(rows & columns[i]);
            if (twice > m) return;
            if (twice < m) fair = false;
        }
        ++totals.tight;
        totals.tightLabeled += weight;
        totals.fair += fair;
        if (fair) totals.fairLabeled += weight;

        std::vector<Mask> distinct;
        std::vector<int> reps, sizes;
        for (int i = 0; i < n; ++i) {
            Mask column = rows & columns[i];
            auto it = std::find(distinct.begin(), distinct.end(), column);
            if (it == distinct.end()) {
                distinct.push_back(column);
                reps.push_back(i);
                sizes.push_back(1);
            } else {
                ++sizes[it - distinct.begin()];
            }
        }
        Mask quotient = 0;
        for (Mask left = rows; left; left &= left - 1) {
            int row = first(left), reduced = 0;
            for (std::size_t j = 0; j < reps.size(); ++j)
                if (row & (1 << reps[j])) reduced |= 1 << j;
            quotient |= bit(reduced);
        }
        if (count(quotient) != (1 << reps.size())) {
            std::cerr << "COUNTEREXAMPLE n=" << n << " row_mask=" << rows << std::endl;
            std::exit(2);
        }
        std::sort(sizes.begin(), sizes.end());
        ++totals.shapes[sizes];
    }

    // candidates already pass every union test with previously chosen rows.
    void extend(Mask rows, Mask candidates, int size, Mask layer,
                const Group &higher, const Group &stabilizer) {
        Mask weight = actions.size() / stabilizer.size();
        test(rows | bit(0), weight, withEmpty);
        if (n) test(rows, weight, withoutEmpty);
        for (int k = size; k >= 1; --k) {
            Mask choices = candidates & layers[k];
            const Group &base = (k == size ? higher : stabilizer);
            while (choices) {
                int r = 63 - __builtin_clzll(choices);
                choices ^= bit(r);
                candidates ^= bit(r); // later children cannot add r
                Mask updated = (k == size ? layer : 0) | bit(r);
                Group fixed;
                if (base.size() > 1) {
                    bool canonical = true;
                    for (int p : base) {
                        Mask moved = image(updated, p);
                        if (moved > updated) { canonical = false; break; }
                        if (moved == updated) fixed.push_back(p);
                    }
                    if (!canonical) continue;
                }
                Mask newRows = rows | bit(r), next = candidates;
                for (Mask left = candidates; left; left &= left - 1) {
                    int s = first(left);
                    if (!(newRows & bit(r | s))) next ^= bit(s);
                }
                extend(newRows, next, k, updated, base, base.size() == 1 ? base : fixed);
            }
        }
    }

public:
    explicit Census(int points) : n(points), top((1 << n) - 1) {
        for (int r = 0; r <= top; ++r) {
            layers[count(r)] |= bit(r);
            for (int i = 0; i < n; ++i)
                if (r & (1 << i)) columns[i] |= bit(r);
        }
        std::vector<int> perm(n);
        std::iota(perm.begin(), perm.end(), 0);
        do {
            std::array<int, 64> action{};
            for (int r = 1; r <= top; ++r)
                action[r] = action[r & (r - 1)] | (1 << perm[first(r)]);
            whole.push_back(static_cast<int>(actions.size()));
            actions.push_back(action);
        } while (std::next_permutation(perm.begin(), perm.end()));
    }

    void run() {
        Mask candidates = 0;
        for (int r = 1; r < top; ++r) candidates |= bit(r);
        extend(bit(top), candidates, n, bit(top), whole, whole);
        const Mask iso[] = {1,1,3,14,165,14480,108281182}; // A108798
        const Mask labeled[] = {1,1,4,45,2271,1373701,75965474236ULL}; // A102894
        if (withEmpty.iso != iso[n] || withEmpty.labeled != labeled[n])
            throw std::runtime_error("OEIS census mismatch");
        for (int e : {1,0}) {
            const Counts &c = e ? withEmpty : withoutEmpty;
            std::cout << n << ' ' << e << ' ' << c.iso << ' ' << c.labeled << ' '
                      << c.tight << ' ' << c.fair << ' ' << c.tightLabeled << ' '
                      << c.fairLabeled << '\n';
            for (const auto &entry : c.shapes) {
                std::cout << "  blocks [";
                for (std::size_t j = 0; j < entry.first.size(); ++j)
                    std::cout << (j ? "+" : "") << entry.first[j];
                std::cout << "] iso=" << entry.second << '\n';
            }
        }
        std::cout << std::flush;
    }
};

int main(int argc, char **argv) {
    int maxN = argc == 1 ? 6 : std::stoi(argv[1]);
    if (maxN < 0 || maxN > 6) return 1;
    std::cout << "n has_empty iso labeled tight_iso fair_iso tight_labeled fair_labeled\n";
    for (int n = 0; n <= maxN; ++n) Census(n).run();
    std::cout << "PASS: exhaustive quotient tests and OEIS A108798/A102894 counts.\n";
}
