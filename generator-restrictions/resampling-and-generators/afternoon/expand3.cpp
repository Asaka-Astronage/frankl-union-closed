// Note 53. All logarithms are bounded by a pair of scaled integers.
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
B perm[720][64];int group[720],len;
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

B calls,prunes,evaluated,con,kept,baseCount,branchmass,prunemass;
// With I fixed, restoring masks in U does not change l or any n_y.
// A certificate from P uses only columns that also exist in every extension.
void visit(B P,B U,B opt){
    ++calls;
    const B tr=P&sz[3];
    if(!tr && !(opt&sz[3]))return;
    for(B g=tr;g;g&=g-1)if(test(P,U,first(g))){
        ++prunes;prunemass+=one(popcount(opt));return;
    }
    if(tr){
        ++evaluated;
        if(connected(P)){
            ++con;
            if(canonical(P)){
                ++kept;
                printf("%llx %llx %llx %d 1\n",P,U,tr,popcount(U));
            }
        }
    }
    // Enumerate all optional triples before optional pairs.
    for(B f=opt&sz[3];f;f&=f-1){
        B bit=one(first(f));
        opt^=bit;
        visit(P|bit,U,opt);
    }
    if(tr)for(;opt;opt&=opt-1){
        B bit=one(first(opt));
        visit(P|bit,U,opt^bit);
    }
}
int main(int argc,char**argv){
 int D=3;
 for(int i=0;i<64;i++)for(int j=0;j<64;j++)if((i&j)==j)ge[j]|=one(i);
 for(int l=1;l<=64;l++)if(scanf("%d%d",&lo[l],&hi[l])!=2)abort();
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
 B P,U,J;int l;
 B old=~B(0);
 while(scanf("%llx%llx%llx%d%llu",&P,&U,&J,&l,&w)==5){
    if(popcount(U)!=l || !J || (J&~sz[D]) || (P&~U) || (J&~U))abort();
    if((P&sz[D]) && (P&sz[D])!=J)abort();
    B base=P&(sz[1]|sz[2]);if(old!=base){old=base;len=0;
    for(int i=0;i<720;i++){
        B a=0;
        for(B f=base;f;f&=f-1)a|=perm[i][first(f)];
        if(a==base)group[len++]=i;
    }
    }
    if(!len || 720!=len*w)abort();
    B opt=U&allowed&~P;
    if(!(P&sz[D]))opt&=~sz[D]|J;

    ++baseCount;
    branchmass+=one(popcount(opt))-((P&sz[3])?0:one(popcount(opt&~sz[3])));
    visit(P,U,opt);
 }
 if(!feof(stdin)||branchmass!=prunemass+evaluated)abort();
 fprintf(stderr,"cores %llu mass %llu calls %llu prunes %llu skipped %llu evaluated %llu connected %llu kept %llu\n",baseCount,branchmass,calls,prunes,prunemass,evaluated,con,kept);
}
