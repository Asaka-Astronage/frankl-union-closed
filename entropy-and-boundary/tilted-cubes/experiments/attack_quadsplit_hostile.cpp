#include <numeric>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iomanip>
#include <iostream>
#include <random>
#include <unordered_set>
#include <vector>

using namespace std;

static inline double xlog2x(int c) {
    return (c <= 0) ? 0.0 : (double)c * log2((double)c);
}

static inline double h2(double p) {
    if (p <= 1e-15 || p >= 1.0 - 1e-15) return 0.0;
    return -p * log2(p) - (1.0 - p) * log2(1.0 - p);
}

struct EInfo {
    double E;
    vector<double> p;
    vector<int> order;
};

EInfo eval_E(const vector<uint32_t>& G, int n, const vector<int>* fixed_ord = nullptr) {
    int N = (int)G.size();
    EInfo out;
    out.E = 0.0;
    out.p.assign(n, 0.0);
    if (N <= 1) return out;

    double invN = 1.0 / (double)N;
    vector<pair<int, int>> bits;
    for (int b = 0; b < n; ++b) {
        int cnt = 0;
        uint32_t m = 1u << b;
        for (uint32_t x : G) if (x & m) ++cnt;
        out.p[b] = (double)cnt * invN;
        if (cnt > 0 && cnt < N) bits.push_back({cnt, b});
    }

    if (fixed_ord == nullptr) {
        sort(bits.begin(), bits.end(), [](auto& a, auto& b) {
            if (a.first != b.first) return a.first > b.first;
            return a.second < b.second;
        });
        for (auto [cnt, b] : bits) out.order.push_back(b);
    } else {
        out.order = *fixed_ord;
    }

    vector<uint32_t> cur = G;
    vector<pair<int, int>> blocks = {{0, N}}, nxt;
    nxt.reserve(N);

    double E = 0.0;
    for (int b : out.order) {
        if ((int)blocks.size() == N) break;
        uint32_t m = 1u << b;
        double hsum = 0.0;
        nxt.clear();
        for (auto [l, r] : blocks) {
            int sz = r - l;
            if (sz <= 1) { nxt.push_back({l, r}); continue; }
            int mid = l;
            for (int i = l; i < r; ++i) {
                if ((cur[i] & m) == 0) { swap(cur[i], cur[mid]); ++mid; }
            }
            int c0 = mid - l, c1 = r - mid;
            if (c0 > 0 && c1 > 0) {
                hsum += xlog2x(sz) - xlog2x(c0) - xlog2x(c1);
                nxt.push_back({l, mid});
                nxt.push_back({mid, r});
            } else {
                nxt.push_back({l, r});
            }
        }
        E += (2.0 * out.p[b] - 1.0) * (hsum * invN);
        blocks.swap(nxt);
    }
    out.E = E;
    return out;
}

vector<uint32_t> union_closure(const vector<uint32_t>& gens, bool inc_empty, int maxN = 512) {
    unordered_set<uint32_t> S;
    S.reserve(128);
    vector<uint32_t> vec;
    vec.reserve(128);
    if (inc_empty) { S.insert(0u); vec.push_back(0u); }
    for (uint32_t g : gens) {
        int sz = (int)vec.size();
        if (S.insert(g).second) {
            vec.push_back(g);
            if ((int)vec.size() > maxN) return {};
        }
        for (int i = 0; i < sz; ++i) {
            uint32_t u = vec[i] | g;
            if (S.insert(u).second) {
                vec.push_back(u);
                if ((int)vec.size() > maxN) return {};
            }
        }
    }
    return vec;
}

struct QuadMetrics {
    double min_any;
    double argmax;
    double argmin;
    double max_best;
    double argmax_fixed_ord;
};

QuadMetrics eval_quad(const vector<uint32_t>& G, int n) {
    int N = (int)G.size();
    auto info = eval_E(G, n);
    if (info.order.empty()) return {1e9, 1e9, 1e9, 1e9, 1e9};
    int b_max = info.order.front();
    int b_min = info.order.back();
    double invN2 = 1.0 / ((double)N * (double)N);

    double min_any = 1e9, q_max = 1e9, q_min = 1e9, max_best = -1e9, q_max_fix = 1e9;
    for (int b : info.order) {
        vector<uint32_t> F0, F1;
        uint32_t m = 1u << b;
        for (uint32_t x : G) {
            if (x & m) F1.push_back(x);
            else F0.push_back(x);
        }
        auto e0 = eval_E(F0, n);
        auto e1 = eval_E(F1, n);
        double N0 = (double)F0.size(), N1 = (double)F1.size();
        double g = (N * N * info.E - N1 * N1 * e1.E - N0 * N0 * e0.E) * invN2;
        if (g < min_any) min_any = g;
        if (g > max_best) max_best = g;
        if (b == b_max) {
            q_max = g;
            // Fixed order pi = info.order without b
            vector<int> pi;
            for (int x : info.order) if (x != b) pi.push_back(x);
            auto e0f = eval_E(F0, n, &pi);
            auto e1f = eval_E(F1, n, &pi);
            q_max_fix = (N * N * info.E - N1 * N1 * e1f.E - N0 * N0 * e0f.E) * invN2;
        }
        if (b == b_min) q_min = g;
    }
    return {min_any, q_max, q_min, max_best, q_max_fix};
}

