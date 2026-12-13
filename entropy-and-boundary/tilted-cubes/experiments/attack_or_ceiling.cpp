#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_map>
#include <unordered_set>
#include <vector>

using u32 = uint32_t;

inline double h2(double p) {
    if (p <= 0.0 || p >= 1.0) return 0.0;
    return -p * std::log2(p) - (1.0 - p) * std::log2(1.0 - p);
}

const double H34 = h2(0.75);
const double DELTA0 = 1.0 - H34;

std::vector<u32> close_uc(const std::vector<u32>& gens, size_t max_size = 512) {
    std::vector<u32> F;
    std::unordered_set<u32> seen;
    for (u32 g : gens) if (seen.insert(g).second) F.push_back(g);
    for (size_t i = 0; i < F.size(); ++i) {
        u32 a = F[i];
        size_t cur = F.size();
        for (size_t j = 0; j < cur; ++j) {
            u32 u = a | F[j];
            if (seen.insert(u).second) {
                F.push_back(u);
                if (F.size() > max_size) return {};
            }
        }
    }
    std::sort(F.begin(), F.end());
    return F;
}

struct Res {
    double Q;
    double R;
    double pmax;
    double bound;
};

Res eval_Q(const std::vector<u32>& F, int n) {
    int m = (int)F.size();
    if (m <= 1) return {-1e9, 0, 0, 0};
    double logm = std::log2((double)m);

    //   pmax_all (standard Frankl p_max) AND pmax_nonconst (ignoring constant-1 bits!).

    std::vector<int> cnt(n, 0);
    for (u32 x : F) for (int i = 0; i < n; ++i) if ((x >> i) & 1u) cnt[i]++;
    int best_c = 0;
    for (int i = 0; i < n; ++i) {
        if (cnt[i] < m && cnt[i] > best_c) best_c = cnt[i];
    }
    double pmax = (double)best_c / m;

    std::unordered_map<u32, int> or_cnt;
    or_cnt.reserve(m * 2);
    for (int i = 0; i < m; ++i) {
        or_cnt[F[i]] += 1;
        for (int j = i + 1; j < m; ++j) {
            or_cnt[F[i] | F[j]] += 2;
        }
    }
    double tot = (double)m * m;
    double H_or = 0.0;
    for (auto& [k, v] : or_cnt) {
        double q = v / tot;
        H_or -= q * std::log2(q);
    }
    double R = H_or / logm;
    double bound = 1.0 - 4.0 * DELTA0 * (1.0 - pmax) * (1.0 - pmax);
    return {R - bound, R, pmax, bound};
}

// Exhaustive n=4 DFS
std::vector<u32> uc4_masks;
void dfs4(int x, u32 mask) {
    if (x < 0) {
        if (mask && (mask & (mask - 1))) uc4_masks.push_back(mask);
        return;
    }
    dfs4(x - 1, mask);
    u32 m = mask;
    bool ok = true;
    while (m) {
        int y = __builtin_ctz(m);
        u32 u = x | y;
        if (u != (u32)x && !((mask >> u) & 1u)) { ok = false; break; }
        m &= m - 1;
    }
    if (ok) dfs4(x - 1, mask | (1u << x));
}

