#include <algorithm>
#include <bit>
#include <cstdio>
#include <cstdlib>
using namespace std;
using B=unsigned long long;
B one(int i){return 1ULL<<i;}
int first(B x){return countr_zero(x);}
B ge[64],sz[7],w;
bool direct;
int D,tol[6][6],cut[65][33][33];
B tests,skips,irr,ok,bad,call[6];
B extend(B U,int s){
 B V=U;
 for(int i=s;i;i&=i-1){
    int t=i&-i; V=(V&ge[t])|((V&~ge[t])<<t);
 }
 return U|V;
}
B closeup(B P){
 B U=1;
 for(B f=P;f;f&=f-1)U=extend(U,first(f));
 return U;
}
B rows(B P,int x=0){
    // Actual rows on the selected point masks. If x!=0, require the
    // generator subset to meet x. Return the canonical unused sets.
    B S[6],unions[64]={},code=0;
    for(int j=0;j<6;j++)S[j]=P&ge[1<<j];
    for(int t=0;t<64;t++){
        if(t)unions[t]=unions[t&(t-1)]|S[first(t)];
        if(x && !(t&x))continue;
        int absent=0;
        for(int j=0;j<6;j++)if(S[j]&~unions[t])absent|=1<<j;
        code|=one(absent);
    }
    return code;
}
bool pass(int l,int a,int A,int b){
   return b>=cut[l][a][A];
}
bool valid(B P){
 B S[6];
 for(int i=0;i<6;i++)S[i]=P&ge[1<<i];
 for(int i=0;i<6;i++){
    B t=S[i];
    for(int j=0;j<6;j++)if(i!=j&&!(S[j]&~S[i]))t&=~S[j];
    if(!t)return false;
 }
 return true;
}
bool test_projection(B U,B P,int x,int l,int n){
    int h[64],A=0;
    B f=P&~one(x);
    for(B g=f;g;g&=g-1){
        int y=first(g);
        h[y]=popcount(U&ge[y]);
        A=max(A,h[y]);
    }
    if(pass(l,n,A,l-n))return true;
    while(f){
        A=0;
        for(B g=f;g;g&=g-1)A=max(A,h[first(g)]);
        B view=closeup(f)&~ge[x];
        if(direct && rows(f,x)!=view)abort();
        if(pass(l,n,A,popcount(view)))return true;
        for(B g=f;g;g&=g-1)if(h[first(g)]==A)f&=~one(first(g));
    }
    return false;
}
void inspect(B P,B U){
    if(!(U&one(63)) || popcount(U)<7)return;
    B forced=P&sz[D];
    B choices=forced?forced:(U&sz[D]);
    if(!choices)return;
    ++tests;
    int l=popcount(U),s=1<<(6-D);
    int A=0;
    for(B f=P;f;f&=f-1)A=max(A,popcount(U&ge[first(f)]));
    if(pass(l,s,A,l-s)){++skips;return;}
    if(!valid(P))return;
    ++irr;
    B trouble=0;
    for(B f=choices;f;f&=f-1){
        int x=first(f),n=popcount(U&ge[x]);
        if(test_projection(U,P,x,l,n)){
            if(forced){++ok;return;}
        }else trouble|=one(x);
    }
    if(!trouble){++ok;return;}
    ++bad;
    printf("%llx %llx %llx %d %llu\n",P,U,trouble,l,w);
}
void dfs(B P,B U,B A,B C,B cand,int k){
    ++call[k];
    if(direct){
        if(rows(P)!=U)abort();
        if(rows(P&~sz[1])!=A || rows(P&~(sz[1]|sz[2]))!=C)abort();
    }
    if(popcount(U)>=tol[D][1]||popcount(A)>=tol[D][2]||popcount(C)>=tol[D][3])return;
    if(k==D)inspect(P,U);
    else dfs(P,U,A,C,sz[k+1],k+1);
    for(cand&=~U;cand;cand&=cand-1){
        int x=first(cand);
        dfs(P|one(x),extend(U,x),extend(A,x),extend(C,x),cand&(cand-1),k);
    }
}
int main(int argc,char **argv){
 D=atoi(argv[1]);direct=argc>2;
 if(D<3||D>5)abort();
 for(int i=0;i<64;i++){
    sz[popcount(unsigned(i))]|=one(i);
    for(int j=0;j<64;j++)if((i&j)==j)ge[j]|=one(i);
 }
 for(int d=2;d<=5;d++)for(int r=1;r<=d;r++)if(scanf("%d",&tol[d][r])!=1)abort();
 for(int l=1;l<=64;l++)for(int n=1;n<=8;n++)for(int A=0;A<=32;A++)if(scanf("%d",&cut[l][n][A])!=1)abort();
 B P;int k=0;
 while(scanf("%llx%llu",&P,&w)==2){
    dfs(P,closeup(P),closeup(P&sz[2]),1,sz[3],3);
    ++k;
 }
 if(!feof(stdin)||k!=1543||irr!=ok+bad)abort();
 fprintf(stderr,"bases %d visited %llu %llu %llu tests %llu quick %llu irr %llu ok %llu bad %llu\n",k,call[3],call[4],call[5],tests,skips,irr,ok,bad);
}
