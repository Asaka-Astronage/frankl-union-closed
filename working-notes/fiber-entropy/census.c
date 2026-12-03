// Labelled enumeration, following ../20261201-0032_frankl_union_deficit/enum.c.
// Standard bit order covers every pair (family, coordinate order) up to relabelling.
#include <assert.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>

enum { limit = 32 };
static int n, width, size, members[limit];
static uint64_t count, hits;
static uint32_t witness;
static int64_t logs[limit*limit+1], cost[limit+1][limit+1];
// Endpoints in units of 10^-8, chosen from a preliminary floating-point pass.
static const int64_t lower[] = {0, 99999999, 73225524, 60368653, 52794348, 47782046};
static const int64_t upper[] = {0, 100000001, 73225525, 60368654, 52794349, 47782047};

static void evaluate(uint32_t family) {
    if (size < 2) return;
    ++count;
    int pairs[limit] = {0}, groups[limit];
    for (int j = 0; j < size; ++j) {
        int x = members[j];
        ++pairs[x];
        for (int k = 0; k < j; ++k) pairs[x | members[k]] += 2;
    }
    int64_t deficit = 0, fiber_sum = 0;
    for (int x = 0; x < width; ++x) {
        groups[x] = (family >> x) & 1;
        deficit += pairs[x] * (logs[pairs[x]] - logs[size]);
    }
    // Fold by removing the highest remaining bit. Both child counts are exact.
    for (int bit = width/2; bit > 0; bit /= 2) {
        for (int x = 0; x < bit; ++x) {
            int ones = groups[x+bit];
            groups[x] += ones;
            fiber_sum += cost[groups[x]][ones];
        }
    }
    // Common scale 10^12 m^2. Bounds cover all log and division errors.
    int64_t err_d = size * size, err_s = 2*n*size*size;
    int64_t denominator = size * fiber_sum;
    assert(denominator > err_s);
    assert((__int128)(deficit-err_d)*100000000 >
           (__int128)lower[n]*(denominator+err_s));
    if ((__int128)(deficit+err_d)*100000000 <
        (__int128)upper[n]*(denominator-err_s)) {
        if (hits++ == 0) witness = family;
    } else {
        assert((__int128)(deficit-err_d)*100000000 >
               (__int128)upper[n]*(denominator+err_s));
    }
}

static void visit(int i, uint32_t family, uint32_t forced) {
    if (i == width) {
        evaluate(family);
        return;
    }
    uint32_t bit = UINT32_C(1) << i;
    if (!(forced & bit)) visit(i+1, family, forced);
    for (int j = 0; j < size; ++j) forced |= UINT32_C(1) << (i | members[j]);
    members[size++] = i;
    visit(i+1, family | bit, forced);
    --size;
}

int main(void) {
    for (int j = 1; j <= limit*limit; ++j)
        if (scanf("%" SCNd64, &logs[j]) != 1) return 1;
    for (int s = 2; s <= limit; ++s) {
        for (int j = 1; j < s; ++j) {
            int zeros = s-j;
            cost[s][j] = (j*(s+zeros)*(logs[s+zeros]-logs[s])
                          + zeros*zeros*(logs[zeros]-logs[s]))/s;
        }
    }
    puts("n,count,lower_times_1e8,upper_times_1e8,witness_mask,certified_upper_hits");
    for (n = 1; n <= 5; ++n) {
        width = 1 << n;
        count = hits = 0;
        visit(0, 0, 0);
        assert(hits > 0);
        printf("%d,%" PRIu64 ",%" PRId64 ",%" PRId64 ",%08" PRIx32 ",%" PRIu64 "\n",
               n, count, lower[n], upper[n], witness, hits);
    }
}
