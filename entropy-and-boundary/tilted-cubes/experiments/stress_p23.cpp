#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_set>
#include <vector>

using u32 = uint32_t;
using u64 = uint64_t;

inline double h2(double p) {
    if (p <= 0.0 || p >= 1.0) return 0.0;
    return -p * std::log2(p) - (1.0 - p) * std::log2(1.0 - p);
}

// Compute union closure of generators (up to max_size cap)
std::vector<u32> close_uc(const std::vector<u32>& gens, size_t max_size = 4096) {
    std::vector<u32> F;
    F.reserve(256);
    std::unordered_set<u32> seen;
    seen.reserve(512);
    for (u32 g : gens) {
        if (seen.insert(g).second) F.push_back(g);
    }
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

struct Metrics {
    double n56_gap;
    double ps_gap;
    double p_max;
    bool is_cube_like;
};

// Fast evaluation of Note 56 gap and Projection-Size gap
Metrics eval_family(const std::vector<u32>& F, int n) {
    int m = (int)F.size();
    if (m <= 1) return {0.0, 0.0, 0.0, true};
    double logm = std::log2((double)m);

    std::vector<int> cnt(n, 0);
    for (u32 x : F) {
        for (int i = 0; i < n; ++i) {
            if ((x >> i) & 1u) cnt[i]++;
        }
    }

    std::vector<int> order(n);
    std::iota(order.begin(), order.end(), 0);
    std::sort(order.begin(), order.end(), [&](int a, int b) {
        if (cnt[a] != cnt[b]) return cnt[a] > cnt[b];
        return a < b;
    });

    double p_max = (double)cnt[order[0]] / m;

    // Partition refinement in order
    std::vector<u32> buf = F;
    std::vector<std::pair<int, int>> groups;
    groups.reserve(m);
    groups.push_back({0, m});
    std::vector<std::pair<int, int>> next_groups;
    next_groups.reserve(m);

    double n56 = 0.0;
    double ps = 0.0;
    int prev_num_groups = 1;

    for (int idx = 0; idx < n; ++idx) {
        int bit = order[idx];
        int c = cnt[bit];
        if (c == 0 || c == m) continue;
        double p = (double)c / m;

        double y_sum = 0.0;
        next_groups.clear();
        for (auto [l, r] : groups) {
            int sz = r - l;
            if (sz <= 1) {
                next_groups.push_back({l, r});
                continue;
            }
            // Partition buf[l..r) by bit
            int mid = l;
            for (int k = l; k < r; ++k) {
                if (!((buf[k] >> bit) & 1u)) {
                    std::swap(buf[k], buf[mid++]);
                }
            }
            int c0 = mid - l;
            int c1 = r - mid;
            if (c0 > 0 && c1 > 0) {
                y_sum += sz * h2((double)c1 / sz);
                next_groups.push_back({l, mid});
                next_groups.push_back({mid, r});
            } else {
                next_groups.push_back({l, r});
            }
        }
        double y = y_sum / m;
        int cur_num_groups = (int)next_groups.size();
        n56 += p * y;
        if (cur_num_groups > prev_num_groups) {
            ps += p * std::log2((double)cur_num_groups / prev_num_groups);
        }
        groups.swap(next_groups);
        prev_num_groups = cur_num_groups;
        if (cur_num_groups == m) break;
    }

    // Check if m is a power of 2 and gap is ~0 (cube-like)
    bool is_pow2 = (m & (m - 1)) == 0;
    double n56_gap = n56 - 0.5 * logm;
    double ps_gap = ps - 0.5 * logm;
    bool cube_like = is_pow2 && std::fabs(n56_gap) < 1e-11;
    return {n56_gap, ps_gap, p_max, cube_like};
}

// Compute B_pi(H, G) - log2(|H|) for a given coordinate order
double eval_B_gap(const std::vector<u32>& H, const std::vector<u32>& G, int n, const std::vector<int>& order) {
    int mh = (int)H.size(), mg = (int)G.size();
    if (mh <= 1) return 0.0; // if mh==1, log2|H|=0 and B >= 0
    std::vector<double> pH(n, 0.0), pG(n, 0.0);
    for (u32 x : H) for (int i = 0; i < n; ++i) if ((x >> i) & 1u) pH[i] += 1.0 / mh;
    for (u32 x : G) for (int i = 0; i < n; ++i) if ((x >> i) & 1u) pG[i] += 1.0 / mg;

    auto get_y = [&](const std::vector<u32>& F, int m) {
        std::vector<double> y(n, 0.0);
        std::vector<u32> buf = F;
        std::vector<std::pair<int, int>> groups = {{0, m}}, ng;
        for (int bit : order) {
            double y_sum = 0.0;
            ng.clear();
            for (auto [l, r] : groups) {
                int sz = r - l;
                if (sz <= 1) { ng.push_back({l, r}); continue; }
                int mid = l;
                for (int k = l; k < r; ++k)
                    if (!((buf[k] >> bit) & 1u)) std::swap(buf[k], buf[mid++]);
                int c0 = mid - l, c1 = r - mid;
                if (c0 > 0 && c1 > 0) {
                    y_sum += sz * h2((double)c1 / sz);
                    ng.push_back({l, mid});
                    ng.push_back({mid, r});
                } else {
                    ng.push_back({l, r});
                }
            }
            y[bit] = y_sum / m;
            groups.swap(ng);
            if ((int)groups.size() == m) break;
        }
        return y;
    };

    auto yH = get_y(H, mh);
    auto yG = get_y(G, mg);
    double B = 0.0;
    for (int i = 0; i < n; ++i) {
        B += pH[i] * yG[i] + pG[i] * yH[i];
    }
    return B - std::log2((double)mh);
}

int main() {
    std::cout << std::fixed << std::setprecision(8);

    // =========================================================================
    // PART 1: Exhaustive (F1-UC) on d = 3 (ALL 4,717 UC pairs H v G <= G)
    // =========================================================================
    {
        std::vector<std::vector<u32>> uc3;
        std::vector<u32> uc3_masks;
        for (int mask = 1; mask < 256; ++mask) {
            bool ok = true;
            for (int a = 0; a < 8 && ok; ++a) if ((mask >> a) & 1)
                for (int b = a; b < 8 && ok; ++b) if ((mask >> b) & 1)
                    if (!((mask >> (a | b)) & 1)) ok = false;
            if (ok) {
                std::vector<u32> F;
                for (int a = 0; a < 8; ++a) if ((mask >> a) & 1) F.push_back(a);
                uc3.push_back(F);
                uc3_masks.push_back(mask);
            }
        }
        int pairs = 0, negG = 0, negH = 0, negMid = 0;
        double minG = 1e9, minH = 1e9, minMid = 1e9;
        for (size_t hi = 0; hi < uc3.size(); ++hi) {
            for (size_t gi = 0; gi < uc3.size(); ++gi) {
                bool ok = true;
                u32 gm = uc3_masks[gi];
                for (u32 h : uc3[hi]) {
                    for (u32 g : uc3[gi]) {
                        if (!((gm >> (h | g)) & 1u)) { ok = false; break; }
                    }
                    if (!ok) break;
                }
                if (!ok) continue;
                pairs++;
                auto make_ord = [&](const std::vector<u32>& A, const std::vector<u32>& B, double w) {
                    std::vector<double> p(3, 0.0);
                    for (u32 x : A) for (int i = 0; i < 3; ++i) if ((x >> i) & 1u) p[i] += (1.0 - w) / A.size();
                    for (u32 x : B) for (int i = 0; i < 3; ++i) if ((x >> i) & 1u) p[i] += w / B.size();
                    std::vector<int> ord = {0, 1, 2};
                    std::sort(ord.begin(), ord.end(), [&](int a, int b) { return p[a] > p[b]; });
                    return ord;
                };
                double gG = eval_B_gap(uc3[hi], uc3[gi], 3, make_ord(uc3[hi], uc3[gi], 1.0));
                double gH = eval_B_gap(uc3[hi], uc3[gi], 3, make_ord(uc3[hi], uc3[gi], 0.0));
                double gM = eval_B_gap(uc3[hi], uc3[gi], 3, make_ord(uc3[hi], uc3[gi], 0.5));
                if (gG < minG) minG = gG;
                if (gH < minH) minH = gH;
                if (gM < minMid) minMid = gM;
                if (gG < -1e-9) negG++;
                if (gH < -1e-9) negH++;
                if (gM < -1e-9) negMid++;
            }
        }
        std::cout << "=== PART 1: Exhaustive (F1-UC) on d=3 (" << pairs << " UC pairs H v G <= G) ===\n";
        std::cout << "  pi = desc(p(G)):   neg=" << negG << "  min=" << minG << "\n";
        std::cout << "  pi = desc(p(H)):   neg=" << negH << "  min=" << minH << "\n";
        std::cout << "  pi = desc(mid):    neg=" << negMid << "  min=" << minMid << "\n\n";
    }

    // =========================================================================
    // PART 2: Random (F1-UC) attack on d = 4..10 (including high-asymmetry pairs!)
    // =========================================================================
    {
        std::cout << "=== PART 2: Adversarial (F1-UC) search on d=4..10 ===\n";
        std::mt19937_64 rng(202612131ULL);
        for (int d : {4, 5, 6, 8, 10}) {
            int tested = 0, negG = 0, negH = 0, negMid = 0;
            double minG = 1e9, minH = 1e9, minMid = 1e9;
            int trials = (d <= 6) ? 12000 : 4000;
            for (int t = 0; t < trials; ++t) {
                int kg = 2 + (rng() % std::min(d + 2, 7));
                std::vector<u32> gens;
                if (rng() % 3 != 0) gens.push_back(0);
                for (int i = 0; i < kg; ++i) gens.push_back(rng() & ((1u << d) - 1));
                auto G = close_uc(gens, 512);
                if (G.size() < 2) continue;
                std::vector<u32> H;
                if (t % 2 == 0) {
                    // H <= G (guaranteed H v G <= G)
                    int kh = 1 + (rng() % std::min((int)G.size(), 5));
                    std::vector<u32> hgens;
                    for (int i = 0; i < kh; ++i) hgens.push_back(G[rng() % G.size()]);
                    H = close_uc(hgens, 512);
                } else {

                    H = G;
                    u32 seed = 1 + (rng() % ((1u << d) - 1));
                    std::vector<u32> ggens = {seed};
                    for (u32 h : H) ggens.push_back(h | seed);
                    G = close_uc(ggens, 512);
                }
                if (H.size() < 2 || G.size() < 2) continue;
                tested++;
                auto make_ord = [&](double w) {
                    std::vector<double> p(d, 0.0);
                    for (u32 x : H) for (int i = 0; i < d; ++i) if ((x >> i) & 1u) p[i] += (1.0 - w) / H.size();
                    for (u32 x : G) for (int i = 0; i < d; ++i) if ((x >> i) & 1u) p[i] += w / G.size();
                    std::vector<int> ord(d);
                    std::iota(ord.begin(), ord.end(), 0);
                    std::sort(ord.begin(), ord.end(), [&](int a, int b) { return p[a] > p[b]; });
                    return ord;
                };
                double gG = eval_B_gap(H, G, d, make_ord(1.0));
                double gH = eval_B_gap(H, G, d, make_ord(0.0));
                double gM = eval_B_gap(H, G, d, make_ord(0.5));
                if (gG < minG) minG = gG;
                if (gH < minH) minH = gH;
                if (gM < minMid) minMid = gM;
                if (gG < -1e-9) negG++;
                if (gH < -1e-9) negH++;
                if (gM < -1e-9) negMid++;
            }
            std::cout << "  d=" << std::setw(2) << d << " tested=" << std::setw(5) << tested
                      << "  neg(G/H/mid)=" << negG << "/" << negH << "/" << negMid
                      << "  min(G/H/mid)=" << minG << " / " << minH << " / " << minMid << "\n";
        }
        std::cout << "\n";
    }

    // =========================================================================
    // PART 3: High-speed SA minimizing ABSOLUTE GAP of Note 56 and PS on n=6..15
    //         (explicitly excluding cubes, AND separately penalizing high p_max!)
    // =========================================================================
    {
        std::cout << "=== PART 3: SA Minimizing ABSOLUTE GAP (non-cube) of N56 and PS on n=6..15 ===\n";
        std::mt19937_64 rng(987654321ULL);
        for (int n : {6, 7, 8, 9, 10, 12, 15}) {
            double best_n56 = 1e9, best_ps = 1e9;
            double best_n56_lowp = 1e9, best_ps_lowp = 1e9;
            int best_n56_m = 0, best_ps_m = 0, best_lowp_m = 0;
            double best_n56_p = 0, best_ps_p = 0, best_lowp_p = 0;
            int neg_n56 = 0, neg_ps = 0;

            int restarts = (n <= 10) ? 120 : 60;
            int steps = (n <= 10) ? 800 : 400;
            u32 full_mask = (1u << n) - 1;

            for (int r = 0; r < restarts; ++r) {
                int target_mode = r % 4; // 0: N56, 1: PS, 2: N56+low_p, 3: PS+low_p
                int kg = 3 + (rng() % std::min(n + 2, 9));
                std::vector<u32> gens;
                if (r % 5 != 0) gens.push_back(0);
                for (int i = 0; i < kg; ++i) {
                    // Bias towards sparse or medium-weight generators for low p_max
                    if (target_mode >= 2) {
                        u32 x = 0;
                        int w = 2 + (rng() % std::max(2, n / 2));
                        for (int b = 0; b < w; ++b) x |= (1u << (rng() % n));
                        gens.push_back(x);
                    } else {
                        gens.push_back(rng() & full_mask);
                    }
                }
                auto F = close_uc(gens, 2048);
                if (F.size() < 3) continue;
                auto cur_m = eval_family(F, n);
                auto obj = [&](const Metrics& m) {
                    double base = (target_mode % 2 == 0) ? m.n56_gap : m.ps_gap;
                    if (m.is_cube_like) base += 0.5; // push away from cubes!
                    if (target_mode >= 2 && m.p_max > 0.65) base += 0.5 * (m.p_max - 0.65);
                    return base;
                };
                double cur_obj = obj(cur_m);

                for (int s = 0; s < steps; ++s) {
                    double temp = 0.05 * std::pow(0.01, (double)s / steps);
                    std::vector<u32> ngens = gens;
                    int op = rng() % 4;
                    if (op == 0 && ngens.size() > 2) {
                        // Flip one bit of a non-zero generator
                        int idx = rng() % ngens.size();
                        if (ngens[idx] == 0 && ngens.size() > 1) idx = (idx + 1) % ngens.size();
                        ngens[idx] ^= (1u << (rng() % n));
                    } else if (op == 1 && ngens.size() < 12) {
                        u32 x = 0;
                        int w = 1 + (rng() % std::max(2, n / 2));
                        for (int b = 0; b < w; ++b) x |= (1u << (rng() % n));
                        ngens.push_back(x);
                    } else if (op == 2 && ngens.size() > 3) {
                        int idx = rng() % ngens.size();
                        ngens.erase(ngens.begin() + idx);
                    } else {
                        int idx = rng() % ngens.size();
                        ngens[idx] = rng() & full_mask;
                    }
                    auto nF = close_uc(ngens, 2048);
                    if (nF.size() < 3) continue;
                    auto nm = eval_family(nF, n);
                    if (nm.n56_gap < -1e-9) neg_n56++;
                    if (nm.ps_gap < -1e-9) neg_ps++;
                    if (!nm.is_cube_like) {
                        if (nm.n56_gap < best_n56) {
                            best_n56 = nm.n56_gap; best_n56_m = (int)nF.size(); best_n56_p = nm.p_max;
                        }
                        if (nm.ps_gap < best_ps) {
                            best_ps = nm.ps_gap; best_ps_m = (int)nF.size(); best_ps_p = nm.p_max;
                        }
                        if (nm.p_max <= 0.65) {
                            if (nm.n56_gap < best_n56_lowp) {
                                best_n56_lowp = nm.n56_gap; best_lowp_m = (int)nF.size(); best_lowp_p = nm.p_max;
                            }
                            if (nm.ps_gap < best_ps_lowp) {
                                best_ps_lowp = nm.ps_gap;
                            }
                        }
                    }
                    double nobj = obj(nm);
                    double diff = nobj - cur_obj;
                    if (diff < 0 || std::uniform_real_distribution<double>(0, 1)(rng) < std::exp(-diff / temp)) {
                        gens.swap(ngens);
                        cur_obj = nobj;
                    }
                }
            }
            std::cout << "  n=" << std::setw(2) << n
                      << "  neg(N56/PS)=" << neg_n56 << "/" << neg_ps
                      << "  min_N56=" << best_n56 << " (|F|=" << best_n56_m << ", p=" << std::setprecision(4) << best_n56_p << ")"
                      << "  min_PS=" << std::setprecision(8) << best_ps << " (|F|=" << best_ps_m << ", p=" << std::setprecision(4) << best_ps_p << ")"
                      << "  lowP_N56=" << std::setprecision(6) << best_n56_lowp << " (|F|=" << best_lowp_m << ", p=" << std::setprecision(4) << best_lowp_p << ")\n"
                      << std::setprecision(8);
        }
    }
    return 0;
}
