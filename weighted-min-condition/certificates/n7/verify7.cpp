// Integer replay for the specified list of seven-point pivot/anchor pairs.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
ifstream certin;
using Family = __uint128_t; // bit s means the nonempty subset s belongs; bit 0 is unused
using Rules = array<Family, 128>;
using Cost = array<int64_t, 128>;
array<Family,7> coordinate{};
int card(Family s) { return __builtin_popcountll(uint64_t(s))+__builtin_popcountll(uint64_t(s>>64)); }
int first(Family s) { return uint64_t(s)?__builtin_ctzll(uint64_t(s)):64+__builtin_ctzll(uint64_t(s>>64)); }
Family member(int s) { return Family(1) << s; }
void check(bool condition, const char *message) {
    if (!condition)
        throw runtime_error(message);
}

// Image under t -> t | s, with no assumption on the input family.
Family union_image(Family f,int s){
    for(;s;s&=s-1){
        int i=__builtin_ctz(s);
        Family lower=f&~coordinate[i];
        f=(f^lower)|(lower<<(1<<i));
    }
    return f;
}
Family adjoin(Family f, int s) {
    return f|member(s)|union_image(f,s);
}
void initialize_images(){
    for(int s=0;s<128;s++)for(int i=0;i<7;i++)
        if(s&(1<<i))coordinate[i]|=member(s);
    // Images distribute over union. Check the lookup on each basis member.
    for(int s=0;s<128;s++)for(int t=0;t<128;t++)
        check(union_image(member(t),s)==member(t|s),"incorrect union image");
}
bool is_closed(Family f) {
    for (Family t = f; t; t &= t - 1)
        if (adjoin(f, first(t)) != f)
            return false;
    return true;
}
// Saturate with implications and binary unions. The input f is already closed.
Family add(Family f, Family extra, const Rules &rules) {
    Family pending = extra & ~f;
    while (pending) {
        int a = first(pending);
        Family forced = rules[a] | adjoin(f, a);
        f |= member(a);
        pending = (pending | forced) & ~f;
    }
    return f;
}
// Merge two already saturated families. Once all cross unions are included,
// binary unions are closed again. Only the new members can trigger a new rule.
Family merge_closed(Family f,Family g,const Rules &rules){
    Family left=f&~g,right=g&~f;
    if(!left)return g;
    if(!right)return f;
    if(card(left)>card(right))swap(left,right);
    Family both=f|g, joined=both;
    for(Family t=left;t;t&=t-1)joined|=union_image(right,first(t));
    Family pending=0;
    for(Family t=joined&~both;t;t&=t-1)pending|=rules[first(t)];
    return add(joined,pending,rules);
}
Rules compare(const Rules &old, int from, int to) {
    Rules next = old;
    for (int s = 1; s < 128; s++)
        if ((old[s] & member(from)) && !(old[s] & member(to)))
            next[s] = merge_closed(old[s], old[to], old);
    return next;
}
int64_t value(const Cost &cost, Family f) {
    int64_t v = 0;
    for (; f; f &= f - 1)
        v += cost[first(f)];
    return v;
}

