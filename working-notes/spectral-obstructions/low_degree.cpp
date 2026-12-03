// Enumerate every full-essential, union-closed truth set of degree <= d,
// up to coordinate permutations. Glue two (possibly empty) coordinate slices.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using Poly = std::vector<int>; // sorted masks of ANF monomials
using Truth = std::bitset<512>;
using Key = std::pair<uint64_t,uint64_t>;
int weight(int x) {return __builtin_popcount((unsigned)x);}
struct Renaming {
    std::array<short,256> mask{};
    std::vector<int> order;
    explicit Renaming(const std::vector<int>& p):order(p) {
        for(int x=1;x<(1<<(int)p.size());x++)
            mask[x]=mask[x&(x-1)] | (1<<p[__builtin_ctz((unsigned)x)]);
    }
};
// Sort by invariant (incidences by monomial size), then minimize over ties.
Poly canonical(const Poly& p,int n) {
    std::vector<int> order(n),signature(n,0);
    for(int m:p) for(int i=0;i<n;i++) if(m&(1<<i))
        signature[i]+=1<<(7*(weight(m)-1)); // all counters < 128
    std::iota(order.begin(),order.end(),0);
    std::stable_sort(order.begin(),order.end(),[&](int a,int b){return signature[a]<signature[b];});
    std::vector<std::pair<int,int>> groups;
    for(int i=0;i<n;) {
        int j=i+1;
        while(j<n && signature[order[j]]==signature[order[i]]) j++;
        if(j-i>1) groups.emplace_back(i,j);
        i=j;
    }
    Poly best;
    do {
        int target[9]={};
        for(int i=0;i<n;i++) target[order[i]]=1<<i;
        Poly candidate;
        for(int m:p) {
            int u=0;
            for(int b=m;b;b&=b-1) u|=target[__builtin_ctz((unsigned)b)];
            candidate.push_back(u);
        }
        std::sort(candidate.begin(),candidate.end());
        if(best.empty() || candidate<best) best.swap(candidate);
        bool advance=false;
        for(auto g:groups)
            if(std::next_permutation(order.begin()+g.first,order.begin()+g.second)){advance=true;break;}
        if(!advance) break;
    } while(true);
    return best;
}
struct Slice {
    Poly p;
    Truth rows, stabilizer;
    Slice(const Poly& polynomial,int n):p(polynomial) {
        int N=1<<n;
        for(int x=0;x<N;x++) {
            bool value=false;
            for(int m:p) if((m&x)==m) value=!value;
            rows[x]=value;
        }
        for(int a=0;a<N;a++) {
            bool stable=true;
            for(int x=0;x<N;x++) if(rows[x] && !rows[x|a]) {stable=false;break;}
            stabilizer[a]=stable;
        }
        assert((rows & ~stabilizer).none());
    }
};
void glue(const Slice& lower,const Slice& upper,int n,std::set<Poly>& out) {
    if(lower.p==upper.p || (lower.rows & ~upper.stabilizer).any()) return;
    Poly diff;
    std::set_symmetric_difference(lower.p.begin(),lower.p.end(),upper.p.begin(),upper.p.end(),
                                  std::back_inserter(diff));
    Poly p=lower.p;
    for(int m:diff) p.push_back(m|(1<<n));
    out.insert(canonical(p,n+1));
}
void classify(int d) {
    std::array<std::set<Poly>,10> reps;
    reps[0]={{},{0}};
    for(int n=0;n<=8 && !reps[n].empty();n++) {
        int id[256]={},count[2]={};
        for(int m=0;m<(1<<n);m++) if(weight(m)<=d)
            id[m]=count[weight(m)==d]++;
        assert(count[0]<=64 && count[1]<=64);
        auto key=[&](const Poly& p) {
            Key k{};
            for(int m:p) (weight(m)==d?k.first:k.second)|=UINT64_C(1)<<id[m];
            return k;
        };
        std::map<uint64_t,std::vector<Slice>> anchors;
        for(const Poly& p:reps[n]) anchors[key(p).first].emplace_back(p,n);
        std::vector<Renaming> renamings;
        std::vector<int> order(n);
        std::iota(order.begin(),order.end(),0);
        do {renamings.emplace_back(order);} while(std::next_permutation(order.begin(),order.end()));
        long long pairs=0;
        for(int e=0;e<=n;e++) for(const Poly& rep:reps[e]) {
            std::set<Key> seen;
            Poly top;
            for(int m:rep) if(weight(m)==d) top.push_back(m);
            for(const auto& r:renamings) {
                // Permutations on the unused inputs give identical embeddings.
                if(!std::is_sorted(r.order.begin()+e,r.order.end())) continue;
                uint64_t h=0;
                for(int m:top) h|=UINT64_C(1)<<id[r.mask[m]];
                auto it=anchors.find(h);
                if(it==anchors.end()) continue;
                Poly p;
                for(int m:rep) p.push_back(r.mask[m]);
                if(!seen.insert(key(p)).second) continue;
                std::sort(p.begin(),p.end());
                Slice partner(p,n);
                for(const Slice& anchor:it->second) {
                    pairs++;
                    glue(anchor,partner,n,reps[n+1]);
                    glue(partner,anchor,n,reps[n+1]);
                }
            }
        }
        printf("degree<=%d essential=%d orbits=%zu anchor_partner_pairs=%lld\n",
               d,n+1,reps[n+1].size(),pairs);
        int monotone=0, max_scaled_weight=0;
        long labelled=0;
        for(const Poly& p:reps[n+1]) {
            Slice slice(p,n+1);
            int support=0, highest_frequency=0;
            for(int i=0;i<=n;i++) {
                int freq=0;
                for(int x=0;x<(1<<(n+1));x++) if(slice.rows[x] && (x&(1<<i))) freq++;
                support+=freq>0;
                highest_frequency=std::max(freq,highest_frequency);
            }
            assert(!support || 2*highest_frequency>=(int)slice.rows.count());
            int scaled_weight=0;
            for(int i=0;i<=n;i++) {
                int local=0;
                for(int m:p) if(m&(1<<i)) local=std::max(local,weight(m));
                assert(local>0);
                scaled_weight+=1<<(d-local);
            }
            max_scaled_weight=std::max(max_scaled_weight,scaled_weight);
            if((int)slice.stabilizer.count()==(1<<(n+1))) monotone++;
            if(n+1<=5) {
                std::vector<int> perm(n+1);
                std::iota(perm.begin(),perm.end(),0);
                std::set<Poly> orbit;
                do {
                    Renaming r(perm);
                    Poly copy;
                    for(int m:p) copy.push_back(r.mask[m]);
                    std::sort(copy.begin(),copy.end());
                    orbit.insert(copy);
                } while(std::next_permutation(perm.begin(),perm.end()));
                labelled+=orbit.size();
            }
        }
        printf("  increasing_orbits %d max_weight_times_2^d %d",monotone,max_scaled_weight);
        if(n+1<=5) printf(" labelled_on_essential_cube %ld",labelled);
        putchar('\n');
        fflush(stdout);
    }
}
int main() {classify(2);classify(3);}
