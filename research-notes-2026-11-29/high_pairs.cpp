#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>

#ifndef NPOINT
#define NPOINT 5
#endif
constexpr int n=NPOINT, q=1<<n;
static_assert(n>=2 && n<=5);
using Mask=uint32_t;
using Deg=std::array<int,n>;
constexpr Mask bit(int i){return Mask(1)<<i;}
int pc(Mask x){return std::popcount(x);}
int first(Mask x){return std::countr_zero(x);}
Mask points[n]{};
int cuts[q+1][q+1][q+1];
std::vector<std::array<int,n>> perms;
std::vector<std::array<int,q>> row_perms;
std::vector<Mask> canon;
uint64_t all_a=0,nodes=0,terminal=0,screened=0;

void score_first(Mask A){
    ++all_a;
    if(pc(A)<2)return;
    Deg f;
    for(int i=0;i<n;++i)f[i]=pc(A&points[i]);
    if(!std::is_sorted(f.begin(),f.end()))return;
    for(size_t z=1;z<perms.size();++z){
        bool relevant=true;
        for(int i=0;i<n;++i)if(f[perms[z][i]]!=f[i]){relevant=false;break;}
        if(!relevant)continue;
        Mask other=0;
        for(Mask u=A;u;u&=u-1)other|=bit(row_perms[z][first(u)]);
        if(other<A)return;
    }
    canon.push_back(A);
}
void generate_first(int top,Mask A){
    score_first(A);
    for(int z=top;z>=0;--z){
        bool closed=true;
        for(Mask u=A;u;u&=u-1)if(!(A&bit(z|first(u)))) {closed=false;break;}
        if(closed)generate_first(z-1,A|bit(z));
    }
}

struct Search {
    Mask A;
    int a;
    Deg af{};
    std::array<Mask,q> images{};
    // An upper bound on the number of rows still available at this node.
    // Each remaining row must be strictly below topB and have a small image.
    std::array<Mask,q> below{};
    explicit Search(Mask family):A(family),a(pc(A)){
        for(int i=0;i<n;++i)af[i]=pc(A&points[i]);
        for(int z=0;z<q;++z){
            for(Mask u=A;u;u&=u-1)images[z]|=bit(first(u)|z);
            for(int y=z;y>0;y=(y-1)&z)if(y!=z)below[z]|=bit(y);
        }
    }
    int joint(const Deg& bf,int b)const {
        int P=0;
        for(int i=0;i<n;++i)P=std::max(P,b*af[i]+a*bf[i]);
        return P;
    }
    // B is generated in decreasing numerical order. All its new joins with a
    // new row are larger than that row and must already have been selected.
    void visit(Mask B,int size,Deg &bf,Mask D,Mask options){
        ++nodes;
        const int d=pc(D);
        if(size>=2){
            const int p=joint(bf,size);
            if(p>=a*size && p<=cuts[a][size][d]){
                std::cout<<"WITNESS A="<<A<<" B="<<B<<" sizes "<<a<<" "<<size
                         <<" D="<<d<<" P="<<p<<std::endl;
                std::exit(2);
            }
            ++terminal;
        }
        const int upper=std::min(a,size+pc(options));
        if(upper<=size || upper<2)return;
        const int floorP=std::max(a*upper,joint(bf,upper));
        if(floorP>cuts[a][upper][d]) {++screened;return;}
        while(options){
            const int z=31-std::countl_zero(options);
            options^=bit(z);
            // No following extension containing z can have a smaller join.
            Mask newD=D|images[z];
            if(pc(newD)>=a)continue;
            bool closed=true;
            for(Mask u=B;u;u&=u-1)if(!(B&bit(z|first(u)))){closed=false;break;}
            if(!closed)continue;
            for(int i=0;i<n;++i)bf[i]+=(z>>i)&1;
            visit(B|bit(z),size+1,bf,newD,options);
            for(int i=0;i<n;++i)bf[i]-=(z>>i)&1;
        }
    }
    void run(){
        for(int top=1;top<q;++top){
            if(pc(images[top])>=a)continue;
            Deg bf{};
            for(int i=0;i<n;++i)bf[i]=(top>>i)&1;
            // Every later row is a subset of the largest member and nonempty.
            visit(bit(top),1,bf,images[top],below[top]);
        }
    }
};

int main(int argc,char**argv){
    if(argc<2)return 1;
    std::ifstream input(argv[1]);
    if(!input)return 1;
    for(auto &r:cuts)for(auto &s:r)for(int &v:s)v=-1000000;
    int a,b,d,p;
    while(input>>a>>b>>d>>p)if(a<=q && b<=q && d<=q)cuts[a][b][d]=p;
    for(int i=2;i<=q;++i)for(int j=2;j<=i;++j)for(int l=1;l<=q;++l)
        if(cuts[i][j][l]==-1000000)return 3;
    for(int x=0;x<q;++x)for(int i=0;i<n;++i)if(x&1<<i)points[i]|=bit(x);
    std::array<int,n> perm;
    std::iota(perm.begin(),perm.end(),0);
    do{
        perms.push_back(perm);
        std::array<int,q> map{};
        for(int x=0;x<q;++x)for(int i=0;i<n;++i)if((x>>i)&1)map[x]|=1<<perm[i];
        row_perms.push_back(map);
    }while(std::next_permutation(perm.begin(),perm.end()));
    generate_first(q-1,0);
    std::cout<<"first total "<<all_a<<" canonical nontrivial "<<canon.size()<<std::endl;
    int start=argc>2?std::atoi(argv[2]):0;
    int stop=argc>3?std::min<int>(std::atoi(argv[3]),canon.size()):canon.size();
    for(int i=start;i<stop;++i){
        Search(canon[i]).run();
        if((i+1)%1000==0)std::cout<<"canonical processed "<<i+1<<" nodes "<<nodes<<std::endl;
    }
    std::cout<<"interval "<<start<<" "<<stop<<" nodes "<<nodes<<" pairs evaluated "<<terminal
             <<" pruned branches "<<screened<<" witnesses 0"<<std::endl;
}
