/* Enumerate union-closed families on the exact labeled universe, up to
 * permutations. Bit s of a family mask denotes membership of subset s. */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

enum { MAX_N = 6, MAX_SETS = 64, MAX_PERMS = 720, MAX_PAIRS = 15 };

static int n, top, permutation_count, pair_count;
static uint64_t layer[MAX_N + 1];
static uint64_t supersets[MAX_SETS];
static uint64_t union_preimage[MAX_SETS][MAX_SETS];
static uint64_t avoid_point[MAX_N], avoid_pair[MAX_PAIRS];
static uint64_t permuted_bit[MAX_PERMS][MAX_SETS];

struct row {
    uint64_t count;
    uint64_t equality[2], violations[2];
    int max_avoiders;
};
static struct row rows[MAX_SETS];
static uint64_t all_iso, all_labeled, eligible_labeled;
static int factorial;

static uint64_t bit(int s) { return UINT64_C(1) << s; }
static int pop(uint64_t bits) { return __builtin_popcountll(bits); }
static int first(uint64_t bits) { return __builtin_ctzll(bits); }

static void make_permutations(int at, int used, int image[MAX_N])
{
    if (at == n) {
        for (int s = 0; s <= top; ++s) {
            int target = 0;
            for (int i = 0; i < n; ++i)
                if (s & (1 << i))
                    target |= 1 << image[i];
            permuted_bit[permutation_count][s] = bit(target);
        }
        ++permutation_count;
        return;
    }
    for (int i = 0; i < n; ++i) {
        if (used & (1 << i))
            continue;
        image[at] = i;
        make_permutations(at + 1, used | (1 << i), image);
    }
}

static void record(uint64_t family, int stabilizer_size)
{
    if (getenv("DUMP")) printf("F %" PRIu64 "\n", family);
    ++all_iso;
    all_labeled += factorial / stabilizer_size;
    /* tau >= 2 iff each point is absent from some nonempty member. */
    for (int i = 0; i < n; ++i)
        if (!(family & avoid_point[i]))
            return;

    eligible_labeled += factorial / stabilizer_size;
    int size = pop(family);
    int min_avoiders = size;
    for (int p = 0; p < pair_count; ++p) {
        int count = pop(family & avoid_pair[p]);
        if (count < min_avoiders)
            min_avoiders = count;
    }
    struct row *row = &rows[size];
    ++row->count;
    if (min_avoiders > row->max_avoiders)
        row->max_avoiders = min_avoiders;
    for (int empty = 0; empty <= 1; ++empty) {
        int difference = 4 * (min_avoiders + empty) - (size + empty);
        row->equality[empty] += difference == 0;
        row->violations[empty] += difference > 0;
    }
}

static void enumerate(int k, uint64_t family, uint64_t eligible,
                      uint64_t undecided, const int *stabilizer, int order);

static void finish_layer(int k, uint64_t family, uint64_t eligible,
                         const int *stabilizer, int order)
{
    if (order == 1) {
        if (k == 1)
            record(family, 1);
        else
            enumerate(k - 1, family, eligible, eligible & layer[k - 1],
                      stabilizer, 1);
        return;
    }

    uint64_t chosen = family & layer[k];
    uint64_t omitted = layer[k] ^ chosen;
    int use_omitted = pop(omitted) < pop(chosen);
    uint64_t smaller = use_omitted ? omitted : chosen;
    int next_stabilizer[MAX_PERMS], next_order = 1;
    next_stabilizer[0] = 0; /* The identity is always first. */
    for (int i = 1; i < order; ++i) {
        int p = stabilizer[i];
        uint64_t image = 0;
        for (uint64_t bits = smaller; bits; bits &= bits - 1)
            image |= permuted_bit[p][first(bits)];
        if (use_omitted)
            image ^= layer[k];
        if (image > chosen)
            return;
        if (image == chosen)
            next_stabilizer[next_order++] = p;
    }

    if (k == 1)
        record(family, next_order);
    else
        enumerate(k - 1, family, eligible, eligible & layer[k - 1],
                  next_stabilizer, next_order);
}

static void enumerate(int k, uint64_t family, uint64_t eligible,
                      uint64_t undecided, const int *stabilizer, int order)
{
    if (!undecided) {
        finish_layer(k, family, eligible, stabilizer, order);
        return;
    }
    int s = first(undecided);
    undecided ^= bit(s);
    enumerate(k, family, eligible, undecided, stabilizer, order);

    /* Any strict superset s|t has larger cardinality than s, so its
     * membership has been decided. Remove t if this union is missing. */
    uint64_t missing = supersets[s] & ~family;
    for (; missing; missing &= missing - 1)
        eligible &= ~union_preimage[s][first(missing)];
    enumerate(k, family | bit(s), eligible, undecided & eligible,
              stabilizer, order);
}

int main(int argc, char **argv)
{
    if (argc != 2 || (n = atoi(argv[1])) < 2 || n > MAX_N)
        return 2;
    top = (1 << n) - 1;
    for (int s = 1; s <= top; ++s) {
        layer[pop(s)] |= bit(s);
        for (int t = 1; t <= top; ++t) {
            int joined = s | t;
            if (joined != s) {
                supersets[s] |= bit(joined);
                union_preimage[s][joined] |= bit(t);
            }
        }
        for (int i = 0; i < n; ++i)
            if (!(s & (1 << i)))
                avoid_point[i] |= bit(s);
    }
    for (int i = 0; i < n; ++i)
        for (int j = i + 1; j < n; ++j)
            avoid_pair[pair_count++] = avoid_point[i] & avoid_point[j];
    int image[MAX_N], stabilizer[MAX_PERMS];
    make_permutations(0, 0, image);
    factorial = permutation_count;
    for (int i = 0; i < factorial; ++i)
        stabilizer[i] = i;

    uint64_t eligible = bit(top) - 2; /* Subsets 1 through top-1. */
    enumerate(n - 1, bit(top), eligible, eligible & layer[n - 1],
              stabilizer, factorial);

    printf("%" PRIu64 " %" PRIu64 " %" PRIu64 "\n",
           all_iso, all_labeled, eligible_labeled);
    for (int m = 1; m <= top; ++m) {
        struct row row = rows[m];
        if (row.count)
            printf("%d %d %" PRIu64 " %" PRIu64 " %" PRIu64
                   " %" PRIu64 " %" PRIu64 "\n",
                   m, row.max_avoiders, row.count, row.equality[0],
                   row.equality[1], row.violations[0], row.violations[1]);
    }
    return 0;
}
