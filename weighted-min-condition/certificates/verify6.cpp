// Standalone integer verifier. Usage: gzip -dc cover6.gz | ./verify6
// Build with a C++17 compiler. Does not include or call the generator.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Family = uint64_t; // bit s means the nonempty subset s belongs; bit 0 is unused
using Rules = array<Family, 64>;
using Cost = array<int64_t, 64>;
using Map = array<int, 64>;
int card(Family s) { return __builtin_popcountll(s); }
int first(Family s) { return __builtin_ctzll(s); }
Family member(int s) { return uint64_t(1) << s; }
void check(bool condition, const char *message) {
    if (!condition)
        throw runtime_error(message);
}

Family adjoin(Family f, int s) {
    Family g = f | member(s);
    for (; f; f &= f - 1)
        g |= member(first(f) | s);
    return g;
}
bool is_closed(Family f) {
    for (Family t = f; t; t &= t - 1)
        if (adjoin(f, first(t)) != f)
            return false;
    return true;
}
int uniform(Family f) {
    int value = 0;
    for (; f; f &= f - 1)
        value += 2 * card(first(f)) - 6;
    return value;
}

// Independent labeled count, with no calls to permutation/orbit routines.
// First fix the size-one and size-two members. Pay for every other member
// before descending farther. At every step the present family is union-closed.
vector<int> negative;
Family small_mask;
uint64_t descend(Family f, int ceiling, int budget) {
    uint64_t result = 1;
    for (int s = ceiling; s > 0; s--) {
        if ((f | small_mask) & member(s))
            continue;
        int price = 2 * card(s) - 6;
        if (price >= budget)
            continue;
        Family newf = f | member(s);
        if (adjoin(f, s) == newf)
            result += descend(newf, s - 1, budget - price);
    }
    return result;
}
uint64_t count_uniform(int j, Family chosen, Family span) {
    if (j == int(negative.size())) {
        if ((span & small_mask) != chosen)
            return 0;
        int budget = -uniform(span);
        return budget > 0 ? descend(span, 63, budget) : 0;
    }
    int a = negative[j];
    return count_uniform(j + 1, chosen, span) +
           count_uniform(j + 1, chosen | member(a), adjoin(span, a));
}
vector<Map> maps;
void initialize() {
    for (int s = 1; s < 64; s++)
        if (card(s) <= 2) {
            negative.push_back(s);
            small_mask |= member(s);
        }
    array<int, 6> p = {0, 1, 2, 3, 4, 5};
    do {
        Map m{};
        for (int s = 1; s < 64; s++)
            for (int i = 0; i < 6; i++)
                if (s & (1 << i))
                    m[s] |= 1 << p[i];
        maps.push_back(m);
    } while (next_permutation(p.begin(), p.end()));
}
Family permute(Family f, const Map &p) {
    Family g = 0;
    for (; f; f &= f - 1)
        g |= member(p[first(f)]);
    return g;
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
Rules compare(const Rules &old, int from, int to) {
    Rules next = old;
    for (int s = 1; s < 64; s++)
        if ((old[s] & member(from)) && !(old[s] & member(to)))
            next[s] = add(old[s], old[to], old);
    return next;
}
int64_t value(const Cost &cost, Family f) {
    int64_t v = 0;
    for (; f; f &= f - 1)
        v += cost[first(f)];
    return v;
}

uint64_t states = 0, nodes = 0, leaves = 0, anchors = 0, small_anchors = 0;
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
        Family forced = add(m, rules[a], rules);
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
           passes(cost, negatives, positives, rules, add(m, rules[branch], rules), excluded);
}
void verify_tree(const Rules &rules, int a, int depth) {
    max_depth = max(max_depth, depth);
    nodes++;
    string tag;
    check(bool(cin >> tag), "truncated tree");
    if (tag == "s") {
        int b, c;
        check(bool(cin >> b >> c) && b > 0 && b < 64 && c > 0 && c < 64 && b != c, "invalid split");
        verify_tree(compare(rules, b, c), a, depth + 1);
        verify_tree(compare(rules, c, b), a, depth + 1);
        return;
    }
    check(tag == "y", "missing dual");
    array<int, 6> y;
    int64_t total = 0;
    for (int &v : y) {
        check(bool(cin >> v) && v >= 0 && v <= 100000000, "invalid dual entry");
        total += v;
    }
    check(total > 0, "zero dual");
    Cost cost{};
    Family neg = 0, pos = 0;
    for (int s = 1; s < 64; s++) {
        cost[s] = -total;
        for (int i = 0; i < 6; i++)
            if (s >> i & 1)
                cost[s] += 2LL * y[i];
        if (cost[s] < 0)
            neg |= member(s);
        if (cost[s] > 0)
            pos |= member(s);
    }
    check(passes(cost, neg, pos, rules, rules[a], 0), "negative compatible family at a leaf");
    leaves++;
}
void verify() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    initialize();
    uint64_t required = count_uniform(0, 0, 0), covered = 0;
    cerr << "uniform-negative labeled families " << required << endl;
    set<Family> seen;
    string tag;
    while (cin >> tag) {
        int id = -1;
        Family raw = 0;
        check(tag == "p" && bool(cin >> id >> raw) && (raw & 1), "invalid root header");
        Family f = raw ^ 1;
        check(id == int(seen.size()) && is_closed(f) && uniform(f) < 0, "invalid pivot");
        Family key = f;
        vector<int> stab;
        for (size_t j = 0; j < maps.size(); j++) {
            Family g = permute(f, maps[j]);
            key = min(g, key);
            if (g == f)
                stab.push_back(j);
        }
        check(seen.insert(key).second, "duplicate pivot orbit");
        covered += maps.size() / stab.size();
        Family checked = 0;
        for (Family left = f; left; left &= left - 1) {
            int a = first(left);
            if (checked & member(a))
                continue;
            for (int j : stab)
                checked |= member(maps[j][a]);
            if (card(a) <= 2) {
                small_anchors++;
                continue;
            }
            int h;
            check(bool(cin >> tag >> h) && tag == "a" && h == a, "missing maximum-weight set");
            // Every compatible layer contains a. If it contains a member
            // outside f it must contain every member of f.
            Rules raw_rules{};
            for (int s = 1; s < 64; s++)
                raw_rules[s] = member(s) | member(a) | ((f & member(s)) ? 0 : f);
            Rules rules;
            for (int s = 1; s < 64; s++)
                rules[s] = add(0, raw_rules[s], raw_rules);
            anchors++;
            verify_tree(rules, a, 0);
        }
    }
    check(cin.eof() && covered == required, "incomplete uniform-negative orbit cover");
    cout << "verified labeled=" << covered << " pivots=" << seen.size() << " anchors=" << anchors
         << " analytic_anchors=" << small_anchors << " nodes=" << nodes << " leaves=" << leaves
         << " depth=" << max_depth << " leaf_search_states=" << states << "\n";
}

int main() {
    try {
        verify();
        return 0;
    } catch (const std::exception &error) {
        std::cerr << "verification failed: " << error.what() << '\n';
        return 1;
    }
}
