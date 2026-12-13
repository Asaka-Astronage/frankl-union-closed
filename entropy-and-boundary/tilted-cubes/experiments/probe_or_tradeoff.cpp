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

struct OrStats {
    double ratio;   // H(X v Y) / log2|F|
    double pmax;    // max_i p_i
    double n56r;    // N56 / log2|F|
    double dkl;     // log2|F| - H(X v Y)
};

OrStats eval_or(const std::vector<u32>& F, int n) {
    int m = (int)F.size();
    if (m <= 1) return {0, 0, 0, 0};
    double logm = std::log2((double)m);

    std::vector<int> cnt(n, 0);
    for (u32 x : F) for (int i = 0; i < n; ++i) if ((x >> i) & 1u) cnt[i]++;
    double pmax = (double)*std::max_element(cnt.begin(), cnt.end()) / m;

    // Exact OR distribution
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

    // Also compute N56/logm
    std::vector<int> order(n);
    std::iota(order.begin(), order.end(), 0);
    std::sort(order.begin(), order.end(), [&](int a, int b) { return cnt[a] > cnt[b]; });
    std::vector<u32> buf = F;
    std::vector<std::pair<int,int>> groups = {{0, m}}, ng;
    double n56 = 0.0;
    for (int bit : order) {
        if (cnt[bit] == 0 || cnt[bit] == m) continue;
        double y_sum = 0.0;
        ng.clear();
        for (auto [l, r] : groups) {
            int sz = r - l;
            if (sz <= 1) { ng.push_back({l, r}); continue; }
            int mid = l;
            for (int k = l; k < r; ++k) if (!((buf[k] >> bit) & 1u)) std::swap(buf[k], buf[mid++]);
            int c0 = mid - l, c1 = r - mid;
            if (c0 > 0 && c1 > 0) {
                y_sum += sz * h2((double)c1 / sz);
                ng.push_back({l, mid}); ng.push_back({mid, r});
            } else {
                ng.push_back({l, r});
            }
        }
        n56 += ((double)cnt[bit] / m) * (y_sum / m);
        groups.swap(ng);
        if ((int)groups.size() == m) break;
    }

    return {H_or / logm, pmax, n56 / logm, logm - H_or};
}

