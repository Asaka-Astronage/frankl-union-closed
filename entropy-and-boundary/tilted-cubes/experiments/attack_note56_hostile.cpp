#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_set>
#include <vector>

using namespace std;

// Compute exact Note 56 deficit: S(G)/log2(N) - 0.5
// G is a vector of distinct bitmasks on n <= 30 bits.
struct EvalResult {
    double ratio;       // S(G) / log2(N)
    double delta;       // S(G) - 0.5 * log2(N)
    double pmax;
    double pmin_active;
    int N;
    int active_bits;
};

static inline double xlog2x(int c) {
    return (c <= 0) ? 0.0 : (double)c * log2((double)c);
}

EvalResult eval_note56(const vector<uint32_t>& G, int n) {
    int N = (int)G.size();
    if (N <= 1) return {1.0, 0.0, 1.0, 1.0, N, 0};

    // Count bit frequencies
    vector<pair<int, int>> bits;
    bits.reserve(n);
    for (int b = 0; b < n; ++b) {
        int cnt = 0;
        uint32_t m = 1u << b;
        for (uint32_t x : G) if (x & m) ++cnt;
        if (cnt > 0 && cnt < N) {
            bits.push_back({cnt, b});
        }
    }
    // Sort descending by frequency
    sort(bits.begin(), bits.end(), [](auto& a, auto& b) {
        if (a.first != b.first) return a.first > b.first;
        return a.second < b.second;
    });

    // Compute S(G) = (1/N) sum_i p_i * sum_block (f(|B|) - f(|B0|) - f(|B1|))
    // Maintain partition of G into blocks (contiguous ranges in idx array)
    vector<uint32_t> cur = G;
    vector<pair<int, int>> blocks = {{0, N}};
    vector<pair<int, int>> next_blocks;
    next_blocks.reserve(N);

    double S = 0.0;
    double invN = 1.0 / (double)N;
    double pmax = bits.empty() ? 0.0 : (double)bits[0].first * invN;
    double pmin = bits.empty() ? 0.0 : (double)bits.back().first * invN;

    for (auto [cnt, b] : bits) {
        if ((int)blocks.size() == N) break;
        uint32_t m = 1u << b;
        double h_sum = 0.0;
        next_blocks.clear();
        for (auto [l, r] : blocks) {
            int sz = r - l;
            if (sz <= 1) {
                next_blocks.push_back({l, r});
                continue;
            }
            // Partition cur[l..r) by bit b
            int mid = l;
            for (int i = l; i < r; ++i) {
                if ((cur[i] & m) == 0) {
                    swap(cur[i], cur[mid]);
                    ++mid;
                }
            }
            int c0 = mid - l;
            int c1 = r - mid;
            if (c0 > 0 && c1 > 0) {
                h_sum += xlog2x(sz) - xlog2x(c0) - xlog2x(c1);
                next_blocks.push_back({l, mid});
                next_blocks.push_back({mid, r});
            } else {
                next_blocks.push_back({l, r});
            }
        }
        double yi = h_sum * invN;
        double pi = (double)cnt * invN;
        S += pi * yi;
        blocks.swap(next_blocks);
    }

    double logN = log2((double)N);
    return {S / logN, S - 0.5 * logN, pmax, pmin, N, (int)bits.size()};
}

// Compute union closure of generators (up to maxN; if exceeded return empty)
vector<uint32_t> union_closure(const vector<uint32_t>& gens, bool include_empty, int maxN = 4096) {
    unordered_set<uint32_t> S;
    S.reserve(256);
    vector<uint32_t> vec;
    vec.reserve(256);
    if (include_empty) {
        S.insert(0u);
        vec.push_back(0u);
    }
    for (uint32_t g : gens) {
        int cur_sz = (int)vec.size();
        if (S.insert(g).second) {
            vec.push_back(g);
            if ((int)vec.size() > maxN) return {};
        }
        for (int i = 0; i < cur_sz; ++i) {
            uint32_t u = vec[i] | g;
            if (S.insert(u).second) {
                vec.push_back(u);
                if ((int)vec.size() > maxN) return {};
            }
        }
    }
    return vec;
}

// Check if a set of masks is union-closed
bool is_uc(const vector<uint32_t>& G) {
    unordered_set<uint32_t> S(G.begin(), G.end());
    for (size_t i = 0; i < G.size(); ++i)
        for (size_t j = i + 1; j < G.size(); ++j)
            if (!S.count(G[i] | G[j])) return false;
    return true;
}

