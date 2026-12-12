// Exhaust residual implication orders inside one dyadic size interval up to 127.
// Dependencies are the eight-point theorem and the Karpas half-cube bound.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <vector>
using Rows=std::bitset<512>;
using std::vector;
constexpr int n=9,U=512;
Rows ones[n],even;
Rows below[U],triples;
bool pure, tight, transferOnly, enhanced;
int tieOffset=0;
Rows lowRank[10];
Rows flip(const Rows& f,int i){int b=1<<i;return ((f&~ones[i])<<b)|((f&ones[i])>>b);}
int lo,hi,shard,modulus,slope=8,intercept=128;
long long limit, visited, orders=0,survive=0,finished=0,total=0,projections=0,headPrunes=0,pricePrunes=0;
int pc(int x){return __builtin_popcount((unsigned)x);}
int C(const Rows& f){
    int c=0;
    for(int i=0;i<n;i++)c+=(f&ones[i]).count()+(f&(f>>(1<<i))&~ones[i]).count();
    return c;
}
#include "tight_projection.hpp"
struct Choice{int x,w;};
bool search(const vector<int>& must,Rows fixed,Rows allowed,const vector<int>& cells){
    if(++visited>limit)return false;
    if(pure){
        Rows possible=allowed&triples,implied;
        int availableCore[U]={};
        for(int x=0;x<U;x++)if(possible[x])availableCore[x]=x;
        for(int b=1;b<U;b*=2)for(int x=0;x<U;x++)if(x&b)availableCore[x]|=availableCore[x-b];
        for(int x=0;x<U;x++)if(availableCore[x]!=x)allowed.reset(x);
        if((fixed&~allowed).any())return true;
        for(int x:must)if(pc(x)>3){
            Rows generators=possible&below[x];
            for(int v=x;v;v&=v-1){
                Rows options=generators&ones[__builtin_ctz(v)];
                if(options.count()==1)implied|=options;
            }
        }
        implied&=~fixed;
        if(implied.any()){
            Rows more=fixed;vector<int> next=must;
            for(int g=0;g<U;g++)if(implied[g]){
                int length=next.size();
                for(int j=0;j<length;j++){int a=next[j]|g;if(!more[a]){more.set(a);next.push_back(a);}}
            }
            if((more&~allowed).any())return true;
            return search(next,more,allowed,cells);
        }
    }
    int size=must.size();
    if(size>hi)return true;
    int cost=C(fixed);
    if(size>=lo && cost<slope*size-intercept){
        std::cerr<<"VIOLATION "<<fixed<<"\n";std::exit(2);
    }
    if(size==hi)return true;
    if(enhanced){
        // Descending order also propagates exclusions from larger implied rows.
        for(int x=U-1;x>0;x--)if(allowed[x]&&!fixed[x]){
            Rows more;
            for(int a:must){
                int y=x|a;
                if(!allowed[y]){allowed.reset(x);break;}
                if(2*size>hi && !fixed[y])more.set(y);
            }
            if(size+int(more.count())>hi)allowed.reset(x);
        }
        if(int(allowed.count())<lo)return true;
    }
    // The actual lower-to-upper head in direction i must evade every forced i-row.
    Rows forbidden[n],heads[n],all_heads;
    for(int i=0;i<n;i++){
        Rows up=fixed&ones[i];
        for(int j=0;j<n;j++)if(j!=i)up|=(up&~ones[j])<<(1<<j);
        forbidden[i]=up;
        heads[i]=((allowed&~ones[i])<<(1<<i))&~up;
        all_heads|=heads[i];
    }
    if((int)all_heads.count()<=intercept+(n-slope)*std::max(lo,size)){++headPrunes;return true;}
    // Add vertices of one parity to the coloured shadow. Each new vertex
    // joins only neighbours of a single colour present in that vertex.
    if(slope==8){
        Rows seenColour,multi,wrong,adjacent[n];
        for(int i=0;i<n;i++){
            Rows adj;
            for(int j=0;j<n;j++)adj|=flip(heads[i],j);
            adjacent[i]=adj;multi|=seenColour&adj;seenColour|=adj;wrong|=adj&~ones[i];
        }
        Rows safe=~(all_heads|multi|wrong);
        int quota=128+tieOffset-std::max(lo,size);
        if((int)(safe&even).count()>=quota || (int)(safe&~even).count()>=quota){
            ++headPrunes;return true;
        }
        for(int i=0;i<n;i++){
            Rows same=ones[i]&~all_heads&~multi&(~seenColour|adjacent[i]);
            int extra=same.count();
            if(extra>=quota){++headPrunes;return true;}
        }
        // Replace the entire low-rank part of the shadow by one parity
        // of a ball. Rank r+1 and above cannot touch ranks below r.
        for(int r=2;r<=n;r++){
            Rows inside=lowRank[r-1];
            int remove=(all_heads&lowRank[r]).count();
            // Safe high vertices of the chosen parity can be added simultaneously.
            for(Rows parity:{even,~even}){
                int gain=(inside&parity).count()+(safe&parity&~lowRank[r-1]).count()-remove;
                if(gain>=quota){++headPrunes;return true;}
            }
        }
        // Bit-sliced counts of possible upward horizontal heads per upper endpoint.
        Rows one,two,four,eight;
        for(int i=0;i<n;i++){
            Rows v=heads[i]>>(1<<i),c1=one&v,c2=two&c1,c3=four&c2;
            one^=v;two^=c1;four^=c2;eight^=c3;
        }
        Rows positive=eight|four|(two&one);
        for(int i=0;i<n;i++){
            int b=1<<i;
            Rows upper=ones[i]&((allowed&~ones[i])<<b)&allowed;
            Rows forced=((fixed&~ones[i])<<b)&fixed;
            Rows charge=(upper&positive)|forced;
            int excess=int((charge&one).count()+2*(charge&two).count()+4*(charge&four).count()+8*(charge&eight).count())-2*int(charge.count());
            if(excess<=-tieOffset){++projections;return true;}
        }
    }
    if(tight && (tight_projection(must,fixed,allowed,heads,forbidden) || (!transferOnly && direct_head_bound(must,fixed,allowed,heads)))){++projections;return true;}
    vector<Choice> choices;
    for(int x=1;x<U;x++)if(allowed[x]&&!fixed[x]){
        bool valid=true;
        for(int a:must)if(!allowed[x|a]){valid=false;break;}
        if(!valid){allowed.reset(x);continue;}
        int w=pc(x);
        for(int i=0;i<n;i++){
            int b=1<<i,y=x^b;
            w+=fixed[y] || (!(x&b) && forbidden[i][y]);
        }
        choices.push_back({x,w});
    }
    std::sort(choices.begin(),choices.end(),[](auto a,auto b){return a.w!=b.w?a.w<b.w:a.x>b.x;});
    int price=cost;bool live=false;
    for(int k=1;k<=(int)choices.size() && k+size<=hi;k++){
        price+=choices[k-1].w;
        if(k+size>=lo && price<slope*(size+k)-intercept){live=true;break;}
    }
    if(!live){++pricePrunes;return true;}
    int net[U]={};
    for(auto c:choices)net[c.x]=c.w-slope;
    for(auto c:choices)if(net[c.x]<0){
        for(int a:must){
            int y=c.x|a,amount=std::min(-net[c.x],std::max(0,net[y]));
            net[c.x]+=amount;net[y]-=amount;if(!net[c.x])break;
        }
    }
    int lower=cost-slope*size;
    for(auto c:choices)lower+=std::min(0,net[c.x]);
    if(lower>=-intercept){++pricePrunes;return true;}
    int pivot=choices.front().x;
    if(pure){
        auto it=std::find_if(choices.begin(),choices.end(),[](Choice c){return pc(c.x)==3;});
        if(it==choices.end())return true;
        pivot=it->x;
    }
    vector<int> next=must, refined;
    Rows more=fixed;
    for(int a:must){
        int y=a|pivot;
        if(!more[y]){more.set(y);next.push_back(y);}
    }
    for(int cell:cells){
        if(cell&pivot)refined.push_back(cell&pivot);
        if(cell&~pivot)refined.push_back(cell&~pivot);
    }
    if((more&~allowed).none()&&!search(next,more,allowed,refined))return false;
    for(auto c:choices){
        bool same=true;
        for(int cell:cells)if(pc(c.x&cell)!=pc(pivot&cell)){same=false;break;}
        if(same)allowed.reset(c.x);
    }
    return search(must,fixed,allowed,cells);
}
int main(int argc,char**argv){
    if(argc!=6 && argc!=7)return 1;
    pure=argc==7 && std::string(argv[6])=="pure3";
    bool noPairs=pure || (argc==7 && (std::string(argv[6])=="nopairs" || std::string(argv[6])=="no2tight"));
    lo=std::stoi(argv[1]);hi=std::stoi(argv[2]);shard=std::stoi(argv[3]);modulus=std::stoi(argv[4]);limit=std::stoll(argv[5]);
    transferOnly=argc==7 && std::string(argv[6])=="transfer";
    enhanced=argc==7 && (std::string(argv[6])=="enhanced" || std::string(argv[6])=="tieplus");
    tieOffset=argc==7 && (std::string(argv[6])=="tie" || std::string(argv[6])=="tieplus");
    tight=tieOffset || enhanced || transferOnly || (argc==7 && (std::string(argv[6])=="tight" || std::string(argv[6])=="no2tight"));
    if(argc==7 && !noPairs && !tight)return 1;
    if(lo<1||hi>127||hi<lo||shard<0||shard>=modulus||limit<1)return 1;
    int k=31-__builtin_clz((unsigned)lo);
    slope=k+2;intercept=2<<k;
    if(hi>=intercept || (tieOffset && slope!=8))return 1;
    intercept-=tieOffset;
    for(int x=0;x<U;x++)for(int i=0;i<n;i++)if(x>>i&1)ones[i].set(x);
    for(int x=0;x<U;x++)if(pc(x)%2==0)even.set(x);
    for(int k=0;k<=n;k++)for(int x=0;x<U;x++)if(pc(x)<=k)lowRank[k].set(x);
    if(pure)for(int x=0;x<U;x++){
        if(pc(x)==3)triples.set(x);
        for(int a=x;;a=(a-1)&x){below[x].set(a);if(!a)break;}
    }
    std::array<int,n>d;
    int index=-1;
    while(std::cin>>d[0]){
        for(int i=1;i<n;i++)if(!(std::cin>>d[i]))return 1;
        if(++index%modulus!=shard)continue;
        ++orders;
        Rows allowed,fixed;std::array<int,n> avoid{};
        for(int x=0;x<U;x++){
            bool ideal=true;
            for(int i=0;i<n;i++)if((x>>i&1)&&(d[i]&~x))ideal=false;
            if(ideal){
                if(pc(x)!=1 && (!noPairs || pc(x)!=2))allowed.set(x);
                for(int i=0;i<n;i++)if(!(x>>i&1))avoid[i]|=x;
            }
        }
        vector<int> must{0};fixed.set(0);
        for(int i=0;i<n;i++)for(int g:{avoid[i],avoid[i]|(1<<i)}){
            int len=must.size();
            for(int j=0;j<len;j++){int y=g|must[j];if(!fixed[y]){fixed.set(y);must.push_back(y);}}
        }
        if((fixed&~allowed).any()||(int)must.size()>hi||(int)allowed.count()<lo)continue;
        ++survive;visited=0;
        vector<int> cells;
        for(int i=0;i<n;i++){
            bool found=false;
            for(int &cell:cells){
                int j=__builtin_ctz(cell);bool same=d[i]==d[j];
                for(int v:d)if(((v>>i)^(v>>j))&1)same=false;
                if(same){cell|=1<<i;found=true;break;}
            }
            if(!found)cells.push_back(1<<i);
        }
        if(search(must,fixed,allowed,cells))++finished;
        else std::cerr<<"unfinished "<<index<<"\n";
        total+=visited;
    }
    std::cout<<lo<<" "<<hi<<" "<<shard<<" "<<modulus<<" "<<orders<<" "<<survive<<" "<<survive-finished<<" "<<total<<" "<<headPrunes<<" "<<projections<<" "<<pricePrunes<<"\n";
    return 0;
}
