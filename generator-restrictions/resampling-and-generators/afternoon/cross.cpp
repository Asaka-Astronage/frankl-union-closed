// Note 62. All ordered pairs (D,U) on a four-element ground set,
// D union-closed and D OR U contained in U. U need not be union-closed.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdio>
#include <vector>
using namespace std;
using B=unsigned;
using Z=long long;
constexpr int M=16,N=1<<M;
struct Cell{int n[17];Z lo,hi;};
Cell cells[N][M];
Z low[17],high[17];
int ones[N][4];
B stable[N],rows[M];
bool closed[N],direct;
struct Stats{Z pairs,orders,strict,exact;};
Stats st[2];
void prepare(){
    for(int j=1;j<=M;j++)assert(scanf("%lld%lld",&low[j],&high[j])==2);
    for(int j=0;j<M;j++)for(int x=0;x<M;x++)if((x&j)==j)rows[j]|=1u<<x;
    for(B A=1;A<N;A++){
        for(int j=0;j<M;j++){
            bool ok=true;
            for(B t=A;t;t&=t-1)if(!(A>>(countr_zero(t)|j)&1)){ok=false;break;}
            if(ok)stable[A]|=1u<<j;
        }
        closed[A]=!(A&~stable[A]);
        for(int j=0;j<4;j++)ones[A][j]=popcount(A&rows[1<<j]);
        for(int k=0;k<M;k++){
            Cell &c=cells[A][k];
            int cnt[M]={};
            if(!direct){
                for(B t=A;t;t&=t-1)cnt[countr_zero(t)&k]++;
            }else{
                for(int x=0;x<M;x++)if(A>>x&1)
                    cnt[(x&k)^(M-1)]++;
            }
            for(int i=0;i<M;i++)if(int h=cnt[i]){
                c.n[h]++;
                c.lo+=h*low[h];c.hi+=h*high[h];
            }
        }
    }
}
void check(B D,B U,int *order,Stats &s){
    ++s.orders;
    int m=0,b=popcount(U);
    Z res=0;
    for(int i=0;i<4;i++){
        int j=order[i],t=m|(1<<j);
        res+=ones[D][j]*(cells[U][m].lo-cells[U][t].hi)
               -(b-ones[U][j])*(cells[D][m].hi-cells[D][t].lo);
        m=t;
    }
    if(res>0){++s.strict;return;}
    // Even if a lower endpoint is zero, resolve equality with integers.
    ++s.exact;
    int z[M+1]={};
    m=0;
    for(int i=0;i<4;i++){
        int j=order[i],t=m|(1<<j);
        for(int k=2;k<=M;k++){
            z[k]+=k*(ones[D][j]*(cells[U][m].n[k]-cells[U][t].n[k])
                  -(b-ones[U][j])*(cells[D][m].n[k]-cells[D][t].n[k]));
        }
        m=t;
    }
    for(int i=0;i<2;i++)printf("%x ",i?U:D);
    for(int k=2;k<=M;k++)printf("%d ",z[k]);
    puts("");
}
int main(int argc,char**){
    direct=argc>1;
    prepare();
    vector<B> list;
    for(B D=1;D<N;D++)if(closed[D])list.push_back(D);
    assert(list.size()==4959);
    for(B U=1;U<N;U++){
        for(B D:list){
            if(D&~stable[U])continue;
            Stats &s=st[int(closed[U])];++s.pairs;
            int v[4]={0,1,2,3};
            auto cmp=[&](int i,int j){return ones[U][i]>ones[U][j];};
            if(direct){
                // Check every allowed tie permutation individually.
                do{if(is_sorted(v,v+4,cmp))check(D,U,v,s);}
                while(next_permutation(v,v+4));
            }else{
                // Adverse tie order for the left side. Right side unchanged.
                sort(v,v+4,[&](int i,int j){
                    if(ones[U][i]!=ones[U][j])return cmp(i,j);
                    return ones[D][i]<ones[D][j];
                });
                check(D,U,v,s);
            }
        }
    }
    for(int i=0;i<2;i++){
        auto &s=st[i];
        assert(s.orders==s.strict+s.exact);
        fprintf(stderr,"U_closed=%d pairs=%lld orders=%lld strict=%lld exact=%lld\n",i,s.pairs,s.orders,s.strict,s.exact);
    }
}
