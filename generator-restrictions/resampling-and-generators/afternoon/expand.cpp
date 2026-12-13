// Note 52. Restore optional masks, keeping one representative modulo the
// stabilizer of the masks of size one and two in the irreducible set.
#include <algorithm>
#include <bit>
#include <cstdio>
#include <cstdlib>
using namespace std;
using B=unsigned long long;
B one(int i){return 1ULL<<i;}
int first(B x){return countr_zero(x);}
B perm[720][64],sz[7],w,ge[64];
int group[720],len;
bool canonical(B P){
    for(int a=0;a<len;a++){int i=group[a];
        B R=0;
        for(B f=P;f&&R<P;f&=f-1)R|=perm[i][first(f)];
        if(R<P)return false;
    }
    return true;
}
bool connected(B P){
    int seen=1;
    for(int j=0;j<6;j++)for(B f=P;f;f&=f-1)if(seen&first(f))seen|=first(f);
    return seen==63;
}
int main(int argc,char**argv){
 int D=atoi(argv[1]);if(D!=4)abort();
 int p[6]={0,1,2,3,4,5},t=0;
 do{
    for(int j=0;j<64;j++){
        int k=0;for(int i=0;i<6;i++)if(j>>i&1)k|=1<<p[i];
        perm[t][j]=one(k);
    }
    t++;
 }while(next_permutation(p,p+6));
 B allowed=0;
 for(int i=1;i<63;i++){
    sz[popcount(unsigned(i))]|=one(i);
    if(popcount(unsigned(i))<=D)allowed|=one(i);
 }
 B P,U,J,count=0,con=0,kept=0;int l;
 while(scanf("%llx%llx%llx%d%llu",&P,&U,&J,&l,&w)==5){
    if(popcount(U)!=l || !J || (J&~sz[D]) || (P&~U) || (J&~U))abort();
    if((P&sz[D]) && (P&sz[D])!=J)abort();
    B base=P&(sz[1]|sz[2]);len=0;
    for(int i=0;i<720;i++){
        B a=0;
        for(B f=base;f;f&=f-1)a|=perm[i][first(f)];
        if(a==base)group[len++]=i;
    }
    if(!len || 720!=len*w)abort();
    B opt=U&allowed&~P;
    if(!(P&sz[D]))opt&=~sz[D]|J;
    for(B m=opt;;m=(m-1)&opt){
        B R=P|m;
        if(R&sz[D]){
            count++;
            if(connected(R)){
                con++;
                if(canonical(R)){
                    kept++;
                    printf("%llx %llx %llx %d 1\n",R,U,R&sz[D],l);
                }
            }
        }
        if(!m)break;
    }
 }
 if(!feof(stdin))abort();
 fprintf(stderr,"expansions %llu connected %llu kept %llu\n",count,con,kept);
}
