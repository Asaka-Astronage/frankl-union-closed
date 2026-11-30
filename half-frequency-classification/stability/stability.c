/* cc -O3 -std=c11 -Wall -Wextra -pedantic stability.c -lm -o stability */
#include <assert.h>
#include <inttypes.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { MAX_N = 8, MAX_ROWS = 256, WORDS = 4, SAMPLES = 20000 };
typedef struct { uint64_t word[WORDS]; } RowSet;
typedef struct {
    uint64_t count;
    int local1, local2; /* maxima in units 1/(2M), 1/(8M) */
} Cell;
static Cell histogram[MAX_N+1][MAX_ROWS+1][MAX_ROWS+1];
static int n, q, words;
static RowSet columns[MAX_N];
static uint64_t state;

static uint64_t random64(void) {
    uint64_t z = (state += UINT64_C(0x9e3779b97f4a7c15));
    z = (z ^ (z >> 30)) * UINT64_C(0xbf58476d1ce4e5b9);
    z = (z ^ (z >> 27)) * UINT64_C(0x94d049bb133111eb);
    return z ^ (z >> 31);
}
static int choose(int bound) {
    uint64_t b = (uint64_t)bound, threshold = (UINT64_C(0)-b)%b, x;
    do { x = random64(); } while (x < threshold);
    return (int)(x%b);
}
static int pop(uint64_t bits) { return __builtin_popcountll(bits); }
static void put(RowSet *f, int x) { f->word[x/64] |= UINT64_C(1) << (x%64); }
static int has(const RowSet *f, int x) { return (int)((f->word[x/64] >> (x%64)) & 1); }
static int bigger(int a, int b) { return a > b ? a : b; }
static int smaller(int a, int b) { return a < b ? a : b; }

static int two_point_error(int m, int first, int second, int both) {
    int observed[4] = {m-first-second+both, first-both, second-both, both};
    static const int target[5][4] = {
        {4,0,0,0}, {2,2,0,0}, {2,0,2,0}, {2,0,0,2}, {1,1,1,1}
    };
    int best = 8*m;
    for (int t=0; t<5; ++t) {
        int total = 0;
        for (int s=0; s<4; ++s) total += abs(4*observed[s]-m*target[t][s]);
        best = smaller(best,total);
    }
    return best;
}
static void measure(const RowSet *f) {
    int m=0, rank=0, high=0, error1=0, error2=0;
    RowSet distinct[MAX_N] = {0};
    int counts[MAX_N] = {0};
    for (int k=0; k<words; ++k) m += pop(f->word[k]);
    assert(m && has(f,q-1));
    for (int i=0; i<n; ++i) {
        RowSet col = {{0}};
        int degree=0;
        for (int k=0; k<words; ++k) {
            col.word[k]=columns[i].word[k]&f->word[k];
            degree+=pop(col.word[k]);
        }
        int j=0;
        while (j<rank && memcmp(&col,&distinct[j],sizeof col)!=0) ++j;
        if (j<rank) continue;
        distinct[rank]=col;
        counts[rank++]=degree;
        high=bigger(high,degree);
        error1=bigger(error1,smaller(2*degree,abs(2*degree-m)));
    }
    for (int i=0; i<rank; ++i) {
        for (int j=0; j<i; ++j) {
            int both=0;
            for (int k=0; k<words; ++k) both+=pop(distinct[i].word[k]&distinct[j].word[k]);
            error2=bigger(error2,two_point_error(m,counts[i],counts[j],both));
        }
    }
    int cube=1<<rank, missing=cube-m, gap=2*high-m;
    assert(missing>=0);
    if (n) {
        assert(gap>=0 && (!missing || gap>0));
        /* Sharp fixed-rank coefficient; use coefficient 1 when rank=1. */
        assert(rank==1 ? 2*m*missing<=cube*gap :
               4*m*missing<=(cube*cube-4)*gap);
        /* D(1-2D) <= (1-D)(1+2D) rank epsilon, cross-multiplied. */
        int positive_sum=0;
        for (int i=0; i<rank; ++i) positive_sum+=bigger(0,2*counts[i]-m);
        assert(2*missing*(cube-2*missing)<=(cube+2*missing)*positive_sum);
        assert(positive_sum<=rank*gap);
        assert(error1 <= 2.0*gap*log2(2.0*m)+1e-10);
        if (gap==1 && 8*m>5*cube) assert(missing==1);
    }
    Cell *cell=&histogram[rank][m][high];
    ++cell->count;
    cell->local1=bigger(cell->local1,error1);
    cell->local2=bigger(cell->local2,error2);
}
/* In decreasing numerical order every required OR has already been decided. */
static void enumerate(int x, uint64_t rows) {
    if (x<0) {
        RowSet f={{rows,0,0,0}};
        measure(&f);
        return;
    }
    enumerate(x-1,rows);
    for (uint64_t scan=rows; scan; scan&=scan-1) {
        int y=__builtin_ctzll(scan);
        if (((rows>>(x|y))&1)==0) return;
    }
    enumerate(x-1,rows | (UINT64_C(1)<<x));
}
static void validate(const RowSet *f) {
    for (int a=0; a<q; ++a) if (has(f,a)) {
        for (int b=a+1; b<q; ++b) if (has(f,b)) assert(has(f,a|b));
    }
}
/* Start with the top row and add random generators, closing after each one. */
static RowSet generators(void) {
    RowSet f={{0}};
    int rows[MAX_ROWS], m=1, exponent=choose(n+1), steps=1<<exponent;
    rows[0]=q-1;
    put(&f,q-1);
    for (int i=0; i<steps; ++i) {
        int x=choose(q), old=m;
        if (has(&f,x)) continue;
        put(&f,x);
        rows[m++]=x;
        for (int j=0; j<old; ++j) {
            int y=x|rows[j];
            if (!has(&f,y)) { put(&f,y); rows[m++]=y; }
        }
    }
    return f;
}
/* Delete a uniformly chosen removable non-top row until the chosen size.
   witnesses[x] counts unordered pairs of distinct proper rows with OR x. */
