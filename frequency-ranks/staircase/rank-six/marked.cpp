// Inspect original singleton trace families on marked low axes, reversing compression.
// Called with the complete outside support masks and candidate degrees.
#include <algorithm>
#include <cstdlib>
#include <cstdint>
#include <unordered_map>
#include <iostream>
#include <vector>
using namespace std;
namespace marked {
int cardinality(unsigned x) { return __builtin_popcount(x); }
int first_bit(unsigned x) { return __builtin_ctz(x); }
using Mask = unsigned;
struct Origin {
    Mask rows, proj;
};
vector<Origin> origins[5][16];
int b = 11, s, r, m, full, column_masks[14], marked_order[4];
long long nodes[5]{}, live[5]{}, profile_count = 0, eliminated = 0;
bool has_completion = false;
int last_level = 4;
long long return_leaves = 0;
Mask union_images(Mask a, Mask b) {
    Mask res = 0;
    for (Mask x = a; x; x &= x - 1)
        for (Mask y = b; y; y &= y - 1)
            res |= 1u << (first_bit(x) | first_bit(y));
    return res;
}
void precompute() {
    for (int a = 1; a <= last_level; a++) {
        int N = 1 << a;
        for (Mask f = 1; f < (1u << N); f++) {
            if (union_images(f, f) != f)
                continue;
            Mask z = f;
            // Bit 0 is the last compressed/first restored marked coordinate.
            for (int j = a - 1; j >= 0; j--)
                for (int v = 0; v < N; v++)
                    if (!(v >> j & 1) && (z >> v & 1) && !(z >> (v | 1 << j) & 1)) {
                        z ^= (1u << v) | (1u << (v | 1 << j));
                    }
            int p = 0;
            for (int j = 0; j < a; j++)
                if (z >> (N - 1 - (1 << j)) & 1)
                    p |= 1 << j;
            Mask proj = (f | (f >> (N / 2))) & ((1u << (N / 2)) - 1);
            origins[a][p].push_back({f, proj});
        }
    }
}
struct Axes {
    int remaining[14], count, available_axes[14], support[14];
    int rank_one_rows = 0, rank_one_full = 0, rank_one_degrees[14]{};
};
Axes axes(int a) {
    Axes e{};
    bool used[14]{};
    for (int j = 0; j < a; j++)
        used[marked_order[j]] = true;
    for (int j = 0; j < m; j++)
        if (!used[j]) {
            int mask = column_masks[j];
            e.remaining[e.count++] = mask;
            e.rank_one_rows += (1 << cardinality(mask)) - 1;
            e.rank_one_full += mask == full;
            for (int i = 0; i < s; i++)
                if (mask >> i & 1) {
                    e.rank_one_degrees[i] += (1 << cardinality(mask)) / 2;
                    e.available_axes[i]++;
                }
        }
    for (int i = 0; i < s; i++) {
        int mask = 0;
        for (int j = 0; j < a; j++)
            if (column_masks[marked_order[j]] >> i & 1)
                mask |= 1 << j;
        e.support[i] = mask;
    }
    return e;
}
struct Top {
    int rows=0, full_at_top=0;
    int hit_fixed[14]{}, varieties[14]{}, marked_fixed[4]{}, common_bits[14]{};
};

Top forced_top(int a,const Mask *singleton_families) {
    const int N = 1 << a;
    // Only (s, a, V_1,...,V_s) determine these forced unions. A process
    // handles a single s. Keep each depth separate and compare complete keys.
    static unordered_map<uint64_t,Top> cache[5];
    bool cacheable = N*s<=64;
    uint64_t key=0;
    if(cacheable) {
        for(int i=0;i<s;++i) key=(key<<N)|singleton_families[i];
        auto found=cache[a].find(key);
        if(found!=cache[a].end()) return found->second;
    }
    Mask generated[512];
    generated[0] = 1;
    Top top{};
    for (int i = 0; i < s; i++) {
        top.varieties[i] = cardinality(singleton_families[i]);
        top.common_bits[i] = N - 1;
        for (Mask f = singleton_families[i]; f; f &= f - 1) {
            top.common_bits[i] &= first_bit(f);
        }
    }
    for (int t = 1; t <= full; t++) {
        int i = first_bit(t);
        generated[t] = union_images(singleton_families[i], generated[t & (t - 1)]);
        if (t == full)
            generated[t] |= 1u << (N - 1); // actual top row
        int g = cardinality(generated[t]);
        top.rows += g;
        if (t == full)
            top.full_at_top = g;
        for (int u = t; u; u &= u - 1)
            top.hit_fixed[first_bit(u)] += g;
        for (Mask f = generated[t]; f; f &= f - 1)
            for (int u = first_bit(f); u; u &= u - 1)
                top.marked_fixed[first_bit(u)]++;
    }
    if(cacheable) {
        if(cache[a].size()>=32768) cache[a].clear();
        cache[a].emplace(key,top);
    }
    return top;
}
vector<int> filter(const vector<int> &ds, int a, const Axes &e, const Mask *singleton_families) {
    nodes[a]++;
    const int N = 1 << a;
    Top top=forced_top(a,singleton_families);
    int rows=e.rank_one_rows+top.rows, full_at_top=top.full_at_top;
    auto &hit_fixed=top.hit_fixed;
    auto &varieties=top.varieties;
    auto &marked_fixed=top.marked_fixed;
    auto &common_bits=top.common_bits;
    // S-full rows must separate and cover the marked low points; N_x projected
    // to the marked axes remain pairwise distinct and distinct from the full set.
    // In particular at least a+1 distinct marked masks occur at the highest unmarked layer.
    int topMore = max(0, a + 1 - full_at_top);
    int extra = max(topMore, r + 1 - full_at_top - e.rank_one_full);
    rows += extra;
    for (int i = 0; i < s; i++)
        hit_fixed[i] += e.rank_one_degrees[i] + extra;
    for (int u = 0; u < a; u++) {
        int forced1 = 0;
        for (int i = 0; i < s; i++)
            if (common_bits[i] >> u & 1)
                forced1 |= 1 << i;
        for (int j = 0; j < e.count; j++) {
            int k = e.remaining[j];
            marked_fixed[u] += (1 << cardinality(k)) - (1 << cardinality(k & ~forced1));
        }
    }
    vector<int> ok;
    for (int d : ds) {
        int M = (33 + b) * d / b + 1;
        int budget = 0, total_quota = 0, imbalance = 0, quota[14]{}, always_marked_quota[4]{},
            marked_excess = 0;
        bool bad = false;
        for (int i = 0; i < s; i++) {
            int slack = d - hit_fixed[i], I = 1 << m;
            int total_upper =
                min(varieties[i] * (1 << e.available_axes[i]), d * I / (I + max(0, M - 32 - d)));
            int u = min(slack, total_upper - varieties[i] - e.available_axes[i]);
            if (u < 0) {
                bad = true;
                break;
            }
            budget += slack;
            total_quota += u;
            imbalance = min(imbalance, u - slack);
            quota[i] = u;
            for (int x = 0; x < a; x++)
                if (common_bits[i] >> x & 1)
                    always_marked_quota[x] += u;
        }
        if (bad)
            continue;
        for (int x = 0; x < a; x++) {
            if (marked_fixed[x] > d) {
                bad = true;
                break;
            }
            marked_excess = max(marked_excess, always_marked_quota[x] - (d - marked_fixed[x]));
        }
        if (bad ||
            32 + rows + min((budget + total_quota - marked_excess) / 2, budget + imbalance) < M)
            continue;
        // Additional singletons required by incidence counting.
        int need = M - 32 - rows, required = max(0, 2 * need - budget);
        int lower_singles[14], upper_singles[14], mask_cap[14][16]{};
        for (int i = 0; i < s; i++) {
            int umin =
                max({0, required - total_quota + quota[i], need - budget + d - hit_fixed[i]});
            lower_singles[i] = varieties[i] + e.available_axes[i] + umin;
            upper_singles[i] = varieties[i] + e.available_axes[i] + quota[i];
            if (lower_singles[i] > upper_singles[i])
                bad = true;
            for (Mask f = singleton_families[i]; f; f &= f - 1) {
                int v = first_bit(f);
                // Each nonempty non-i row joins this singleton at common unmarked
                // cells (Harris). At most 2^{|v|} source masks have the same marked union.
                int cap = 1 << e.available_axes[i];
                if (M > 32 + d)
                    cap = min(cap, (d - lower_singles[i]) * (1 << e.count) * (1 << cardinality(v)) /
                                       (M - 32 - d));
                if (cap < 1)
                    bad = true;
                mask_cap[i][v] = cap;
            }
        }
        if (bad)
            continue;
        for (int y = 1; y < N; y++) {
            int remaining = cardinality(y) * d, cost_bins[5]{}, rank_one_singles = 0,
                reserved_singles = 0;
            for (int p = 0; p < a; p++)
                if (y >> p & 1)
                    remaining -= marked_fixed[p];
            for (int i = 0; i < s; i++) {
                // marked_fixed already includes actual top singleton rows. Return charges of
                // hit_fixed unmarked-singleton cells; their rows are counted afresh below.
                remaining += e.available_axes[i] * cardinality(common_bits[i] & y);
                int bins[5]{}, left = upper_singles[i] - varieties[i],
                               req = lower_singles[i] - varieties[i];
                for (Mask f = singleton_families[i]; f; f &= f - 1) {
                    int v = first_bit(f);
                    bins[cardinality(v & y)] += mask_cap[i][v] - 1;
                }
                for (int c = 0; c <= a; c++) {
                    int n = min(bins[c], left), must = min(n, req);
                    remaining -= must * c;
                    req -= must;
                    left -= n;
                    reserved_singles += must;
                    cost_bins[c] += n - must;
                }
                if (req) {
                    bad = true;
                    break;
                }
                rank_one_singles += e.available_axes[i];
            }
            if (bad || remaining < 0) {
                bad = true;
                break;
            }
            int allowed = reserved_singles + cost_bins[0];
            for (int c = 1; c <= a; c++) {
                int n = min(cost_bins[c], remaining / c);
                allowed += n;
                remaining -= c * n;
            }
            if (allowed < rank_one_singles + required) {
                bad = true;
                break;
            }
        }
        if (bad)
            continue;
        ok.push_back(d);
    }

    if (!ok.empty())
        ++live[a];
    return ok;
}
void explore(int a, int taken, const Mask *prior, const vector<int> &ds) {
    if (a == last_level) {
        if (!return_leaves) {
            cout << "first";
            for (int j=0;j<m;++j) cout << " " << column_masks[j];
            cout << " /";
            for (int j=0;j<a;++j) cout << " " << marked_order[j];
            cout << " /";
            for (int i=0;i<s;++i) cout << " " << prior[i];
            cout << " | " << ds.front() << " " << ds.back() << " " << ds.size() << "\n";
        }
        return_leaves += ds.size();
        has_completion = true;
        return;
    }
    for (int j = 0; j < m; j++) {
        if (taken >> j & 1)
            continue;
        bool skip = false;
        for (int k = 0; k < j; k++)
            if (!(taken >> k & 1) && column_masks[k] == column_masks[j])
                skip = true;
        if (skip)
            continue;
        // The last-compressed auxiliary can be chosen to vary in the greatest
        // number of original singleton blocks. Earlier compressed masks are subsets
        // of their true variation masks. At least r candidate axes must fit.
        if (a == 0) {
            int fit = 0;
            for (int k = 0; k < m; k++)
                fit += cardinality(column_masks[k]) <= cardinality(column_masks[j]);
            if (fit < r)
                continue;
        } else if (cardinality(column_masks[j]) > cardinality(column_masks[marked_order[0]]))
            continue;
        marked_order[a] = j;
        auto e = axes(a + 1);
        Mask v[14]{};
        auto select = [&](auto &&self, int i) -> void {
            if (i == s) {
                auto ok = filter(ds, a + 1, e, v);
                if (!ok.empty())
                    explore(a + 1, taken | (1 << j), v, ok);
                return;
            }
            for (const auto &o : origins[a + 1][e.support[i]]) {
                if (o.proj != prior[i])
                    continue;
                v[i] = o.rows;
                self(self, i + 1);
            }
        };
        select(select, 0);
    }
}
void init(int low, int size, int depth) {
    b = low;
    s = size;
    r = b-s;
    m = 5+r;
    last_level = depth;
    if (b<11 || b>12 || s<4 || s>9 || depth<1 || depth>min(4,r)) abort();
    full=(1<<s)-1;
    precompute();
}
void check(const vector<int> &columns, const vector<int> &ds) {
    if (columns.size()!=static_cast<size_t>(m) || ds.empty()) abort();
    ++profile_count;
    copy(columns.begin(),columns.end(),column_masks);
    sort(column_masks,column_masks+m);
    Mask v[14];
    fill(v,v+s,1);
    has_completion=false;
    explore(0,0,v,ds);
    if(!has_completion) ++eliminated;
}
void report() {
    cout << "pairs " << return_leaves << "\n";
    cout << "profiles " << profile_count << " eliminated " << eliminated << "\n";
    for (int a=1;a<=last_level;++a)
        cout << "level " << a << " nodes " << nodes[a] << " live " << live[a] << "\n";
}
} // namespace marked
