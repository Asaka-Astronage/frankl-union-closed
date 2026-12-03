/* Lexicographic fractional-cover LP on at most six points. Input: DUMP=1 ./enum n. */
#include <assert.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef uint64_t Mask;
enum { N = 6, MAX_EDGES = 20, KEEP = 12 };
static int n, top;
static Mask containing[N], supersets[64];
static uint64_t seen, large, negative, equal, equal_large, near;
struct result { Mask family; int tau, det, score, size; };
static struct result best[KEEP];
static int kept;
static Mask bit(int i) { return UINT64_C(1) << i; }
static int pop(Mask f) { return __builtin_popcountll(f); }

/* Maximize sum y_E for incidence*y <= 1 - epsilon*degree, y >= 0.
   Both RHS coefficients are carried separately. The dual minimizes cover
   mass and then maximizes degree-weight. Store each dictionary multiplied
   by its positive basis determinant, including the reduced costs. */
static struct result solve(Mask f) {
    int edges[MAX_EDGES], m = 0;
    for (Mask left = f; left;) {
        int s = __builtin_ctzll(left);
        assert(m < MAX_EDGES);
        edges[m++] = s;
        left &= ~supersets[s];
    }
    int basic[N], nonbasic[MAX_EDGES];
    double t[N+1][MAX_EDGES+2];
    for (int j = 0; j < m; ++j) {
        nonbasic[j] = j;
        t[n][j] = -1;
        for (int i = 0; i < n; ++i)
            t[i][j] = (edges[j] >> i) & 1;
    }
    for (int i = 0; i < n; ++i) {
        basic[i] = m+i;
        t[i][m] = 1;
        t[i][m+1] = -pop(f & containing[i]);
    }
    t[n][m] = t[n][m+1] = 0;
    double det = 1;
    for (;;) {
        int col = -1, row = -1;
        for (int j = 0; j < m; ++j)
            if (t[n][j] < 0 && (col < 0 || nonbasic[j] < nonbasic[col]))
                col = j;
        if (col < 0) break;
        for (int i = 0; i < n; ++i) {
            if (t[i][col] <= 0) continue;
            if (row >= 0) {
                double a = t[i][m]*t[row][col] - t[row][m]*t[i][col];
                double b = t[i][m+1]*t[row][col] - t[row][m+1]*t[i][col];
                if (a > 0 || (a == 0 && (b > 0 || (b == 0 && basic[i] > basic[row]))))
                    continue;
            }
            row = i;
        }
        assert(row >= 0);
        double pivot = t[row][col];
        for (int i = 0; i <= n; ++i) {
            if (i == row) continue;
            double factor = t[i][col];
            if (pivot == det && factor == 0) continue;
            if (pivot == 1 && det == 1) {
                for (int j = 0; j < m+2; ++j)
                    t[i][j] -= factor*t[row][j];
            } else {
                for (int j = 0; j < m+2; ++j)
                    t[i][j] = (pivot*t[i][j] - factor*t[row][j])/det;
            }
            t[i][col] = -factor;
        }
        t[row][col] = det;
        det = pivot;
        int swap = basic[row];
        basic[row] = nonbasic[col];
        nonbasic[col] = swap;
    }
    assert(t[n][m] == (int)t[n][m] && t[n][m+1] == (int)t[n][m+1]);
    return (struct result){f, (int)t[n][m], (int)det, (int)-t[n][m+1], 1+pop(f)};
}

/* score/(size*tau) is ex. Use integer comparisons to retain smallest
   positive margins, breaking ties by the enumerator's decimal mask. */
static int precedes(struct result a, struct result b) {
    int64_t diff = (int64_t)a.score*b.size*b.tau - (int64_t)b.score*a.size*a.tau;
    return diff < 0 || (diff == 0 && a.family < b.family);
}
static void emit(const char *tag, struct result r) {
    printf("%s %" PRIu64 " %d %d %d %d\n",tag,r.family,r.size,r.tau,r.det,r.score);
}
static void visit(Mask f) {
    ++seen;
    if (seen % 20000000 == 0) fprintf(stderr, "checked %" PRIu64 "\n", seen);
    struct result r = solve(f);
    int above_two = r.tau > 2*r.det;
    large += above_two;
    int den = r.size*r.tau, gap = 2*r.score-den;
    equal += gap == 0;
    equal_large += gap == 0 && above_two;
    negative += gap < 0;
    if ((int64_t)gap*500000 < den) { ++near; emit("near",r); }
    if (gap <= 0 || (kept == KEEP && !precedes(r,best[KEEP-1]))) return;
    int i = kept < KEEP ? kept++ : KEEP-1;
    while (i && precedes(r,best[i-1])) { best[i] = best[i-1]; --i; }
    best[i] = r;
}
int main(int argc, char **argv) {
    if (argc != 2 || (n = atoi(argv[1])) < 2 || n > N) return 2;
    top = (1<<n)-1;
    for (int s = 1; s <= top; ++s) {
        for (int t = s; t <= top; ++t)
            if ((s & t) == s) supersets[s] |= bit(t);
        for (int i = 0; i < n; ++i)
            if ((s>>i)&1) containing[i] |= bit(s);
    }
    char line[160];
    uint64_t expected = 0, labeled = 0;
    while (fgets(line,sizeof line,stdin)) {
        if (line[0] == 'F') {
            char *end;
            Mask f = strtoull(line+2,&end,10);
            if (*end != '\n' || (f&1) || !(f & bit(top)) || expected) return 3;
            visit(f);
        } else if (!expected) {
            uint64_t unused;
            if (sscanf(line,"%" SCNu64 " %" SCNu64 " %" SCNu64,&expected,&labeled,&unused) != 3) return 4;
        }
    }
    if (ferror(stdin) || !seen || seen != expected) return 5;
    for (int i = 0; i < kept; ++i) emit("positive",best[i]);
    printf("total=%" PRIu64 " labeled=%" PRIu64
           " tau_gt_2=%" PRIu64 " negative=%" PRIu64 " equal=%" PRIu64 " equal_gt_2=%" PRIu64 " near=%" PRIu64 "\n",
           seen,labeled,large,negative,equal,equal_large,near);
    return 0;
}