int main() {
    cout << fixed << setprecision(8);
    cout << "=======================================================================\n";
    cout << "Phase 28F-5: HOSTILE C++20 SA ATTACK ON QUADRATIC SPLIT\n";
    cout << "             N^2 E(F) >= N1^2 E(F1) + N0^2 E(F0)\n";
    cout << "=======================================================================\n";

    double g_any = 1e9, g_max = 1e9, g_min = 1e9, g_best = 1e9, g_max_fix = 1e9;
    string l_any, l_max, l_min, l_best;

    auto check = [&](const vector<uint32_t>& G, int n, const string& lbl) {
        if (G.size() < 4) return QuadMetrics{1e9, 1e9, 1e9, 1e9, 1e9};
        auto m = eval_quad(G, n);
        if (m.min_any < g_any - 1e-11) {
            g_any = m.min_any; l_any = lbl + " N=" + to_string(G.size());
            if (g_any < -1e-9) cout << "  [VIOL ANY!] " << g_any << " (" << l_any << ")\n" << flush;
        }
        if (m.argmax < g_max - 1e-11) {
            g_max = m.argmax; l_max = lbl + " N=" + to_string(G.size());
            if (g_max < -1e-9) cout << "  [VIOL ARGMAX!] " << g_max << " (" << l_max << ")\n" << flush;
        }
        if (m.argmin < g_min - 1e-11) {
            g_min = m.argmin; l_min = lbl + " N=" + to_string(G.size());
            if (g_min < -1e-9) cout << "  [VIOL ARGMIN!] " << g_min << " (" << l_min << ")\n" << flush;
        }
        if (m.max_best < g_best - 1e-11) {
            g_best = m.max_best; l_best = lbl + " N=" + to_string(G.size());
            if (g_best < -1e-9) cout << "  [VIOL BEST!] " << g_best << " (" << l_best << ")\n" << flush;
        }
        if (m.argmax_fixed_ord < g_max_fix - 1e-11) {
            g_max_fix = m.argmax_fixed_ord;
        }
        return m;
    };

    // 1. Structured families: Fano, Cyclic C5..C10, Thresholds
    {
        vector<uint32_t> fano = {0b0000111, 0b0011001, 0b1100001, 0b0101010, 0b1010010, 0b1001100, 0b0110100};
        check(union_closure(fano, true, 512), 7, "Fano_0");
        check(union_closure(fano, false, 512), 7, "Fano_no0");
    }
    for (int n = 5; n <= 10; ++n) {
        uint32_t full = (1u << n) - 1;
        auto rot = [&](uint32_t m, int k) { return ((m << k) | (m >> (n - k))) & full; };
        for (int a = 1; a < n; ++a) {
            vector<uint32_t> gens;
            for (int k = 0; k < n; ++k) gens.push_back(rot(1u | (1u << a), k));
            for (bool emp : {false, true}) {
                auto G = union_closure(gens, emp, 512);
                if (!G.empty()) check(G, n, "Cyc_n" + to_string(n) + "_a" + to_string(a));
            }
        }
    }

    mt19937_64 rng(28065ULL);
    for (int target = 0; target < 3; ++target) {
        string tname = (target == 0 ? "ANY" : (target == 1 ? "ARGMAX" : "ARGMIN"));
        for (auto [n, g, emp] : vector<tuple<int,int,bool>>{
                {5, 5, true}, {5, 6, false},
                {6, 6, true}, {6, 7, false},
                {7, 7, true}, {7, 8, false},
                {8, 8, true}, {8, 9, false},
                {10, 9, true}, {10, 10, false}
            }) {
            for (int r = 0; r < 18; ++r) {
                vector<uint32_t> gens(g, 0);
                double pr = 0.15 + 0.65 * ((r % 5) / 4.0);
                bernoulli_distribution bd(pr);
                for (int j = 0; j < g; ++j) {
                    uint32_t m = 0;
                    for (int b = 0; b < n; ++b) if (bd(rng)) m |= (1u << b);
                    if (!m) m = 1u << (rng() % n);
                    gens[j] = m;
                }
                auto G = union_closure(gens, emp, 256);
                if (G.size() < 4) continue;
                auto cur = check(G, n, "SA_" + tname + "_n" + to_string(n));
                auto get_sc = [&](const QuadMetrics& q) {
                    return target == 0 ? q.min_any : (target == 1 ? q.argmax : q.argmin);
                };
                double cur_sc = get_sc(cur);
                for (int step = 0; step < 300; ++step) {
                    double T = 0.02 * pow(0.005, (double)step / 300.0);
                    vector<uint32_t> nxt = gens;
                    int j = rng() % g;
                    int b = rng() % n;
                    nxt[j] ^= (1u << b);
                    auto G2 = union_closure(nxt, emp, 256);
                    if (G2.size() < 4) continue;
                    auto m2 = check(G2, n, "SA_" + tname + "_n" + to_string(n));
                    double sc2 = get_sc(m2);
                    if (sc2 <= cur_sc || uniform_real_distribution<double>(0.0, 1.0)(rng) < exp(-(sc2 - cur_sc) / T)) {
                        gens.swap(nxt);
                        cur_sc = sc2;
                    }
                }
            }
        }
    }

    cout << "\n=======================================================================\n";
    cout << "FINAL SUMMARY (QUADRATIC SPLIT HOSTILE ATTACK):\n";
    cout << "  min Q-ALL (ANY bit):         " << g_any << "  (" << l_any << ")\n";
    cout << "  min Q-ARGMAX (b=argmax p_i): " << g_max << "  (" << l_max << ")\n";
    cout << "  min Q-ARGMIN (b=argmin p_i): " << g_min << "  (" << l_min << ")\n";
    cout << "  min Q-BEST (max_b):          " << g_best << "  (" << l_best << ")\n";
    cout << "  min Q-ARGMAX (FIXED pi):     " << g_max_fix << "\n";
    cout << "=======================================================================\n";
    return 0;
}
