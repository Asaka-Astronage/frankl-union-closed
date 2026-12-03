#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
using Mask=std::uint32_t;
struct Census {
    int n,top;
    std::array<Mask,5> columns{};
    std::array<int,5> num{},den{},eq{},inum{},iden{};
    long long inter=0;
    long long all=0,sep=0;
    explicit Census(int dim):n(dim),top((1<<n)-1){
        num.fill(1);den.fill(1);inum.fill(1);iden.fill(1);
        for(int i=0;i<n;++i)for(int x=0;x<=top;++x)
            if(x&(1<<i))columns[i]|=Mask(1)<<x;
    }
    void visit(Mask f){
        ++all;
        bool intersects=true;
        for(Mask s=f;s&&intersects;s&=s-1){
            int x=__builtin_ctz(s),other=top^x;
            for(int y=other;;y=(y-1)&other){
                if(f&(Mask(1)<<y)){intersects=false;break;}
                if(y==0)break;
            }
        }
        if(intersects){
            ++inter;
            std::array<int,5> occ{};
            for(int i=0;i<n;++i)occ[i]=__builtin_popcount(f&columns[i]);
            std::sort(occ.begin(),occ.begin()+n,std::greater<int>());
            int m=__builtin_popcount(f);
            for(int k=2;k<=n;++k){
                int i=k-1;
                if(occ[i]*iden[i]<inum[i]*m){
                    int g=std::gcd(occ[i],m);inum[i]=occ[i]/g;iden[i]=m/g;
                }
                if(k>=3){
                    int cmp=occ[i]*((1<<(k-2))+1)-m;
                    assert(cmp>=0);
                    if(cmp==0)assert(occ[i]==1);
                }
            }
        }
        std::array<int,5> d{};
        for(int i=0;i<n;++i){
            for(int j=0;j<i;++j)if(!(f&(columns[i]^columns[j])))return;
            d[i]=__builtin_popcount(f&columns[i]);
        }
        ++sep;
        std::sort(d.begin(),d.begin()+n,std::greater<int>());
        int m=__builtin_popcount(f);
        for(int k=2;k<=n;++k){
            int i=k-1;
            if(d[i]*den[i]<num[i]*m){
                int g=std::gcd(d[i],m);num[i]=d[i]/g;den[i]=m/g;eq[i]=0;
            }
            if(d[i]*den[i]==num[i]*m)++eq[i];
            if(k>=3&&k<n){
                int cmp=d[i]*((1<<i)+3)-2*m;
                assert(cmp>=0);
                if(!cmp){
                    assert(n==k+1);
                    bool match=false;
                    for(int b=0;b<=top;++b)if(__builtin_popcount((unsigned)b)==i){
                        Mask expected=0;
                        for(int x=0;x<=top;++x)
                            if((x&b)==b||(x&b)==x)expected|=Mask(1)<<x;
                        if(f==expected)match=true;
                    }
                    assert(match);
                }
            }
        }
    }
    void rec(int x,Mask family,Mask forced){
        if(x==top){visit(family|(Mask(1)<<top));return;}
        if(!(forced&(Mask(1)<<x)))rec(x+1,family,forced);
        Mask next=forced;
        for(Mask rem=family;rem;rem &= rem-1)next |= Mask(1)<<(x|__builtin_ctz(rem));
        rec(x+1,family|(Mask(1)<<x),next);
    }
};
int main(){
    for(int n=2;n<=5;++n){
        Census run(n);run.rec(0,0,0);
        std::cout<<"n="<<n<<" full-support="<<run.all<<" separating="<<run.sep;
        for(int k=2;k<=n;++k)
            std::cout<<" rank"<<k<<"="<<run.num[k-1]<<"/"<<run.den[k-1]<<" ("<<run.eq[k-1]<<")";
        std::cout<<" intersecting="<<run.inter;
        for(int k=2;k<=n;++k)std::cout<<" i"<<k<<"="<<run.inum[k-1]<<"/"<<run.iden[k-1];
        std::cout<<"\n";
    }
}