int main() {
    std::cout << std::fixed << std::setprecision(8);
    std::cout << "delta0 = 1 - h2(3/4) = " << DELTA0 << ", 4*delta0 = " << 4*DELTA0 << "\n\n";

    // 1. Exhaustive n=4
    dfs4(15, 0);
    double maxQ4 = -1e9;
    Res best4{};
    int best4_m = 0;
    int viol4 = 0;
    for (u32 mask : uc4_masks) {
        std::vector<u32> F;
        for (int i = 0; i < 16; ++i) if ((mask >> i) & 1u) F.push_back(i);
        auto res = eval_Q(F, 4);
        if (res.Q > 1e-9) viol4++;
        if (res.Q > maxQ4) { maxQ4 = res.Q; best4 = res; best4_m = (int)F.size(); }
    }
    std::cout << "=== 1. Exhaustive n=4 (" << uc4_masks.size() << " UC families, non-const p_max) ===\n";
    std::cout << "  violations=" << viol4 << "  max Q=" << maxQ4
              << "  (|F|=" << best4_m << " pmax=" << best4.pmax << " R=" << best4.R << " bound=" << best4.bound << ")\n\n";

    // 2. Massive C++20 SA directly maximizing Q(F) on n = 5..14
    std::cout << "=== 2. Brutal SA Maximizing Q(F) on n = 5, 6, 7, 8, 9, 10, 12, 14 ===\n";
    std::mt19937_64 rng(2026121377ULL);
    for (int n : {5, 6, 7, 8, 9, 10, 12, 14}) {
        double maxQ = -1e9;
        Res best{};
        int best_m = 0;
        int viols = 0;
        std::vector<u32> best_F;
        u32 full = (1u << n) - 1;
        int restarts = (n <= 10) ? 150 : 80;
        int steps = (n <= 10) ? 600 : 350;

        for (int r = 0; r < restarts; ++r) {
            int kg = 2 + (rng() % std::min(n + 3, 10));
            std::vector<u32> gens;
            if (r % 4 != 0) gens.push_back(0);
            for (int i = 0; i < kg; ++i) gens.push_back(rng() & full);
            auto F = close_uc(gens, 320);
            if (F.size() < 2) continue;
            auto cur = eval_Q(F, n);
            double obj = cur.Q;

            for (int s = 0; s < steps; ++s) {
                double temp = 0.02 * std::pow(0.01, (double)s / steps);
                auto ngens = gens;
                int op = rng() % 4;
                if (op == 0 && !ngens.empty()) {
                    int idx = rng() % ngens.size();
                    ngens[idx] ^= (1u << (rng() % n));
                } else if (op == 1 && ngens.size() < 12) {
                    ngens.push_back(rng() & full);
                } else if (op == 2 && ngens.size() > 2) {
                    ngens.erase(ngens.begin() + (rng() % ngens.size()));
                } else if (!ngens.empty()) {
                    // Add union of two existing elements or flip 2 bits
                    int idx = rng() % ngens.size();
                    ngens[idx] ^= (1u << (rng() % n)) ^ (1u << (rng() % n));
                }
                auto nF = close_uc(ngens, 320);
                if (nF.size() < 2) continue;
                auto nr = eval_Q(nF, n);
                if (nr.Q > 1e-9) viols++;
                if (nr.Q > maxQ) {
                    maxQ = nr.Q; best = nr; best_m = (int)nF.size(); best_F = nF;
                }
                if (nr.Q > obj || std::uniform_real_distribution<double>(0,1)(rng) < std::exp((nr.Q - obj) / temp)) {
                    gens.swap(ngens); obj = nr.Q;
                }
            }
        }
        std::cout << "  n=" << std::setw(2) << n << "  viols=" << viols
                  << "  max_Q=" << std::showpos << maxQ << std::noshowpos
                  << "  (|F|=" << std::setw(3) << best_m
                  << " pmax=" << std::setprecision(5) << best.pmax
                  << " R=" << best.R << " bnd=" << best.bound << ")" << std::setprecision(8) << "\n";
        if (maxQ > 1e-9) {
            std::cout << "    >>> COUNTEREXAMPLE FOUND! F (first 16): ";
            for (size_t i = 0; i < std::min<size_t>(16, best_F.size()); ++i) std::cout << best_F[i] << " ";
            std::cout << "\n";
        }
    }

    std::cout << "\n=== 3. Random Poset Order-Ideal Lattices J(P) (n = 4..10) ===\n";
    for (int n : {4, 5, 6, 7, 8, 9, 10}) {
        double maxQ = -1e9;
        Res best{};
        int best_m = 0, viols = 0, tested = 0;
        for (int t = 0; t < 2000; ++t) {
            // Random DAG on n vertices (edges i -> j with i < j)
            double edge_p = std::uniform_real_distribution<double>(0.05, 0.7)(rng);
            std::vector<u32> down(n, 0);
            for (int i = 0; i < n; ++i) down[i] = 1u << i;
            for (int i = 0; i < n; ++i) {
                for (int j = i + 1; j < n; ++j) {
                    if (std::uniform_real_distribution<double>(0, 1)(rng) < edge_p) {
                        down[j] |= down[i];
                    }
                }
            }

            std::vector<u32> gens = {0};
            for (int i = 0; i < n; ++i) gens.push_back(down[i]);
            auto F = close_uc(gens, 320);
            if (F.size() < 2) continue;
            tested++;
            auto res = eval_Q(F, n);
            if (res.Q > 1e-9) viols++;
            if (res.Q > maxQ) { maxQ = res.Q; best = res; best_m = (int)F.size(); }
        }
        std::cout << "  poset n=" << std::setw(2) << n << " tested=" << std::setw(4) << tested
                  << " viols=" << viols << " max_Q=" << std::showpos << maxQ << std::noshowpos
                  << " (|F|=" << best_m << " pmax=" << std::setprecision(5) << best.pmax << ")" << std::setprecision(8) << "\n";
    }
    return 0;
}
