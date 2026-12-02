// Adapted from the six-point certificate generator proof6.cpp. Bit zero is a sentinel.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=__uint128_t;
constexpr U one=1;
U by_coord[7];
int pop(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int low(U x){return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
U bit(int a){return one<<a;}
U append(U f,int a){
    U g=f;
    for(;a;a&=a-1){
        int i=low(a);
        g=(g&by_coord[i])|((g&~by_coord[i])<<(1<<i));
    }
    return f|g;
}
#include <cmath>
#include <cstdlib>
#include <fstream>
#include <numeric>
#include <string>
#include <stdexcept>

using Vec = array<int, 7>;
using Order = array<U, 128>;
using Wide = long long;
using namespace std;

int numerator=1, denominator=2;
bool approximate_ray=false;
Vec margins(U f) {
    int size = pop(f & ~one);
    Vec m;
    for (int i = 0; i < 7; i++)
        m[i] = denominator * pop(f & by_coord[i]) - numerator*size;
    return m;
}
Wide dot(Vec a, Vec b) {
    return inner_product(a.begin(), a.end(), b.begin(), 0LL);
}
U closed(U f, const Order &req) {
    U todo = f;
    while (todo) {
        int a = low(todo);
        todo &= todo - 1;
        U g = append(f, a) | req[a];
        todo |= g & ~f;
        f = g;
    }
    return f;
}
// Each row is the minimal feasible family forced by one member, including L.
Order prepare(const Order &parent, U L) {
    Order out;
    for (int a = 0; a < 128; a++)
        out[a] = closed(L | parent[a], parent);
    return out;
}
// Construct an exact minimum weight upset by s-t minimum cut.
struct Flow {
    struct Edge {
        int to, next;
        Wide cap;
    };
    array<int, 130> head, cur, level, q;
    vector<Edge> e;
    int used = 0;
    Flow() {
        head.fill(-1);
        e.reserve(1024);
    }
    void add(int a, int b, Wide cap) {
        e.push_back({b, head[a], cap});
        head[a] = used++;
        e.push_back({a, head[b], 0});
        head[b] = used++;
    }
    bool bfs() {
        level.fill(-1);
        level[128] = 0;
        q[0] = 128;
        int len = 1;
        for (int j = 0; j < len; j++) {
            int a = q[j];
            for (int k = head[a]; k >= 0; k = e[k].next)
                if (e[k].cap && level[e[k].to] < 0) {
                    level[e[k].to] = level[a] + 1;
                    q[len++] = e[k].to;
                }
        }
        return level[129] >= 0;
    }
    Wide dfs(int a, Wide cap) {
        if (a == 129)
            return cap;
        for (int &k = cur[a]; k >= 0; k = e[k].next)
            if (e[k].cap && level[e[k].to] == level[a] + 1) {
                Wide v = dfs(e[k].to, min(cap, e[k].cap));
                if (v) {
                    e[k].cap -= v;
                    e[k ^ 1].cap += v;
                    return v;
                }
            }
        return 0;
    }
    U cut() {
        while (bfs()) {
            cur = head;
            while (dfs(128, 1LL << 57)) {
            }
        }
        U f = 0;
        for (int a = 1; a < 128; a++)
            if (level[a] >= 0)
                f |= bit(a);
        return f;
    }
};
struct Domain {
    Order req;
    U L, Umax;
};
Domain domain(const Order &o, U L, U Umax) {
    auto req = prepare(o, L);
    U hi = Umax;
    for (U t = hi; t; t &= t - 1)
        if (req[low(t)] & ~Umax)
            hi &= ~bit(low(t));
    return {req, req[0], hi};
}
uint64_t cuts = 0, oraclenodes = 0, tree = 0, leaves = 0;
Vec ones = {1, 1, 1, 1, 1, 1, 1};
struct Oracle {
    Vec y;
    array<Wide, 128> cost;
    Oracle(Vec v) : y(v) {
        int total = accumulate(v.begin(), v.end(), 0);
        cost[0] = 0;
        for (int a = 1; a < 128; a++) {
            int mass = 0;
            for (int i = 0; i < 7; i++)
                if (a >> i & 1)
                    mass += v[i];
            cost[a] = Wide(denominator)*mass-Wide(numerator)*total;
        }
    }
    // Return zero only after proving there is no negative feasible family.
    U find(const Domain &d, U hi) {
        oraclenodes++;
        if (d.L & ~hi)
            return 0;
        if (dot(y, margins(d.L)) < 0)
            return d.L;
        U avail = hi & ~d.L;
        Flow flow;
        for (U t = avail; t; t &= t - 1) {
            int a = low(t);
            if (cost[a] < 0)
                flow.add(128, a, -cost[a]);
            if (cost[a] > 0)
                flow.add(a, 129, cost[a]);
            for (U s = d.req[a] & avail & ~bit(a); s; s &= s - 1)
                flow.add(a, low(s), 1LL << 50);
        }
        cuts++;
        U f = flow.cut() | d.L;
        if (dot(y, margins(f)) >= 0)
            return 0;
        U g = closed(f, d.req);
        if (!(g & ~hi) && dot(y, margins(g)) < 0)
            return g;
        // An optimal upset violates a union. Split on presence of an operand.
        int split = -1, merit = -1;
        for (U t = f & avail; t; t &= t - 1) {
            int a = low(t);
            int k = pop(append(f, a) & ~f);
            if (k > merit) {
                merit = k;
                split = a;
            }
        }
        if (merit <= 0)
            throw runtime_error("unclosed cut lacking operands");
        U nexthi = hi;
        for (U t = avail; t; t &= t - 1)
            if (d.req[low(t)] & bit(split))
                nexthi &= ~bit(low(t));
        U out = find(d, nexthi);
        if (out)
            return out;
        Domain child = domain(d.req, d.req[split], hi);
        return find(child, child.Umax);
    }
};
struct Row {
    U f;
    Vec m;
};
struct Equilibrium {
    Vec y;
    vector<U> active;
};
// Maximum sum x subject to sum_j (128+M_ij)x_j <= 1, x>=0.
Equilibrium solve(const vector<Row> &rows) {
    int k = rows.size(), rhs = k + 7;
    const int offset=128*numerator;
    vector<vector<double>> t(8, vector<double>(rhs + 1));
    array<int, 7> basis;
    for (int i = 0; i < 7; i++) {
        for (int j = 0; j < k; j++)
            t[i][j] = offset + rows[j].m[i];
        basis[i] = k + i;
        t[i][k + i] = t[i][rhs] = 1;
    }
    for (int j = 0; j < k; j++)
        t[7][j] = -1;
    for (int it = 0;; it++) {
        if (it > 10000)
            throw runtime_error("simplex iterations");
        int enter = -1;
        for (int j = 0; j < rhs; j++)
            if (t[7][j] < -1e-11) {
                enter = j;
                break;
            }
        if (enter < 0)
            break;
        int leave = -1;
        double opt = 0;
        for (int i = 0; i < 7; i++)
            if (t[i][enter] > 1e-10) {
                double ratio = t[i][rhs] / t[i][enter];
                if (leave < 0 || ratio < opt - 1e-13 ||
                    (abs(ratio - opt) < 1e-13 && basis[i] < basis[leave])) {
                    leave = i;
                    opt = ratio;
                }
            }
        if (leave < 0)
            throw runtime_error("simplex unbounded");
        double v = t[leave][enter];
        for (double &x : t[leave])
            x /= v;
        for (int i = 0; i <= 7; i++)
            if (i != leave) {
                double s = t[i][enter];
                for (int j = 0; j <= rhs; j++)
                    t[i][j] -= s * t[leave][j];
                t[i][enter] = 0;
            }
        basis[leave] = enter;
    }
    Equilibrium out{};
    if (1 / t[7][rhs] < offset - 1e-8) {
        for (int i = 0; i < 7; i++)
            if (basis[i] < k && t[i][rhs] > 1e-12)
                out.active.push_back(rows[basis[i]].f);
    } else {
        if(denominator!=2 || approximate_ray){
            for(int scale:{1024,65536,1000000}){
                for(int i=0;i<7;i++)out.y[i]=int(llround(scale*t[7][k+i]/t[7][rhs]));
                if(*min_element(out.y.begin(),out.y.end())>=0 &&
                   accumulate(out.y.begin(),out.y.end(),0)>0 &&
                   all_of(rows.begin(),rows.end(),[&](Row r){return dot(r.m,out.y)>=0;}))return out;
            }
        }
        // Recover an integer ray from the optimal-face equations via cofactors.
        vector<Vec> equalities;
        for (int i = 0; i < 7; i++)
            if (t[7][k + i] < 1e-12) {
                Vec v{};
                v[i] = 1;
                equalities.push_back(v);
            }
        int pivot = -1;
        for (int j = 0; j < k; j++)
            if (abs(t[7][j]) < 1e-10) {
                if (pivot < 0) {
                    pivot = j;
                    continue;
                }
                Vec d;
                for (int i = 0; i < 7; i++)
                    d[i] = rows[j].m[i] - rows[pivot].m[i];
                equalities.push_back(d);
            }
        // Exact kernel via fraction-free successive elimination on the identity basis.
        vector<array<Wide, 7>> ker(7);
        for (int i = 0; i < 7; i++)
            ker[i][i] = 1;
        for (Vec d : equalities) {
            if (ker.size() == 1)
                break;
            vector<Wide> coef;
            int j = -1;
            for (auto v : ker) {
                Wide c = inner_product(v.begin(), v.end(), d.begin(), 0LL);
                if (c && j < 0)
                    j = coef.size();
                coef.push_back(c);
            }
            if (j < 0)
                continue;
            for (int h = 0; h < int(ker.size()); h++)
                if (h != j && coef[h]) {
                    Wide reduce = gcd(coef[h], coef[j]), u = coef[j] / reduce, v = coef[h] / reduce,
                         div = 0;
                    for (int a = 0; a < 7; a++) {
                        __int128 e = (__int128)u * ker[h][a] - (__int128)v * ker[j][a];
                        if (e > INT64_MAX || e < INT64_MIN)
                            throw runtime_error("kernel overflow");
                        ker[h][a] = e;
                        div = gcd(div, ker[h][a]);
                    }
                    for (auto &x : ker[h])
                        x /= div;
                }
            ker.erase(ker.begin() + j);
        }
        if (ker.size() != 1)
            throw runtime_error("ray dimension");
        auto ray = ker[0];
        if (accumulate(ray.begin(), ray.end(), 0LL) < 0)
            for (auto &x : ray)
                x = -x;
        for (int i = 0; i < 7; i++) {
            if (ray[i] < 0 || ray[i] > 100000000)
                throw runtime_error("invalid ray");
            out.y[i] = ray[i];
        }
        for (auto r : rows)
            if (dot(r.m, out.y) < 0)
                throw runtime_error("dual recovery");
    }
    return out;
}
struct Counter {
    U p;
    Order ord;
    vector<Domain> domains;
};
U allowed=~U(0);
bool rank_domains = false;
vector<pair<U,U>> rank_intervals;
Counter problem(U f, const Order &o) {
    Counter c{f,o,{}};
    if(!rank_domains){
        c.domains.push_back(domain(o, 1, f & allowed));
        c.domains.push_back(domain(o, f, allowed));
    }else{
        if(f!=~U(0)) throw runtime_error("rank intervals require a universal pivot");
        for(auto [lo,hi]:rank_intervals){
            U m=closed(lo,o);
            if(!(m&~hi))c.domains.push_back(domain(o,m,hi));
        }
    }
    return c;
}
U negative(Counter &c, Vec y) {
    Oracle s(y);
    for(auto &d:c.domains){
        U f=s.find(d,d.Umax);
        if(f)return f;
    }
    return 0;
}
bool valid(U f, const Counter &c) {
    if ((f & c.p) != f && (f & c.p) != c.p)
        return false;
    for (U t = f; t; t &= t - 1)
        if (c.ord[low(t)] & ~f)
            return false;
    return true;
}
void addorder(Order &o, int a, int b) {
    o[a] |= bit(b);
    o = prepare(o, 1);
}
ostream *cert = nullptr;
void visit(U pivot, const Order &ord, vector<Row> rows) {
    tree++;
    if (!(tree%10000)) cerr << "nodes " << tree << " cuts " << cuts << endl;
    Counter c = problem(pivot, ord);
    int a = 0, b = 0;
    rows.erase(remove_if(rows.begin(), rows.end(), [&](Row r) { return !valid(r.f, c); }),
               rows.end());
    Vec y = ones;
    for (;;) {
        U f = 0;
        Wide least = 0;
        for (auto r : rows) {
            auto s = dot(r.m, y);
            if (s < least) {
                least = s;
                f = r.f;
            }
        }
        if (!f) {
            f = negative(c, y);
            if (!f) {
                if (cert) {
                    *cert << "y";
                    for (int v : y)
                        *cert << " " << v;
                    *cert << "\n";
                }
                leaves++;
                return;
            }
            rows.push_back({f, margins(f)});
        }
        auto s = solve(rows);
        if (s.active.empty()) {
            y = s.y;
            continue;
        }
        int best = -1;
        for (U h : s.active)
            for (U g : s.active)
                if (h < g) {
                    for (U aa = h & ~g; aa; aa &= aa - 1)
                        for (U bb = g & ~h; bb; bb &= bb - 1) {
                            int x = low(aa), z = low(bb), l = 0, r = 0;
                            for (auto row : rows) {
                                bool ix = row.f & bit(x), iz = row.f & bit(z);
                                l += ix && !iz;
                                r += iz && !ix;
                            }
                            int merit = 100 * l * r + 8 * (l + r) - pop(x) - pop(z);
                            if (merit > best) {
                                best = merit;
                                a = x;
                                b = z;
                            }
                        }
                }
        if (best < 0) {
            cerr << "VIOLATING CHAIN";
            for (U g : s.active)
                cerr << " " << uint64_t(g >> 64) << "," << uint64_t(g);
            cerr << endl;
            throw runtime_error("witness");
        }
        if (cert)
            *cert << "s " << a << " " << b << "\n";
        break;
    }
    for (int side = 0; side < 2; side++) {
        Order child = ord;
        addorder(child, a, b);
        visit(pivot, child, rows);
        swap(a, b);
    }
}

int main(int argc,char** argv){
    rank_domains = argc >= 2 && string(argv[argc-1]) == "--rank-domains";
    bool ranks=rank_domains || (argc>=2 && string(argv[argc-1])=="--ranks");
    if(ranks){argc--;approximate_ray=true;}
    if(argc==3 && string(argv[2])=="--no-singletons"){
        for(int i=0;i<7;i++)allowed&=~bit(1<<i);
    }else if(argc==4){
        numerator=stoi(argv[2]);denominator=stoi(argv[3]);
        if(numerator<1||2*numerator>denominator||denominator>1000)return 1;
    }else if(argc!=2)return 1;
    for(int i=0;i<7;i++)for(int s=0;s<128;s++)if(s&(1<<i))by_coord[i]|=bit(s);
    ofstream file(argv[1]); if(!file) return 1;
    cert=&file;
    uint64_t high, lowpart;
    int a;
    while(cin>>high>>lowpart>>a){
        if(a<1||a>127) return 1;
        U p=(U(high)<<64)|lowpart;
        if((p&1)||!(p&bit(a))) return 1;
        *cert<<"p "<<high<<" "<<lowpart<<" "<<a;
        Order o;
        for(int s=0;s<128;s++) o[s]=one|bit(s)|bit(a);
        if(ranks){
            array<int,8> r{};
            for(int j=1;j<=6;j++){
                if(!(cin>>r[j])||r[j]<1||r[j]>=128||pop(r[j])!=j)return 1;
                *cert<<" "<<r[j];
            }
            r[7]=127;
            if(rank_domains){
                rank_intervals.clear();
                array<U,8> layer{};
                for(int s=1;s<128;s++)layer[pop(s)]|=bit(s);
                for(int mask=1;mask<128;mask++){
                    if(!(mask&(1<<(pop(a)-1))))continue;
                    U lo=1,hi=1;
                    for(int j=1;j<=7;j++)if(mask&(1<<(j-1))){
                        lo|=bit(r[j]);hi|=layer[j];
                    }
                    rank_intervals.emplace_back(lo,hi);
                }
            }
            for(int s=1;s<128;s++)o[s]|=bit(r[pop(s)]);
            for(int i=0;i<7;i++)for(int j=0;j<i;j++){
                bool same=true;
                for(int q:r)if(((q>>i)^(q>>j))&1)same=false;
                if(same)o[1<<i]|=bit(1<<j);
            }
        }
        *cert<<"\n";
        o=prepare(o,1);
        visit(p|one,o,{});
        file.flush();

    }
    if(!cin.eof()) return 1;
    cout<<"nodes "<<tree<<" leaves "<<leaves<<" cuts "<<cuts<<" oracle_calls "<<oraclenodes<<"\n";
}