uint64_t states = 0, nodes = 0, leaves = 0, anchors = 0;
int max_depth = 0;
// Look for a negative family containing m and avoiding excluded.
// A deficit at a can be paid with available credit at b whenever a forces b.
// Spending a unit of positive credit at most once gives a valid lower bound.
bool passes(const Cost &cost, Family negatives, Family positives, const Rules &rules, Family m,
            Family excluded) {
    states++;
    int64_t balance = value(cost, m);
    if (balance < 0)
        return false;
    Family candidates = negatives & ~(excluded | m);
    if (!candidates)
        return true;
    Cost credit = cost;
    int branch = 0;
    int64_t largest = 0;
    for (Family t = candidates; t; t &= t - 1) {
        int a = first(t);
        Family forced = merge_closed(m, rules[a], rules);
        if (forced & excluded)
            continue;
        int64_t demand = -cost[a];
        for (Family p = forced & positives & ~m; p && demand; p &= p - 1) {
            int b = first(p);
            int64_t amount = min(credit[b], demand);
            credit[b] -= amount;
            demand -= amount;
        }
        balance -= demand;
        if (demand > largest) {
            largest = demand;
            branch = a;
        }
    }
    if (balance >= 0)
        return true;
    check(branch != 0, "no negative candidate to branch on");
    return passes(cost, negatives, positives, rules, m, excluded | member(branch)) &&
           passes(cost, negatives, positives, rules, merge_closed(m, rules[branch], rules), excluded);
}
Family forbidden=0;
void verify_tree(const Rules &rules, int a, int depth) {
    max_depth = max(max_depth, depth);
    nodes++;
    string tag;
    check(bool(certin >> tag), "truncated tree");
    if (tag == "s") {
        int b, c;
        check(bool(certin >> b >> c) && b > 0 && b < 128 && c > 0 && c < 128 && b != c, "invalid split");
        verify_tree(compare(rules, b, c), a, depth + 1);
        verify_tree(compare(rules, c, b), a, depth + 1);
        return;
    }
    check(tag == "y", "missing dual");
    array<int, 7> y;
    int64_t total = 0;
    for (int &v : y) {
        check(bool(certin >> v) && v >= 0 && v <= 100000000, "invalid dual entry");
        total += v;
    }
    check(total > 0, "zero dual");
    Cost cost{};
    Family neg = 0, pos = 0;
    for (int s = 1; s < 128; s++) {
        cost[s] = -total;
        for (int i = 0; i < 7; i++)
            if (s >> i & 1)
                cost[s] += 2LL * y[i];
        if (cost[s] < 0)
            neg |= member(s);
        if (cost[s] > 0)
            pos |= member(s);
    }
    check(passes(cost, neg, pos, rules, rules[a], forbidden), "negative compatible family at a leaf");
    leaves++;
}

// The representative of each rank must be present whenever a set of that
// rank occurs. Points with equal columns may still be permuted freely.
void read_rank_rules(Rules &raw) {
    array<int, 8> representatives{};
    for (int j = 1; j <= 6; j++) {
        int recorded;
        int &s = representatives[j];
        check(bool(cin >> s) && bool(certin >> recorded) && recorded == s &&
              s > 0 && s < 128 && card(s) == j, "rank maximum");
    }
    representatives[7] = 127;
    for (int s = 1; s < 128; s++)
        raw[s] |= member(representatives[card(s)]);
    for (int i = 0; i < 7; i++) {
        for (int j = 0; j < i; j++) {
            bool same = true;
            for (int s : representatives)
                if (((s >> i) ^ (s >> j)) & 1)
                    same = false;
            if (same)
                raw[1 << i] |= member(1 << j);
        }
    }
}

int main(int argc, char **argv) {
    try {
        bool ranks = argc == 3 && string(argv[2]) == "--ranks";
        bool no_singletons = argc == 3 && string(argv[2]) == "--no-singletons";
        check(argc == 2 || ranks || no_singletons,
              "usage: verifier certificate [--ranks | --no-singletons] < roots");
        if (no_singletons)
            for (int i = 0; i < 7; i++)
                forbidden |= member(1 << i);
        initialize_images();
        certin.open(argv[1]);
        check(bool(certin), "certificate open");
        uint64_t high, lowpart;
        int a;
        while (cin >> high) {
            check(bool(cin >> lowpart >> a), "truncated input root");
            string tag;
            uint64_t cert_high, cert_low;
            int cert_anchor;
            check(bool(certin >> tag >> cert_high >> cert_low >> cert_anchor) &&
                  tag == "p" && cert_high == high && cert_low == lowpart && cert_anchor == a,
                  "wrong root");
            Family pivot = (Family(high) << 64) | lowpart;
            check(a > 0 && a < 128 && !(pivot & 1) && (pivot & member(a)) && is_closed(pivot),
                  "bad pivot or anchor");
            Rules raw{}, rules{};
            for (int s = 1; s < 128; s++)
                raw[s] = member(s) | member(a) | ((pivot & member(s)) ? 0 : pivot);
            if (ranks)
                read_rank_rules(raw);
            for (int s = 1; s < 128; s++)
                rules[s] = add(0, raw[s], raw);
            verify_tree(rules, a, 0);
            anchors++;
        }
        string tag;
        check(cin.eof() && !(certin >> tag) && certin.eof(), "extra data");
        cout << "verified roots=" << anchors << " nodes=" << nodes << " leaves=" << leaves
             << " depth=" << max_depth << " leaf_search_states=" << states << "\n";
    } catch (const exception &error) {
        cerr << "verification failed: " << error.what() << "\n";
        return 1;
    }
}
