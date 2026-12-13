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

pair<vector<double>, vector<double>> eval_py(const vector<uint32_t>& G, int m, const vector<int>& order) {
    int N = (int)G.size();
    vector<double> p(m, 0.0), y(m, 0.0);
    if (N <= 1) {
        if (N == 1) {
            for (int b = 0; b < m; ++b) p[b] = ((G[0] >> b) & 1) ? 1.0 : 0.0;
        }
        return {p, y};
    }
    double invN = 1.0 / (double)N;
    for (int b = 0; b < m; ++b) {
        int cnt = 0;
        uint32_t mask = 1u << b;
        for (uint32_t x : G) if (x & mask) ++cnt;
        p[b] = (double)cnt * invN;
    }
    vector<uint32_t> cur = G;
    vector<pair<int, int>> blocks = {{0, N}}, nxt;
    nxt.reserve(N);
    for (int b : order) {
        if ((int)blocks.size() == N) break;
        uint32_t mask = 1u << b;
        double hsum = 0.0;
        nxt.clear();
        for (auto [l, r] : blocks) {
            int sz = r - l;
            if (sz <= 1) { nxt.push_back({l, r}); continue; }
            int mid = l;
            for (int i = l; i < r; ++i) {
                if ((cur[i] & mask) == 0) { swap(cur[i], cur[mid]); ++mid; }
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
        y[b] = hsum * invN;
        blocks.swap(nxt);
    }
    return {p, y};
}

double eval_Q(const vector<uint32_t>& A, const vector<uint32_t>& B, int m, const vector<int>& order) {
    auto [pA, yA] = eval_py(A, m, order);
    auto [pB, yB] = eval_py(B, m, order);
    double Q = 0.0;
    for (int k = 0; k < m; ++k) Q += pA[k] * yB[k] - (1.0 - pB[k]) * yA[k];
    return Q;
}

vector<int> sort_desc(const vector<double>& v) {
    int m = (int)v.size();
    vector<int> idx(m);
    for (int i = 0; i < m; ++i) idx[i] = i;
    stable_sort(idx.begin(), idx.end(), [&](int a, int b) {
        if (fabs(v[a] - v[b]) > 1e-12) return v[a] > v[b];
        return a < b;
    });
    return idx;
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

static inline uint32_t drop_bit(uint32_t x, int b) {
    uint32_t lo = x & ((1u << b) - 1u);
    uint32_t hi = x >> (b + 1);
    return lo | (hi << b);
}

struct QRes {
    double qF, q0, q1, qSum, qMax;
    int b_used, N, N0, N1;
};

QRes eval_F_Q(const vector<uint32_t>& G, int n, bool all_bits) {
    int N = (int)G.size();
    vector<double> pF(n, 0.0);
    for (int b = 0; b < n; ++b) {
        int c = 0;
        for (uint32_t x : G) if ((x >> b) & 1) ++c;
        pF[b] = (double)c / N;
    }
    vector<int> active;
    for (int b = 0; b < n; ++b) if (pF[b] > 1e-12 && pF[b] < 1.0 - 1e-12) active.push_back(b);
    if (active.size() < 2) return {1e9, 1e9, 1e9, 1e9, 1e9, -1, N, 0, 0};

    int m = n - 1;
    QRes best = {1e9, 1e9, 1e9, 1e9, 1e9, -1, N, 0, 0};
    vector<int> bits_to_check;
    if (all_bits) {
        bits_to_check = active;
    } else {
        int bmax = *max_element(active.begin(), active.end(), [&](int a, int b) { return pF[a] < pF[b]; });
        bits_to_check = {bmax};
    }

    for (int b : bits_to_check) {
        vector<uint32_t> F0, F1;
        for (uint32_t x : G) {
            if ((x >> b) & 1) F1.push_back(drop_bit(x, b));
            else F0.push_back(drop_bit(x, b));
        }
        vector<double> p0(m, 0.0), p1(m, 0.0), pFm(m, 0.0), pSum(m, 0.0);
        for (int k = 0; k < m; ++k) {
            int orig = k + (k >= b ? 1 : 0);
            pFm[k] = pF[orig];
            int c0 = 0, c1 = 0;
            for (uint32_t x : F0) if ((x >> k) & 1) ++c0;
            for (uint32_t x : F1) if ((x >> k) & 1) ++c1;
            p0[k] = (double)c0 / F0.size();
            p1[k] = (double)c1 / F1.size();
            pSum[k] = p0[k] + p1[k];
        }
        double qF = eval_Q(F0, F1, m, sort_desc(pFm));
        double q0 = eval_Q(F0, F1, m, sort_desc(p0));
        double q1 = eval_Q(F0, F1, m, sort_desc(p1));
        double qS = eval_Q(F0, F1, m, sort_desc(pSum));
        double qM = max({qF, q0, q1, qS});
        if (qF < best.qF) { best.qF = qF; best.b_used = b; best.N0 = F0.size(); best.N1 = F1.size(); }
        if (q0 < best.q0) best.q0 = q0;
        if (q1 < best.q1) best.q1 = q1;
        if (qS < best.qSum) best.qSum = qS;
        if (qM < best.qMax) best.qMax = qM;
    }
    return best;
}

int main() {
    cout << fixed << setprecision(8);
    cout << "=======================================================================\n";
    cout << "Phase 28G-2: HOSTILE C++20 SA ATTACK ON BILINEAR Q(F0, F1; pi) >= 0\n";
    cout << "=======================================================================\n";
    mt19937_64 rng(28072ULL);

    double min_qF = 1e9, min_q0 = 1e9, min_q1 = 1e9, min_qS = 1e9, min_qM = 1e9;
    double min_qF_any = 1e9, min_q0_any = 1e9, min_q1_any = 1e9, min_qS_any = 1e9, min_qM_any = 1e9;

    // 1. Target ANY bit b AND b = argmax p_i across n = 5..10, g = 5..10
    for (int target = 0; target < 4; ++target) {
        for (auto [n, g, emp] : vector<tuple<int,int,bool>>{
                {5, 5, true}, {5, 6, false},
                {6, 6, true}, {6, 7, false},
                {7, 7, true}, {7, 8, false},
                {8, 8, true}, {8, 9, false},
                {9, 9, true}, {10, 9, false}
            }) {
            for (int r = 0; r < 15; ++r) {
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
                auto res_any = eval_F_Q(G, n, true);
                auto res_max = eval_F_Q(G, n, false);
                auto get_sc = [&](const QRes& q) {
                    if (target == 0) return q.qF;
                    if (target == 1) return q.q0;
                    if (target == 2) return q.q1;
                    return q.qMax;
                };
                double cur_sc = get_sc(res_any);
                for (int step = 0; step < 250; ++step) {
                    double T = 0.02 * pow(0.005, (double)step / 250.0);
                    vector<uint32_t> nxt = gens;
                    nxt[rng() % g] ^= (1u << (rng() % n));
                    auto G2 = union_closure(nxt, emp, 256);
                    if (G2.size() < 4) continue;
                    auto r_any = eval_F_Q(G2, n, true);
                    auto r_max = eval_F_Q(G2, n, false);
                    if (r_any.qF < min_qF_any) {
                        min_qF_any = r_any.qF;
                        if (min_qF_any < -1e-7) cout << "  [VIOL qF_any] " << min_qF_any << " n=" << n << " N=" << G2.size() << " N0=" << r_any.N0 << " N1=" << r_any.N1 << "\n" << flush;
                    }
                    if (r_any.q0 < min_q0_any) min_q0_any = r_any.q0;
                    if (r_any.q1 < min_q1_any) min_q1_any = r_any.q1;
                    if (r_any.qSum < min_qS_any) min_qS_any = r_any.qSum;
                    if (r_any.qMax < min_qM_any) {
                        min_qM_any = r_any.qMax;
                        if (min_qM_any < -1e-7) cout << "  [VIOL qMax_any] " << min_qM_any << " n=" << n << " N=" << G2.size() << "\n" << flush;
                    }
                    if (r_max.qF < min_qF) min_qF = r_max.qF;
                    if (r_max.q0 < min_q0) min_q0 = r_max.q0;
                    if (r_max.q1 < min_q1) min_q1 = r_max.q1;
                    if (r_max.qSum < min_qS) min_qS = r_max.qSum;
                    if (r_max.qMax < min_qM) min_qM = r_max.qMax;

                    double sc2 = get_sc(r_any);
                    if (sc2 <= cur_sc || uniform_real_distribution<double>(0.0, 1.0)(rng) < exp(-(sc2 - cur_sc) / T)) {
                        gens.swap(nxt);
                        cur_sc = sc2;
                    }
                }
            }
        }
    }

    cout << "\n=======================================================================\n";
    cout << "SUMMARY (b = argmax p_i):\n";
    cout << "  min Q(F0, F1; desc(F)):         " << min_qF << "\n";
    cout << "  min Q(F0, F1; desc(F0)):        " << min_q0 << "\n";
    cout << "  min Q(F0, F1; desc(F1)):        " << min_q1 << "\n";
    cout << "  min Q(F0, F1; desc(p0+p1)):     " << min_qS << "\n";
    cout << "  min max_ord Q(F0, F1):          " << min_qM << "\n";
    cout << "SUMMARY (ANY active bit b):\n";
    cout << "  min Q(F0, F1; desc(F)):         " << min_qF_any << "\n";
    cout << "  min Q(F0, F1; desc(F0)):        " << min_q0_any << "\n";
    cout << "  min Q(F0, F1; desc(F1)):        " << min_q1_any << "\n";
    cout << "  min Q(F0, F1; desc(p0+p1)):     " << min_qS_any << "\n";
    cout << "  min max_ord Q(F0, F1):          " << min_qM_any << "\n";
    cout << "=======================================================================\n";
    return 0;
}
