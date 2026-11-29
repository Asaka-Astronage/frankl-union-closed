#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>

using Mask = uint64_t;
using Group = std::vector<int>;
static int n;
static Mask coord[6], rankmask[7];
static Mask image_table[720][8][256];
static unsigned long long classes, labelled, failures[4], drop_classes;
static int smallest_drop = 100;
static Mask first_fail[4], best_drop;
static const Mask one = 1;
static int count(Mask s) { return __builtin_popcountll(s); }
static int first(Mask s) { return __builtin_ctzll(s); }
static Mask bit(int s) { return one << s; }

static Mask peel(Mask f) {
    Mask upper = f, strict = 0;
    for (int i = 0; i < n; ++i) {
        Mask next = (upper & ~coord[i]) << (1 << i);
        upper |= next;
        strict |= next;
    }
    return f & strict;
}

struct Scores { int popular, leaders; };
static Scores scores(Mask f) {
    int size = count(f), popular = 0, leaders = 0, best = -1;
    for (int i = 0; i < n; ++i) {
        int freq = count(f & coord[i]);
        if (2 * freq >= size) popular |= 1 << i;
        if (freq > best) { best = freq; leaders = 0; }
        if (freq == best) leaders |= 1 << i;
    }
    return {popular, leaders};
}

static void record(Mask f, int orbit) {
    ++classes;
    labelled += orbit;
    auto initial = scores(f).popular;
    Mask d = peel(f);
    int height = initial, one_step = initial, size = initial;
    if (d) one_step &= scores(d).popular;
    height = one_step;
    for (Mask g = peel(d); height && g; g = peel(g))
        height &= scores(g).popular;
    Mask tail = f;
    for (int j = 0; j < n && size; ++j) {
        tail &= ~rankmask[j];
        size &= scores(tail).popular;
    }
    if (!one_step) ++failures[0];
    if (!height) ++failures[1];
    if (!size) ++failures[2];
}

static Mask move_sets(Mask s, int p) {
    Mask t = 0;
    for (int k = 0; s; s >>= 8, ++k) t |= image_table[p][k][s & 255];
    return t;
}

static int group_order;
static void ranks(int r, Mask f, const Group& group);
struct Layer {
    int r;
    Mask upper, compatible[64]{};
    const Group& group;
    void cliques(Mask chosen, Mask available) {
        // Keep the smallest image of this rank under symmetries of higher ranks.
        bool canonical = true;
        Group stabilizer;
        if (group.size() > 1 && chosen) {
            for (int p : group) {
                Mask t = move_sets(chosen, p);
                if (t < chosen) { canonical = false; break; }
                if (t == chosen) stabilizer.push_back(p);
            }
        }
        if (canonical) ranks(r-1, upper | chosen, stabilizer.empty() ? group : stabilizer);
        while (available) {
            int a = first(available); available &= available-1;
            cliques(chosen | bit(a), available & compatible[a]);
        }
    }
};

static void ranks(int r, Mask f, const Group& group) {
    if (r == 0) {
        int orbit = group_order / (int)group.size();
        record(f, orbit);
        record(f | 1, orbit);
        return;
    }
    Layer layer{r, f, {}, group};
    Mask options = 0;
    for (Mask m = rankmask[r]; m; m &= m-1) {
        int a = first(m);
        bool ok = true;
        for (Mask b = f; b && ok; b &= b-1)
            ok = (f & bit(a | first(b))) != 0;
        if (ok) options |= bit(a);
    }
    for (Mask m = options; m; m &= m-1) {
        int a = first(m);
        for (Mask k = m & (m-1); k; k &= k-1) {
            int b = first(k);
            if (f & bit(a | b)) layer.compatible[a] |= bit(b);
        }
    }
    layer.cliques(0, options);
}

int main(int argc, char** argv) {
    if (argc != 2 || (n = std::atoi(argv[1])) < 1 || n > 6) return 2;
    int top = (1<<n)-1;
    std::vector<int> perm(n); std::iota(perm.begin(), perm.end(), 0);
    for (int s=0; s<=top; ++s) {
        rankmask[count(s)] |= bit(s);
        for (int i=0; i<n; ++i) if (s & (1<<i)) coord[i] |= bit(s);
    }
    Group group;
    do {
        int p = group.size(); group.push_back(p);
        for (int k=0; 8*k <= top; ++k) for (int b=1; b<256; ++b) {
            int s=8*k+first(b), t=0;
            if (s>top) continue;
            for (int i=0; i<n; ++i) if (s & (1<<i)) t |= 1<<perm[i];
            image_table[p][k][b] = image_table[p][k][b&(b-1)] | bit(t);
        }
    } while (std::next_permutation(perm.begin(),perm.end()));
    group_order = group.size();
    ranks(n-1,bit(top),group);
    std::printf("n=%d classes=%llu labelled=%llu failures(P1,P3,Kalai)=%llu,%llu,%llu\n",
        n,classes,labelled,failures[0],failures[1],failures[2]);
    return (failures[0] || failures[1] || failures[2]) ? 1 : 0;
}
