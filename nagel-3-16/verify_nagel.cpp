// Independent enumeration of all inclusion-maximal cliques of intersecting rows.
// The pivoted Bron--Kerbosch recursion does not assume the half bound.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using Mask=std::uint32_t;
int count(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
Mask bit(int i){return Mask(1)<<i;}
struct Enumeration{
    int top;
    std::array<Mask,32> adj{};
    long long families=0,maximal=0,equal=0,boolean_count=0;
    int largest=0;
    explicit Enumeration(int n):top((1<<n)-1){
        for(int x=1;x<=top;x++)for(int y=1;y<=top;y++)
            if(x!=y&&(x&y))adj[x]|=bit(y);
    }
    void cliques(Mask possible,Mask excluded,int chosen,int size){
        Mask both=possible|excluded;
        if(!both){
            if(chosen>largest)largest=chosen;
            ++maximal;equal+=(2*chosen==size);assert(2*chosen>=size);return;
        }
        // Any maximal extension either uses the pivot or a non-neighbour.
        Mask choices=possible&~adj[first(both)];
        while(choices){
            int v=first(choices);Mask b=bit(v);
            cliques(possible&adj[v],excluded&adj[v],chosen+1,size);
            possible &= ~b;excluded |= b;choices &= ~b;
        }
    }
    void families_from(int x,Mask f,Mask forced){
        if(x==top){
            f|=bit(top);++families;
            largest=0;
            cliques(f&~Mask(1),0,0,count(f));
            bool algebra=true;
            for(Mask rows=f;rows;rows&=rows-1)
                if(!(f&bit(top^first(rows)))){algebra=false;break;}
            assert((2*largest==count(f))==algebra);boolean_count+=algebra;
            return;
        }
        if(!(forced&bit(x)))families_from(x+1,f,forced);
        for(Mask s=f;s;s&=s-1)forced|=bit(x|first(s));
        families_from(x+1,f|bit(x),forced);
    }
};
int main(){
    for(int n=1;n<=5;++n){
        Enumeration e(n);e.families_from(0,0,0);
        std::cout<<n<<" points: "<<e.families<<" families, "<<e.maximal
                 <<" maximal subfamilies, "<<e.equal<<" exact halves, "<<e.boolean_count<<" families with maximum exactly half\n";
    }
}
