// Note 52. All logarithms are bounded by a pair of scaled integers.
#include <algorithm>
#include <bit>
#include <cstdio>
#include <cstdlib>
using namespace std;
using B=unsigned long long;
B one(int i){return 1ULL<<i;}
int first(B x){return countr_zero(x);}
B ge[64],sz[7],w;
int lo[65],hi[65];
bool test(B P,B U,int x){
    int l=popcount(U),n=popcount(U&ge[x]),b=l-n;
    B g[64]={U&~ge[x]};
    int m=1;
    B masks=P&~one(x); int order[64],r=0;
    for(B f=masks;f;f&=f-1){
        int i=first(f);
        order[r++]=popcount(U&ge[i])*64+i;
    }
    sort(order,order+r);
    long long diff=-1LL*l*b*hi[n];
    for(int j=0;j<r;j++){
        int y=order[j]%64,t=l-order[j]/64;
        int size=m;
        for(int i=0;i<size;i++){
            B a=g[i]&ge[y],d=g[i]&~ge[y];
            if(a&&d){
                int p=popcount(a),q=popcount(d);
                diff+=1LL*t*((p+q)*lo[p+q]-p*hi[p]-q*hi[q]);
                g[i]=a;g[m++]=d;
            }
        }
        if(diff>=0)return true;
        if(m==b)break;
    }
    return false;
}
int main(){
 for(int i=0;i<64;i++){
    sz[popcount(unsigned(i))]|=one(i);
    for(int j=0;j<64;j++)if((i&j)==j)ge[j]|=one(i);
 }
 for(int l=1;l<=64;l++)if(scanf("%d%d",&lo[l],&hi[l])!=2)abort();
 B P,U,J;int l;
 B count=0,lefts=0;
 while(scanf("%llx%llx%llx%d%llu",&P,&U,&J,&l,&w)==5){
    if(popcount(U)!=l || !J || (P&~U) || (J&~U) || ((P&J)&&(J&~P)))abort();
    ++count;
    B need=0;
    for(B f=J;f;f&=f-1){
        int x=first(f);
        if(test(P|one(x),U,x)){if(P&J){need=0;break;}}
        else need|=one(x);
    }
    if(need){++lefts;printf("%llx %llx %llx %d %llu\n",P,U,need,l,w);}
 }
 if(!feof(stdin))abort();
 fprintf(stderr,"tests %llu left %llu\n",count,lefts);
}
