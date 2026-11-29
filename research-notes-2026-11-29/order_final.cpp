// Enumerate join-semilattices in the order of a descending linear extension.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <vector>
#include <unordered_map>
#include <string>
#include <numeric>
#include <cstring>
using Mask = uint32_t;
using namespace std;
int bound;
uint64_t nodes[32], impossible[32], endings;
Mask path[32];
std::vector<unsigned char> is_principal;
int inside[32];
int first(Mask a){return __builtin_ctz(a);}
// A cache hit must exhibit an actual isomorphism of the labelled-by-status posets.
// Hashes only index candidates. Paths and upsets are verified explicitly.
struct Graph {
    int k;
    std::array<uint32_t,16> up{}, down{}, color{};
    Mask active;
    explicit Graph(int m,Mask a):k(m),active(a){
        for(int i=0;i<k;++i){up[i]=path[i];for(Mask b=up[i];b;b&=b-1)down[first(b)]|=1u<<i;}
        for(int i=0;i<k;++i)color[i]=__builtin_popcount(up[i])*256+__builtin_popcount(down[i])*2+((a>>i)&1);
        for(int run=0;run<2;++run){
            auto old=color;
            for(int i=0;i<k;++i){
                uint32_t x=old[i]*362437u+812181u;
                for(Mask b=up[i];b;b&=b-1)x+=(old[first(b)]*old[first(b)]+11)*137u;
                for(Mask b=down[i];b;b&=b-1)x^=(old[first(b)]*31337u+12345u)*101u;
                color[i]=x;
            }
        }
    }
    bool extend(const Graph &o, Mask unmapped, Mask available, const std::array<Mask,16>&opts)const{
        if(!unmapped)return true;
        int u=-1,best=99;
        for(Mask v=unmapped;v;v&=v-1){int i=first(v),n=__builtin_popcount(opts[i]&available);if(n<best){best=n;u=i;}}
        if(!best)return false;
        Mask rem=unmapped^(1u<<u);
        for(Mask v=opts[u]&available;v;v&=v-1){
            int j=first(v);auto next=opts;
            for(Mask b=rem;b;b&=b-1){int i=first(b);
                if(up[u]>>i&1)next[i]&=o.up[j];
                else if(down[u]>>i&1)next[i]&=o.down[j];
                else next[i]&=~(o.up[j]|o.down[j]);
            }
            if(extend(o,rem,available^(1u<<j),next))return true;
        }
        return false;
    }
    bool iso(const Graph&o)const{
        std::array<Mask,16> opts{};
        for(int i=0;i<k;++i)for(int j=0;j<k;++j)
            if(color[i]==o.color[j]&&((active>>i)^(o.active>>j))%2==0)opts[i]|=1u<<j;
        return extend(o,(1u<<k)-1,(1u<<k)-1,opts);
    }
    uint64_t hash()const{auto c=color;std::sort(c.begin(),c.begin()+k);uint64_t h=k;
        for(int i=0;i<k;++i)h=(h^c[i])*1099511628211ull;return h;}
};
std::unordered_multimap<uint64_t,Graph> memo[16];
uint64_t hits[32];
bool seen(int k,Mask active){
    if(k<5||k>13||k%2==1&&k!=11&&k!=13)return false;
    Graph g(k,active);auto h=g.hash();auto &tab=memo[k];auto range=tab.equal_range(h);
    for(auto it=range.first;it!=range.second;++it)if(g.iso(it->second)){++hits[k];return true;}
    if(tab.size()<(k==12?6500000:3000000))tab.emplace(h,g);
    return false;
}
void visit(int k,Mask active,const vector<Mask>& next){
    ++nodes[k];
    int left=bound-k;
    for(Mask a=active;a;a&=a-1)
        if(2*(inside[first(a)]+left)<=bound){++impossible[k];return;}
    // All irreducibles of a successful extension already occur once fewer
    // than half the rows remain. Their principal ideals separate the rows.
    if(left && k+1>=bound/2){
        auto feasible=[&](Mask required,bool old_only,int extra){
            int count=0, choices[32]{};
            for(Mask u:next){
                if((u&required)!=required || (old_only&&is_principal[u]))continue;
                ++count;for(Mask a=active&u;a;a&=a-1)++choices[first(a)];
            }
            if(count+extra<left)return false;
            for(Mask a=active;a;a&=a-1){
                int i=first(a);
                if(2*inside[i]+choices[i]+extra<=k)return false;
            }
            return true;
        };
        bool old=feasible(0,true,0);
        if(!old && 2*left<=bound)return;
        if(!old && 2*(left-1)<=bound){
            // At the next (last eligible) insertion the unique new
            // irreducible must have every later row below it.
            bool ok=false;
            for(Mask u:next)if(is_principal[u]&&feasible(u,false,0)){ok=true;break;}
            if(!ok)return;
        }
        if(!old && 2*(left-2)<=bound && 2*(left-1)>bound){
            // At most two new irreducibles. At positions p>k each has
            // <=bound-p-k among the remaining rows outside its downset.
            int extras=0;for(int p=k+1;2*p-1<=bound;++p)extras+=bound-p-k;
            if(!feasible(0,false,extras))return;
        }
    }
    if(seen(k,active))return;
    if(k==bound){
        ++endings;
        printf("order obstruction of length %d:",k);
        for(int i=0;i<k;++i)printf(" %x",path[i]);
        printf("\n"); exit(1);
    }
    Mask newbit=1u<<k;
    for(Mask u:next){
        Mask pending=active;
        if(is_principal[u]){
            if(2*(1+left-1)<=bound) continue;
            pending|=newbit;
        }
        path[k]=u|newbit;
        inside[k]=1;
        for(Mask a=active&u;a;a&=a-1){
            int i=first(a);
            if(2*++inside[i]>k+1) pending&=~(1u<<i);
        }
        // A new compulsory column is not deficient at its insertion (k>=1).
        vector<Mask> options;
        for(Mask v:next){
            if(is_principal[u&v])options.push_back(v);
            if((v&u)==u)options.push_back(v|newbit);
        }
        is_principal[path[k]]=1;
        visit(k+1,pending,options);
        is_principal[path[k]]=0;
        for(Mask a=active&u;a;a&=a-1)--inside[first(a)];
    }
}
int main(int argc,char**argv){
    if(argc!=2 || (bound=atoi(argv[1]))<2 || bound>27)return 2;
    is_principal.resize(1u<<bound);
    path[0]=1;is_principal[1]=1;
    visit(1,0,{1});
    printf("bound=%d complete_obstructions=%llu visited=",bound,(unsigned long long)endings);
    for(int i=1;i<=bound;++i)printf("%s%llu",i==1?"":",",(unsigned long long)nodes[i]);
    puts("");return 0;
}
