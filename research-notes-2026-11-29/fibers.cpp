// Exact decomposition into sixteen three-coordinate fibers.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using B=__uint128_t;
int pop(B a){return __builtin_popcountll(uint64_t(a))+__builtin_popcountll(uint64_t(a>>64));}
int first(B a){return uint64_t(a)?__builtin_ctzll(uint64_t(a)):64+__builtin_ctzll(uint64_t(a>>64));}
B unit(int i){return B(1)<<i;}
int bits(int a){return __builtin_popcount(a);}
vector<int> pats;
B all,contains[256],omits[256],act[128],rev[128],match[256][256];int join8[256][256],t[7];
struct W{int target,mask; vector<pair<int,B>> bucket[16];};vector<W> weights;
using Dom=array<B,16>;
uint64_t nodes=0, cap=0;
bool open_case=false;
void init(){
    for(int a=0;a<256;++a)for(int b=0;b<256;++b){int v=0;
        for(int i=0;i<8;++i)if(a>>i&1)for(int j=0;j<8;++j)if(b>>j&1)v|=1<<(i|j);join8[a][b]=v;}
    for(int a=0;a<256;++a)if(join8[a][a]==a)pats.push_back(a);
    all=(unit(pats.size())-1);
    for(int i=0;i<(int)pats.size();++i)for(int a=0;a<256;++a){
        if((pats[i]&a)==a)contains[a]|=unit(i);
        if(!(pats[i]&a))omits[a]|=unit(i);
    }
    for(int i=0;i<(int)pats.size();++i)for(int j=0;j<(int)pats.size();++j)
        if(!(join8[pats[i]][pats[j]]&~pats[j])){act[i]|=unit(j);rev[j]|=unit(i);}
}
int minpat[256], up8[256]; bool step=false, height=false;
struct CacheEntry { vector<pair<int,B>> b; };
unordered_map<uint64_t,CacheEntry> cache;
vector<pair<int,B>>& dynamic_bucket(int mask,int y,int lower,int upper) {
    uint64_t key=(((uint64_t(mask)*16+y)*256+lower)*256+upper);
    auto [it,fresh]=cache.try_emplace(key);
    auto& result=it->second.b;
    if(!fresh)return result;
    B levels[113]{};
    for(int p=0;p<(int)pats.size();++p){
        int value=0;
        for(int z=pats[p];z;z&=z-1){
            int x=__builtin_ctz(z),row=(y<<3)|x,c0=0,c1=0;
            for(int i=0;i<7;++i)if(mask>>i&1){
                auto &c=t[i]?c1:c0;c+=(row>>i&1)?-1:1;
            }
            value+=c0;
            if(!(minpat[pats[p]]>>x&1) || (lower>>x&1))value+=c1;
            else if(upper>>x&1)value+=max(0,c1);
        }
        levels[56+value]|=unit(p);
    }
    for(int v=56;v>=-56;--v)if(levels[v+56])result.push_back({v,levels[v+56]});
    return result;
}
void rules(){
    // Every nonempty subset of the seven witness inequalities can be summed.
    for(int card=7;card;--card)for(int mask=1;mask<128;++mask)if(bits(mask)==card){
        W w;w.target=card;w.mask=mask;
        for(int y=0;y<16;++y){B levels[113]{};
            for(int p=0;p<(int)pats.size();++p){
                int v=0;
                for(int z=pats[p];z;z&=z-1){
                    int a=y*8+__builtin_ctz(z);
                    for(int i=0;i<7;++i)if(mask>>i&1&&bits(a)>=t[i])v+=(a>>i&1)?-1:1;
                }
                levels[56+v]|=unit(p);
            }
            for(int v=56;v>=-56;--v)if(levels[56+v])w.bucket[y].push_back({v,levels[56+v]});
        }
        weights.push_back(w);
    }
}
struct HeightContext{
    int lo[16][8]{},hi[16][8]{};
    void compute(const int must[16],const int may[16]){
        int low[16][8]{},high[16][8]{};
        for(int y=0;y<16;++y)for(int x=0;x<8;++x){
            for(int b=y;b;b&=b-1){
                int z=y^(b&-b);
                lo[y][x]=max(lo[y][x],low[z][x]);hi[y][x]=max(hi[y][x],high[z][x]);
            }
            low[y][x]=lo[y][x];high[y][x]=hi[y][x];
            for(int b=x;b;b&=b-1){
                int z=x^(b&-b);
                low[y][x]=max(low[y][x],low[y][z]);high[y][x]=max(high[y][x],high[y][z]);
            }
            low[y][x]+=(must[y]>>x)&1;high[y][x]+=(may[y]>>x)&1;
        }
    }
};
struct HeightData{
    int8_t l[16][128][8]{},h[16][128][8]{};
    void fill(const Dom& d,const HeightContext& q){
        for(int y=0;y<16;++y)for(B opts=d[y];opts;opts&=opts-1){
            int p=first(opts),base=pats[p];int dl[8]{},dh[8]{};
            for(int x=0;x<8;++x){
                dl[x]=q.lo[y][x];dh[x]=q.hi[y][x];
                for(int b=x;b;b&=b-1){
                    int z=x^(b&-b);dl[x]=max(dl[x],dl[z]);dh[x]=max(dh[x],dh[z]);
                }
                l[y][p][x]=dl[x];h[y][p][x]=dh[x];
                if(base>>x&1){++dl[x];++dh[x];}
            }
        }
    }
};
int8_t bestcoef[128][128][8][8];
void height_coefficients(){
    for(int g=1;g<128;++g)for(int a=0;a<128;++a)for(int l=0;l<=7;++l){
        int best=-8;
        for(int h=l;h<=7;++h){
            int sc=0;for(int i=0;i<7;++i)if((g>>i&1)&&t[i]<=h)sc+=(a>>i&1)?-1:1;
            best=max(best,sc);bestcoef[g][a][l][h]=best;
        }
    }
}
bool height_cut(Dom& d,const int must[16],const int may[16]){
    HeightContext q;q.compute(must,may);HeightData hd;hd.fill(d,q);
    int8_t scores[16][128];
    for(const auto &rule:weights){
        int total=0,mx[16];
        for(int y=0;y<16;++y){
            int best=-99;
            for(B z=d[y];z;z&=z-1){
                int p=first(z),v=0;
                for(int pp=pats[p];pp;pp&=pp-1){int x=__builtin_ctz(pp);
                    v+=bestcoef[rule.mask][y*8+x][hd.l[y][p][x]][hd.h[y][p][x]];
                }
                scores[y][p]=v;best=max(best,v);
            }
            mx[y]=best;total+=best;
        }
        if(total<rule.target)return false;
        int slack=total-rule.target;
        for(int y=0;y<16;++y){
            int minv=mx[y]-slack;
            if(minv<=-56)continue;
            for(B z=d[y];z;z&=z-1){int p=first(z);if(scores[y][p]<minv)d[y]&=~unit(p);}
        }
    }
    return true;
}
bool propagate(Dom& d){
    for(;;){
        Dom old=d;
        int must[16]{},may[16]{};
        for(int i=0;i<16;++i){if(!d[i])return false;
            for(int j=0;j<8;++j){
                if(!(d[i]&omits[1<<j]))must[i]|=1<<j;
                if(d[i]&contains[1<<j])may[i]|=1<<j;
            }
        }
        int lower[16]{},upper[16]{};
        if(step)for(int y=0;y<16;++y)for(int z=0;z<y;++z)if((z&y)==z){
            lower[y]|=up8[must[z]];upper[y]|=up8[may[z]];
        }
        for(int i=0;i<16;++i)for(int j=i+1;j<16;++j){
            int k=i|j;
            d[k]&=contains[join8[must[i]][must[j]]];
            // For both directions a candidate's unions with the required rows of its partner must fit.
            d[i]&=match[must[j]][may[k]];
            d[j]&=match[must[i]][may[k]];
            if(k==j){
                if(!(d[i]&(d[i]-1))&&d[i])d[j]&=act[first(d[i])];
                if(!(d[j]&(d[j]-1))&&d[j])d[i]&=rev[first(d[j])];
            }
            if(!d[i]||!d[j]||!d[k])return false;
        }
        if(height){if(!height_cut(d,must,may))return false;}else for(auto &w:weights){
            int total=0;int idx[16];
            for(int i=0;i<16;++i){auto& b=step?dynamic_bucket(w.mask,i,lower[i],upper[i]):w.bucket[i];int k=0;
                while(!(d[i]&b[k].second))++k;idx[i]=k;total+=b[k].first;}
            if(total<w.target)return false;
            int slack=total-w.target;
            for(int i=0;i<16;++i){auto &b=step?dynamic_bucket(w.mask,i,lower[i],upper[i]):w.bucket[i];int k=idx[i],cut=b[k].first-slack;
                if(cut<=b.back().first)continue;
                B allowed=0;for(;k<(int)b.size()&&b[k].first>=cut;++k)allowed|=b[k].second;
                d[i]&=allowed;
            }
        }
        if(old==d)break;
    }
    return true;
}
FILE* proof=nullptr;
bool replay=false;
bool rec(Dom d){
    if(cap&&nodes>=cap){open_case=true;return false;}++nodes;
    int token=replay?fgetc(proof):-1;
    if(replay && (token<0||token>16)){fputs("invalid proof token\n",stderr);exit(3);}
    bool viable=propagate(d);
    if(!viable){
        if(proof && !replay)fputc(0,proof);
        if(replay && token!=0){fputs("incorrect leaf\n",stderr);exit(3);}
        return false;
    }
    int next=-1,vbest=10000;
    for(int i=0;i<16;++i){int v=pop(d[i]);if(v>1&&v+7*bits(i)<vbest){next=i;vbest=v+7*bits(i);}}
    if(replay){
        if(!token || pop(d[token-1])<2){fputs("unproved leaf or invalid split\n",stderr);exit(3);}
        next=token-1;
    }
    if(proof && !replay && next>=0)fputc(next+1,proof);
    if(next==-1){for(int i=0;i<16;++i)printf(" %02x",pats[first(d[i])]);puts("");return true;}
    B opt=d[next];for(B a=opt;a;a&=a-1){d[next]=unit(first(a));if(rec(d))return true;if(open_case)return false;}
    return false;
}
int main(int argc,char**argv){
    if(argc<2)return 2;for(int i=0;i<7;++i)t[i]=argv[1][i]-'0';if(argc>2)cap=strtoull(argv[2],nullptr,10);
    step=argc>3 && argv[3][0]=='o';height=argc>3 && argv[3][0]=='h';if(height)height_coefficients();
    for(int p=0;p<256;++p)for(int x=0;x<8;++x){
        int smaller=0;for(int z=0;z<8;++z)if((z&x)==z&&z!=x)smaller|=1<<z;
        if((p>>x&1)&&!(p&smaller))minpat[p]|=1<<x;
        if(p&(smaller|(1<<x)))up8[p]|=1<<x;
    }
    init();for(int a=0;a<256;++a)for(int b=0;b<256;++b)for(int i=0;i<(int)pats.size();++i)
        if(!(join8[a][pats[i]]&~b))match[a][b]|=unit(i);
    rules();Dom d;d.fill(all);
    d[0]&=(step?omits[1]:contains[1])&omits[(1<<1)|(1<<2)|(1<<4)];d[15]&=contains[128];
    for(int a=1;a<16;a*=2)d[a]&=omits[1];
    // If both members of a present pair lose at the same cut, adding that pair gives a contradiction.
    for(int i=0;i<7;++i)for(int j=0;j<i;++j)if(t[i]==t[j]){
        int a=(1<<i)|(1<<j);d[a/8]&=omits[1<<(a%8)];
    }
    if(argc>5){
        replay=std::string(argv[4])=="read";
        proof=fopen(argv[5],replay?"rb":"wb");
        if(!proof)return 2;
    }
    bool sat=rec(d);
    if(proof){if(replay && fgetc(proof)!=EOF){fputs("extra proof bytes\n",stderr);return 3;}fclose(proof);}
    printf("%s %s %llu\n",argv[1],sat?"SAT":open_case?"OPEN":"UNSAT",(unsigned long long)nodes);
}
