#include <algorithm>
#include <cstdio>
#include <cstdint>
#include <bit>
using namespace std;
using B=uint64_t;
constexpr B single(int x){return B(1)<<x;}
constexpr int first(B x){return countr_zero(x);}
B cmp[64],touch[6],down[64],perm[720][64], masks0;
int tr,bymax[7]={};long long labelled=0;
void visit(B M,B cand){
    int con=1;
    for(int i=0;i<6;++i)if(!(M&touch[i])){con=0;break;}
    if(con){
        int u=1;
        for(int i=0;i<6;++i)for(int j=0;j<6;++j)if(u>>j&1)
            for(B x=touch[j]&M;x;x&=x-1)u|=first(x);
        con=(u==63);
    }
    if(con){
        ++labelled;
        int fixed=0;
        bool minimal=true;
        for(int i=0;i<tr;i++){
            B z=0;
            for(B x=M;x;x&=x-1)z|=perm[i][first(x)];
            if(z<M){minimal=false;break;}
            if(z==M)fixed++;
        }
        if(minimal){
            B low=0;int d=0;
            for(B x=M;x;x&=x-1){int j=first(x);low|=down[j];d=max(d,popcount(unsigned(j)));}
            low&=~M;
            bymax[d]++;
            printf("%llx %llx %d %d\n",(unsigned long long)M,(unsigned long long)low,720/fixed,d);
        }
    }
    while(cand){int i=first(cand);cand&=cand-1; visit(M|single(i),cand&~cmp[i]);}
}
int main(){
    int p[6]={0,1,2,3,4,5};
    do{
        for(int j=1;j<64;++j){
            int z=0;
            for(int i=0;i<6;++i)if(j>>i&1)z|=1<<p[i];
            perm[tr][j]=single(z);
        }
        tr++;
    }while(next_permutation(p,p+6));
    for(int i=1;i<63;++i){
        if(popcount(unsigned(i))>=2)masks0|=single(i);
        for(int j=0;j<6;++j)if(i>>j&1)touch[j]|=single(i);
        for(int j=1;j<64;++j){
            if((i&j)==i || (i&j)==j)cmp[i]|=single(j);
            if((i&j)==j)down[i]|=single(j);
        }
    }
    visit(0,masks0);
    fprintf(stderr,"connected %lld\n",labelled);
    for(int i=2;i<=5;++i)fprintf(stderr,"D=%d orbits=%d\n",i,bymax[i]);
}