static RowSet deletion(void) {
    RowSet f={{0}};
    int witnesses[MAX_ROWS]={0}, rows[MAX_ROWS];
    for (int x=0; x<q; ++x) {
        put(&f,x); rows[x]=x;
        int k=pop((uint64_t)x), pairs=1;
        for (int j=0; j<k; ++j) pairs*=3;
        witnesses[x]=(pairs-2*(1<<k)+1)/2;
    }
    int target=1+choose(q);
    for (int m=q; m>target; --m) {
        int candidates[MAX_ROWS], count=0;
        for (int j=0; j<m; ++j) {
            int x=rows[j];
            if (x!=q-1 && witnesses[x]==0) candidates[count++]=j;
        }
        assert(count);
        int pos=candidates[choose(count)], x=rows[pos];
        rows[pos]=rows[m-1];
        f.word[x/64] &= ~(UINT64_C(1)<<(x%64));
        for (int j=0; j<m-1; ++j) {
            int y=rows[j], z=x|y;
            if (z!=x && z!=y) { assert(witnesses[z]>0); --witnesses[z]; }
        }
    }
    return f;
}
static void emit(const char *mode) {
    for (int r=0; r<=n; ++r) for (int m=1; m<=q; ++m) for (int h=0; h<=m; ++h) {
        Cell c=histogram[r][m][h];
        if (c.count) printf("%s %d %d %d %d %" PRIu64 " %d %d\n",
                            mode,n,r,m,h,c.count,c.local1,c.local2);
    }
}
int main(void) {
    puts("mode n r M h count local1_num local2_num");
    for (n=0; n<=MAX_N; ++n) {
        q=1<<n; words=(q+63)/64;
        memset(columns,0,sizeof columns);
        for (int x=0; x<q; ++x) for (int i=0; i<n; ++i)
            if (x&(1<<i)) put(&columns[i],x);
        if (n<=5) {
            memset(histogram,0,sizeof histogram);
            enumerate(q-2,UINT64_C(1)<<(q-1));
            emit("all");
        } else {
            for (int method=0; method<2; ++method) {
                memset(histogram,0,sizeof histogram);
                state=UINT64_C(20261130)+(uint64_t)(2*n+method);
                for (int trial=0;trial<SAMPLES;++trial) {
                    RowSet f = method ? deletion() : generators();
                    validate(&f);
                    measure(&f);
                }
                emit(method ? "delete" : "generate");
            }
        }
    }
    return ferror(stdout) ? EXIT_FAILURE : EXIT_SUCCESS;
}