int main() {
    cout << fixed << setprecision(8);
    cout << "=====================================================================\n";
    cout << "Phase 28D-1: HOSTILE ATTACK ON NOTE 56 (S(G) >= 0.5 log2 N)\n";
    cout << "=====================================================================\n\n";

    double global_best_ratio = 1e9;
    double global_best_delta = 1e9;
    vector<uint32_t> best_G;
    int best_n = 0;
    string best_label;

    auto record = [&](const vector<uint32_t>& G, int n, const string& label) {
        if (G.size() < 2) return;
        auto res = eval_note56(G, n);
        if (res.ratio < global_best_ratio - 1e-12 ||
            (fabs(res.ratio - global_best_ratio) < 1e-12 && res.delta < global_best_delta)) {
            // Check not trivial power-of-2 cube with ratio == 0.5
            if (fabs(res.ratio - 0.5) < 1e-11 && ((res.N & (res.N - 1)) == 0)) {
                return;
            }
            global_best_ratio = res.ratio;
            global_best_delta = res.delta;
            best_G = G;
            best_n = n;
            best_label = label;
            cout << "[NEW MIN] ratio=" << res.ratio
                 << " delta=" << res.delta
                 << " N=" << res.N
                 << " pmax=" << res.pmax
                 << " pmin=" << res.pmin_active
                 << " (" << label << ")\n" << flush;
        }
    };

    // -----------------------------------------------------------------
    // PART 1: Structured non-distributive & Frankl-tight families
    // -----------------------------------------------------------------
    cout << "--- PART 1: Structured Non-Distributive & Sparse Families ---\n";

    // 1A: Cyclic orbits on C_n for n = 5..14 (all 2-element, 3-element, 4-element seeds)
    for (int n = 5; n <= 14; ++n) {
        uint32_t full = (1u << n) - 1;
        auto rot = [&](uint32_t m, int k) {
            return ((m << k) | (m >> (n - k))) & full;
        };
        // Test pairs and triples of shifts as generators
        vector<uint32_t> seeds;
        // Singletons excluded (give cube); try 2-sets, 3-sets, 4-sets
        for (int a = 1; a < n; ++a) seeds.push_back(1u | (1u << a));
        for (int a = 1; a < n; ++a)
            for (int b = a + 1; b < n; ++b)
                if (seeds.size() < 120) seeds.push_back(1u | (1u << a) | (1u << b));
        for (uint32_t s : seeds) {
            vector<uint32_t> gens;
            for (int k = 0; k < n; ++k) gens.push_back(rot(s, k));
            for (bool emp : {false, true}) {
                auto G = union_closure(gens, emp, 4096);
                if (!G.empty()) {
                    record(G, n, "Cyclic_n" + to_string(n) + "_s" + to_string(s) + (emp ? "_0" : ""));
                }
            }
        }
    }

    // 1B: Fano plane PG(2,2) lines (n=7, 7 lines of size 3) & complements & subsets
    {
        vector<uint32_t> fano = {
            (1u<<0)|(1u<<1)|(1u<<2),
            (1u<<0)|(1u<<3)|(1u<<4),
            (1u<<0)|(1u<<5)|(1u<<6),
            (1u<<1)|(1u<<3)|(1u<<5),
            (1u<<1)|(1u<<4)|(1u<<6),
            (1u<<2)|(1u<<3)|(1u<<6),
            (1u<<2)|(1u<<4)|(1u<<5)
        };
        for (bool emp : {false, true}) {
            auto G = union_closure(fano, emp, 4096);
            record(G, 7, string("Fano_lines") + (emp ? "_0" : ""));
        }
        // Add extra bit b=1 on all pairwise unions (Fano lines at b=0, unions at b=1)
        vector<uint32_t> G_fib;
        G_fib.push_back(0u);
        for (uint32_t x : fano) G_fib.push_back(x);
        auto cl = union_closure(fano, false, 4096);
        unordered_set<uint32_t> fset(fano.begin(), fano.end());
        for (uint32_t x : cl) if (!fset.count(x)) G_fib.push_back(x | (1u << 7));
        // Close it
        G_fib = union_closure(G_fib, true, 4096);
        record(G_fib, 8, "Fano_fiber_b7");
    }

    // 1C: Projective plane PG(2,3) (n=13, 13 lines of size 4!)
    {
        // Difference set {0, 1, 3, 9} mod 13
        vector<uint32_t> pg23;
        uint32_t base = (1u<<0)|(1u<<1)|(1u<<3)|(1u<<9);
        uint32_t full = (1u<<13) - 1;
        for (int k = 0; k < 13; ++k) {
            pg23.push_back(((base << k) | (base >> (13 - k))) & full);
        }
        for (bool emp : {false, true}) {
            auto G = union_closure(pg23, emp, 8192);
            if (!G.empty()) record(G, 13, string("PG23_lines") + (emp ? "_0" : ""));
        }
    }

    // 1D: Note 62 (F1) counterexample style: Union of 2-block / sparse-on-low + heavy-anchor

    for (int m = 6; m <= 12; ++m) {
        // Test: k sparse sets at b=0, plus all >=2-unions at b=1
        // e.g. A_0 = { {0,1}, {2,3}, ..., {2r-2, 2r-1} } or cyclic 3-sets
        uint32_t full = (1u << m) - 1;
        for (int w = 2; w <= min(5, m - 1); ++w) {
            // Cyclic w-sets on [m] at b=0, all unions of >=2 of them at b=1
            vector<uint32_t> cyc;
            uint32_t base = (1u << w) - 1;
            for (int k = 0; k < m; ++k) {
                cyc.push_back(((base << k) | (base >> (m - k))) & full);
            }
            // Build fiber family: 0 and cyc have bit m = 0; all unions of >=2 have bit m = 1

            auto A0 = union_closure(cyc, true, 2048);
            if (A0.empty()) continue;
            // Try adding extra bits b = m, m+1, ... with small/large A_1
            // Specifically: A_1 = all sets in A0 containing some seed s, OR A_1 = A0 itself shifted
            vector<uint32_t> G = A0;
            // Add (x | (1<<m)) for all x in A0 with popcount(x) >= w+1
            for (uint32_t x : A0) {
                if (__builtin_popcount(x) >= w + 1) G.push_back(x | (1u << m));
            }
            record(G, m + 1, "FiberCyc_m" + to_string(m) + "_w" + to_string(w));
        }
    }

    // 1E: "Frankl-tight" / near-1/2 generator families:
    // Start with a small family F0 of size N0 where some elements have p < 1/2,

    // Try: Kneser / independent sets / graph edges (n=6..12)
    for (int n = 6; n <= 11; ++n) {
        // Edges of C_n as generators
        vector<uint32_t> edges;
        for (int i = 0; i < n; ++i) edges.push_back((1u << i) | (1u << ((i + 1) % n)));
        for (bool emp : {false, true}) {
            auto G = union_closure(edges, emp, 4096);
            if (!G.empty()) record(G, n, "Edges_C" + to_string(n) + (emp ? "_0" : ""));
        }
    }

    // Take U = {A subset [m] : |A| >= t} (union-closed!) PLUS a few small sets (whose unions stay in U or in small sets!)
    for (int m = 6; m <= 12; ++m) {
        for (int t = 2; t <= m - 1; ++t) {
            vector<uint32_t> U;
            U.push_back(0u);
            for (uint32_t x = 1; x < (1u << m); ++x) {
                if (__builtin_popcount(x) >= t) U.push_back(x);
            }
            if ((int)U.size() > 4096) continue;
            record(U, m, "Threshold_m" + to_string(m) + "_t" + to_string(t));
            // Also try adding a small chain of subsets of [t-1]
            vector<uint32_t> U2 = U;
            for (int k = 1; k < t; ++k) U2.push_back((1u << k) - 1);
            // Close it
            auto G2 = union_closure(U2, true, 4096);
            if (!G2.empty()) record(G2, m, "ThresholdChain_m" + to_string(m) + "_t" + to_string(t));
        }
    }

    // -----------------------------------------------------------------

    // Optimize directly over g generators in {0,1}^n (n = 7..18, g = 7..14)
    // AND over "downward-pruned" UC families (remove minimal elements of a UC family!)
    // -----------------------------------------------------------------
    cout << "\n--- PART 2: Hostile C++20 Simulated Annealing (Generators, n=7..16, g=7..14) ---\n";
    mt19937_64 rng(2026121301ULL);

    struct SAConfig { int n; int g; int restarts; int steps; bool inc_empty; };
    vector<SAConfig> configs = {
        {7,  7,  40, 1200, true},
        {7,  7,  40, 1200, false},
        {8,  8,  40, 1200, true},
        {8,  8,  40, 1200, false},
        {9,  8,  40, 1200, true},
        {9,  9,  35, 1000, false},
        {10, 9,  35, 1000, true},
        {10, 10, 30, 1000, false},
        {12, 9,  30, 900,  true},
        {12, 11, 25, 800,  false},
        {14, 10, 25, 800,  true},
        {16, 10, 20, 700,  true},
    };

    for (auto cfg : configs) {
        double cfg_best = 1e9;
        int cfg_best_N = 0;
        double cfg_best_pmax = 0;
        for (int r = 0; r < cfg.restarts; ++r) {
            // Initialize generators with varying densities (sparse, medium, dense, block-structured)
            vector<uint32_t> gens(cfg.g, 0);
            double prob = 0.15 + 0.60 * ((r % 5) / 4.0);
            bernoulli_distribution bd(prob);
            for (int j = 0; j < cfg.g; ++j) {
                uint32_t m = 0;
                for (int b = 0; b < cfg.n; ++b) if (bd(rng)) m |= (1u << b);
                if (m == 0) m = 1u << (rng() % cfg.n);
                gens[j] = m;
            }
            auto G = union_closure(gens, cfg.inc_empty, 1024);
            if (G.size() < 4) continue;
            auto cur = eval_note56(G, cfg.n);

            auto score_fn = [](const EvalResult& e) {
                if (fabs(e.ratio - 0.5) < 1e-11 && ((e.N & (e.N - 1)) == 0)) return 0.55;
                return e.ratio;
            };
            double cur_sc = score_fn(cur);
            if (cur_sc < cfg_best) {
                cfg_best = cur_sc; cfg_best_N = cur.N; cfg_best_pmax = cur.pmax;
                record(G, cfg.n, "SA_n" + to_string(cfg.n) + "_g" + to_string(cfg.g) + (cfg.inc_empty ? "_0" : ""));
            }

            double T0 = 0.015, T1 = 0.0001;
            for (int step = 0; step < cfg.steps; ++step) {
                double T = T0 * pow(T1 / T0, (double)step / cfg.steps);
                vector<uint32_t> nxt = gens;
                int move = rng() % 10;
                if (move < 6) {
                    // Flip 1 bit in 1 generator
                    int j = rng() % cfg.g;
                    int b = rng() % cfg.n;
                    nxt[j] ^= (1u << b);
                } else if (move < 8) {
                    // Flip 2 bits
                    for (int t = 0; t < 2; ++t) {
                        int j = rng() % cfg.g;
                        int b = rng() % cfg.n;
                        nxt[j] ^= (1u << b);
                    }
                } else if (move == 8) {
                    // Replace one generator with union/intersection of two others + bit flip
                    int j1 = rng() % cfg.g, j2 = rng() % cfg.g, j3 = rng() % cfg.g;
                    nxt[j3] = (nxt[j1] & nxt[j2]) ^ (1u << (rng() % cfg.n));
                } else {
                    // Drop/duplicate a generator (effectively reduce g)
                    int j1 = rng() % cfg.g, j2 = rng() % cfg.g;
                    nxt[j1] = nxt[j2];
                }
                auto G2 = union_closure(nxt, cfg.inc_empty, 1024);
                if (G2.size() < 4) continue;
                auto res2 = eval_note56(G2, cfg.n);
                double sc2 = score_fn(res2);
                double diff = sc2 - cur_sc;
                if (diff <= 0 || uniform_real_distribution<double>(0.0, 1.0)(rng) < exp(-diff / T)) {
                    gens.swap(nxt);
                    cur = res2;
                    cur_sc = sc2;
                    if (cur_sc < cfg_best) {
                        cfg_best = cur_sc; cfg_best_N = cur.N; cfg_best_pmax = cur.pmax;
                        record(G2, cfg.n, "SA_n" + to_string(cfg.n) + "_g" + to_string(cfg.g) + (cfg.inc_empty ? "_0" : ""));
                    }
                }
            }
        }
        cout << "  Config (n=" << setw(2) << cfg.n << ", g=" << setw(2) << cfg.g
             << ", emp=" << cfg.inc_empty << "): min non-cube ratio = "
             << cfg_best << " (N=" << cfg_best_N << ", pmax=" << cfg_best_pmax << ")\n" << flush;
    }

    // -----------------------------------------------------------------

    // What if we start from {0,1}^n (ratio = 0.500000!) and:

    //   - What about taking a NON-CUBE UC family of size N = 2^k - 1 or 2^k + 1 by:

    //     whose complement is UC! In fact, in {0,1}^n, a subfamily F is UC iff for every x not in F,

    // -----------------------------------------------------------------
    cout << "\n--- PART 3: Greedy/SA UC Subfamilies of {0,1}^n (n=7,8) ---\n";
    for (int n : {7, 8}) {
        int M = 1 << n;
        for (int trial = 0; trial < 30; ++trial) {
            // Start from random subset of join-irreducibles / small generators + some big ones
            // Actually: start from F = {0,1}^n minus a random chain/antichain?

            int k = 8 + (rng() % 20);
            vector<uint32_t> gens;
            double dens = 0.20 + 0.50 * ((trial % 5) / 4.0);
            bernoulli_distribution bd(dens);
            for (int j = 0; j < k; ++j) {
                uint32_t m = 0;
                for (int b = 0; b < n; ++b) if (bd(rng)) m |= (1u << b);
                gens.push_back(m);
            }
            auto G = union_closure(gens, (trial % 2 == 0), M);
            if (G.size() >= 4) {
                record(G, n, "RandUC_n" + to_string(n));

                for (int step = 0; step < 60; ++step) {
                    // Find join-irreducibles of G
                    unordered_set<uint32_t> S(G.begin(), G.end());
                    // Mark all pairwise unions of distinct elements
                    unordered_set<uint32_t> reducible;
                    for (size_t i = 0; i < G.size(); ++i) {
                        for (size_t j = i + 1; j < G.size(); ++j) {
                            uint32_t u = G[i] | G[j];
                            if (u != G[i] && u != G[j]) reducible.insert(u);
                        }
                    }
                    double cur_r = eval_note56(G, n).ratio;
                    int best_drop = -1;
                    double best_r = cur_r;
                    for (int i = 0; i < (int)G.size(); ++i) {
                        if (reducible.count(G[i])) continue;
                        vector<uint32_t> G2;
                        G2.reserve(G.size() - 1);
                        for (int j = 0; j < (int)G.size(); ++j) if (j != i) G2.push_back(G[j]);
                        auto e2 = eval_note56(G2, n);
                        if (fabs(e2.ratio - 0.5) < 1e-11 && ((e2.N & (e2.N - 1)) == 0)) continue;
                        if (e2.ratio < best_r - 1e-12) {
                            best_r = e2.ratio;
                            best_drop = i;
                        }
                    }
                    if (best_drop < 0) break;
                    G.erase(G.begin() + best_drop);
                    record(G, n, "PrunedUC_n" + to_string(n));
                }
            }
        }
    }

    cout << "\n=====================================================================\n";
    cout << "FINAL SUMMARY (NOTE 56 HOSTILE ATTACK):\n";
    cout << "  Global min non-cube ratio S(G)/log2(N) = " << global_best_ratio << "\n";
    cout << "  Global min delta S(G) - 0.5 log2(N)    = " << global_best_delta << "\n";
    cout << "  Witness label: " << best_label << " (n=" << best_n << ", N=" << best_G.size() << ")\n";
    if (global_best_ratio < 0.5 - 1e-9) {
        cout << "  *** COUNTEREXAMPLE TO NOTE 56 FOUND! ***\n";
        cout << "  is_uc(best_G) = " << is_uc(best_G) << "\n";
        cout << "  Masks: ";
        for (size_t i = 0; i < min<size_t>(best_G.size(), 40); ++i) cout << best_G[i] << " ";
        cout << "\n";
    } else {
        cout << "  NO VIOLATION FOUND (all non-cubes strictly > 0.5)!\n";
        cout << "  Tightest witness masks (first 32): ";
        for (size_t i = 0; i < min<size_t>(best_G.size(), 32); ++i) cout << best_G[i] << " ";
        cout << "\n";
    }
    cout << "=====================================================================\n";
    return 0;
}
