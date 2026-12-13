// For six generators. Bit s of P denotes a column with support s, 1..62.
// Every branch-pruning comparison uses an integer cutoff checked in Python.
#include <algorithm>
#include <bit>
#include <cstdio>
#include <cstdlib>
using namespace std;
using B=unsigned long long;
B bit(int i){return 1ULL<<i;}
int first(B x){return countr_zero(x);}
B ge[64],sz[7];
bool direct;
int cut[6][6], r;
void check(bool z){if(!z)abort();}
B extend(B U,int s){
    B V=U;
    for(int b=s;b;b&=b-1){
        int t=b&-b;
        V=(V&ge[t])|((V&~ge[t])<<t);
    }
    return U|V;
}
B closure(B P){
    B U=1;
    for(;P;P&=P-1)U=extend(U,first(P));
    return U;
}
using I=__uint128_t;
I power(int a,int b){I t=1;for(int i=0;i<b;i++)t*=a;return t;}
B total[6],skip[6],irr[6],img[6],singles[6],lefts[6];
void test(B P,B U,int D,int w){
    B S[6]={};
    for(int i=0;i<6;i++)S[i]=P&ge[1<<i];
    for(int i=0;i<6;i++){
        B a=S[i];
        for(int j=0;j<6;j++)if(i!=j&&!(S[j]&~S[i]))a&=~S[j];
        if(!a)return;
    }
    irr[D]+=w;
    int l=popcount(U),n[64]={};
    if(direct){
        B a[64]={};
        for(int i=1;i<64;i++)a[i]=a[i&(i-1)]|S[first(i)];
        sort(a,a+64);
        check(unique(a,a+64)-a==l);
        for(B f=P;f;f&=f-1){
            int x=first(f);
            for(int i=0;i<l;i++)n[x]+=!(a[i]&bit(x));
        }
    }else{
        for(B f=P;f;f&=f-1)n[first(f)]=popcount(U&ge[first(f)]);
    }
    int lo=l,hi=0;
    for(B f=P;f;f&=f-1){
        int v=n[first(f)];
        lo=min(lo,v);hi=max(hi,v);
    }
    check(lo>0&&hi<l);
    if(l<=27 && power(l-lo,l-hi)>=power(lo,l)){img[D]+=w;return;}
    int best[6];
    for(int i=0;i<6;i++){
        best[i]=l;
        for(B f=S[i];f;f&=f-1)best[i]=min(best[i],n[first(f)]);
    }
    for(int j=63;j>0;j--){
        int d=0;
        for(B f=P;f;f&=f-1)d=max(d,popcount((unsigned)(j&first(f))));
        B u=1;
        for(int a=j;a;a&=a-1)u*=best[first(a)];
        if(u<=power(l,popcount(unsigned(j))-d)){singles[D]+=w;return;}
    }
    lefts[D]+=w;
    printf("%llx %d %d %d\n",P,l,D,w);
}
int actual_size(B P){
    // Distinct rows obtained from all 64 subsets of the generators.
    B a[64]={};
    for(int j=1;j<64;j++)a[j]=a[j&(j-1)]|(P&ge[j&-j]);
    sort(a,a+64);
    return int(unique(a,a+64)-a);
}
void search(B P,B rest,B U,int D,int w){
    if(direct)check(actual_size(P)==popcount(U));
    if(popcount(U)>=cut[D][r]){
        skip[D]+=B(w)<<popcount(rest);return;
    }
    test(P,U,D,w);
    while(rest){
        int x=first(rest);
        rest&=rest-1;
        search(P|bit(x),rest,extend(U,x),D,w);
    }
}
int main(int argc,char **argv){
    direct=argc>1;
    for(int x=0;x<=63;x++){
        sz[popcount(unsigned(x))]|=bit(x);
        for(int t=0;t<=63;t++)if((x&t)==t)ge[t]|=bit(x);
    }
    for(int d=2;d<=5;d++)for(int k=1;k<=d;k++)check(scanf("%d",&cut[d][k])==1);
    B M,faces;int w,D;
    B sum=0;
    while(scanf("%llx%llx%d%d",&M,&faces,&w,&D)==4){
        sum+=w;
        r=D==2?1:3;
        B low=r==1?0:(sz[1]|sz[2]);
        if(M&low)continue;
        faces&=~low;
        total[D]+=B(w)<<popcount(faces);
        search(M,faces,closure(M),D,w);
    }
    check(sum==7743727 && feof(stdin));
    for(int d=2;d<=5;d++){
        check(irr[d]==img[d]+singles[d]+lefts[d]);
        fprintf(stderr,"D=%d total=%llu cutoff=%llu reducible=%llu image=%llu single=%llu open=%llu\n",
                d,total[d],skip[d],total[d]-skip[d]-irr[d],img[d],singles[d],lefts[d]);
    }
}