int main() {
    std::cout << std::fixed << std::setprecision(6);
    double h34 = h2(0.75);
    double phi = (1.0 + std::sqrt(5.0)) / 2.0;

    // Test the linear excess: E_slope(F) = (R(F) - h2(3/4)) / (p_max - 0.5)  (for p_max > 0.5)
    // AND E_n56(F) = (R(F) - h2(3/4)) / (n56r - 0.5)

    std::mt19937_64 rng(202612139ULL);

    std::cout << "=== SA Maximizing R(F) - K * (p_max - 0.5) on n = 6, 8, 10, 12 ===\n";
    for (double K : {0.5, 0.755, 1.0, 1.5, 2.0}) {
        double best_val = -1e9;
        OrStats best_st{};
        int best_m = 0, best_n = 0;
        std::vector<u32> best_F;
        for (int n : {6, 8, 10}) {
            u32 full = (1u << n) - 1;
            for (int r = 0; r < 60; ++r) {
                int kg = 3 + (rng() % std::min(n + 2, 8));
                std::vector<u32> gens;
                if (r % 5 != 0) gens.push_back(0);
                for (int i = 0; i < kg; ++i) gens.push_back(rng() & full);
                auto F = close_uc(gens, 300);
                if (F.size() < 3) continue;
                auto st = eval_or(F, n);
                double obj = st.ratio - K * (st.pmax - 0.5);
                for (int s = 0; s < 350; ++s) {
                    auto ngens = gens;
                    int op = rng() % 3;
                    if (op == 0 && ngens.size() > 2) {
                        int idx = rng() % ngens.size();
                        ngens[idx] ^= (1u << (rng() % n));
                    } else if (op == 1 && ngens.size() < 10) {
                        ngens.push_back(rng() & full);
                    } else if (ngens.size() > 3) {
                        ngens.erase(ngens.begin() + (rng() % ngens.size()));
                    }
                    auto nF = close_uc(ngens, 300);
                    if (nF.size() < 3) continue;
                    auto nst = eval_or(nF, n);
                    double nobj = nst.ratio - K * (nst.pmax - 0.5);
                    if (nobj > best_val) {
                        best_val = nobj; best_st = nst; best_m = (int)nF.size(); best_n = n; best_F = nF;
                    }
                    if (nobj > obj || std::uniform_real_distribution<double>(0,1)(rng) < std::exp((nobj - obj)/0.008)) {
                        gens.swap(ngens); obj = nobj;
                    }
                }
            }
        }
        std::cout << "  K=" << std::setw(5) << K
                  << "  max(R - K*(p-0.5))=" << best_val
                  << " (vs h2(3/4)=" << h34 << ", diff=" << (best_val - h34) << ")"
                  << "  at n=" << best_n << " |F|=" << best_m
                  << " pmax=" << best_st.pmax << " R=" << best_st.ratio << " n56r=" << best_st.n56r << "\n";
    }

    std::cout << "\n=== SA Maximizing R(F) - K * (N56/log|F| - 0.5) on n = 6, 8, 10 ===\n";
    for (double K : {0.5, 0.755, 1.0, 1.5, 2.0}) {
        double best_val = -1e9;
        OrStats best_st{};
        int best_m = 0, best_n = 0;
        for (int n : {6, 8, 10}) {
            u32 full = (1u << n) - 1;
            for (int r = 0; r < 60; ++r) {
                int kg = 3 + (rng() % std::min(n + 2, 8));
                std::vector<u32> gens;
                if (r % 5 != 0) gens.push_back(0);
                for (int i = 0; i < kg; ++i) gens.push_back(rng() & full);
                auto F = close_uc(gens, 300);
                if (F.size() < 3) continue;
                auto st = eval_or(F, n);
                double obj = st.ratio - K * (st.n56r - 0.5);
                for (int s = 0; s < 350; ++s) {
                    auto ngens = gens;
                    int op = rng() % 3;
                    if (op == 0 && ngens.size() > 2) {
                        int idx = rng() % ngens.size();
                        ngens[idx] ^= (1u << (rng() % n));
                    } else if (op == 1 && ngens.size() < 10) {
                        ngens.push_back(rng() & full);
                    } else if (ngens.size() > 3) {
                        ngens.erase(ngens.begin() + (rng() % ngens.size()));
                    }
                    auto nF = close_uc(ngens, 300);
                    if (nF.size() < 3) continue;
                    auto nst = eval_or(nF, n);
                    double nobj = nst.ratio - K * (nst.n56r - 0.5);
                    if (nobj > best_val) {
                        best_val = nobj; best_st = nst; best_m = (int)nF.size(); best_n = n;
                    }
                    if (nobj > obj || std::uniform_real_distribution<double>(0,1)(rng) < std::exp((nobj - obj)/0.008)) {
                        gens.swap(ngens); obj = nobj;
                    }
                }
            }
        }
        std::cout << "  K=" << std::setw(5) << K
                  << "  max(R - K*(N56r-0.5))=" << best_val
                  << " (vs h2(3/4)=" << h34 << ", diff=" << (best_val - h34) << ")"
                  << "  at n=" << best_n << " |F|=" << best_m
                  << " pmax=" << best_st.pmax << " R=" << best_st.ratio << " n56r=" << best_st.n56r << "\n";
    }

    // ALSO test: F = ({0}^L x {0,1}^k) U (Chain of length L above 1^k) for LARGE k=10, L=1..200 (analytic exact formula!)
    std::cout << "\n=== Analytic Exact Formula for F_k(L) = Cube(2^k) + Chain(L) above 1^k ===\n";
    for (double alpha : {0.001, 0.01, 0.05, 0.1, 0.2, 0.5, 1.0, 2.0}) {
        // Take k = 20 (so 2^k = 1048576), L = alpha * 2^k
        // Exact asymptotic ratio as k -> inf:
        //   p_max = (0.5 + alpha) / (1 + alpha)
        //   R = (1 / (1 + alpha)^2) * h2(3/4) + (1 - 1 / (1 + alpha)^2) * 1.0
        double p = (0.5 + alpha) / (1.0 + alpha);
        double w_cube = 1.0 / ((1.0 + alpha) * (1.0 + alpha));
        double R = w_cube * h34 + (1.0 - w_cube) * 1.0;
        double slope = (R - h34) / (p - 0.5);
        std::cout << "  alpha=" << std::setw(5) << alpha
                  << "  p_max=" << p << "  R=" << R
                  << "  (R - h2(3/4))/(p - 0.5)=" << slope
                  << "  R - 0.755*(p-0.5)=" << (R - 0.755*(p-0.5)) << "\n";
    }
    return 0;
}
