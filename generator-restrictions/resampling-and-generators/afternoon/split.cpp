// Lower bounds for weighted chain-rule sums in finite union-closed families.
// Read lower and upper bounds for k log_2(k), then a list of search targets.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using namespace std;
using I=long long;
using B=uint64_t;
constexpr int M=48;
constexpr I BIG=1000000000000000LL;
I T[M+1][M+1][M+1],V[M+1][M+1],D[M+1],E[M+1][M+1];
I lo[M+1],hi[M+1];
int cap,N;
bool direct,reverse_ties;
void tables(){
 for(int a=1;a<=cap;a++)for(int i=1;i<a;i++){
    E[a][i]=lo[a]-hi[i]-hi[a-i];assert(E[a][i]>0);
 }
 // T(A,B,C): the unions of an A-row and a B-row give at most C outputs.
 for(int s=2;s<=cap;s++)for(int a=1;a<s;a++){
    int b=s-a;
    if(!direct && !reverse_ties && a>b)continue;
    for(int c=1;c<=cap;c++){
        if(c>=a*b)continue;
        I z=BIG;
        for(int i=0;i<=a;i++)for(int j=0;j<=b;j++){
            if((!i||i==a)&&(!j||j==b))continue;
            I g=(a-i)*E[b][j]+(b-j)*E[a][i];
            if(g>=z)continue;
            for(int h=(i*j>0);h<c;h++){
                if(!i && h>0 && !direct)break;
                if(!j && h>0 && !direct)break;
                I val=g+T[i][j][h]+T[i][b-j][c-h]
                       +T[a-i][j][c-h]+T[a-i][b-j][c-h];
                z=min(z,val);
            }
        }
        assert(z<BIG && z>=0);
        T[a][b][c]=z;
        if(!direct&&!reverse_ties)T[b][a][c]=z;
        if((direct||reverse_ties) && a>b)assert(z==T[b][a][c]);
    }
 }
 // V(A,B): adjoining any A-row to any B-row gives a B-row.
 for(int s=2;s<=cap;s++)for(int a=1;a<s;a++){
    int b=s-a;
    I z=(a==1?0:BIG);
    for(int i=0;i<=a;i++)for(int j=0;j<=b;j++){
        if((!i||i==a)&&(!j||j==b))continue;
        if(j==b&&i<a)continue;
        I g=(a-i)*E[b][j]+(b-j)*E[a][i];
        z=min(z,g+V[i][j]+V[i][b-j]+V[a-i][b-j]+T[a-i][j][b-j]);
    }
    assert(z<BIG && z>=0);
    V[a][b]=z;
 }
 for(int s=2;s<=cap;s++)for(int a=1;a<s;a++)
    for(int c=1;c<cap;c++)assert(T[a][s-a][c]>=T[a][s-a][c+1]);
 for(int a=2;a<=cap;a++){
    D[a]=BIG;
    for(int i=1;i<a;i++)
        D[a]=min(D[a],(a-i)*E[a][i]+D[i]+D[a-i]+V[i][a-i]);
    assert(D[a]>0 && D[a]<BIG);
 }
}
struct Node{
 int k;
 B p[M];
 int a[M],t[M],join[M][M],par[M];
 I bound,entropy;
 void init(){
    bound=entropy=0;
    for(int i=0;i<k;i++){
      bound+=D[a[i]];entropy+=hi[a[i]];
      for(int j=0;j<i;j++){
         int r=i;
         while(r<k&&p[r]!=(p[i]|p[j]))r++;
         assert(r<k);
         join[j][i]=r;
         bound+=(r==i?V[a[j]][a[i]]:T[a[j]][a[i]][a[r]]);
      }
    }
 }
};
Node path[M+1];
I target,visits,steps,leaves,same,others;
int maxdepth;
bool output;
void explore(int d,int last,I before);
void extend(int d,int last,I before,int i,int count,I gain,I increase,bool split){
 Node&v=path[d];
 if(i<0){
    if(!split || count*v.entropy<v.bound)return;
    if(!direct && last==count){
        // Order tied columns lexicographically on the preceding partitions.
        int hits[M]={};for(int j=0;j<v.k;j++)hits[j]=v.t[j];
        for(int h=d;h>0;h--){
            Node&old=path[h-1];
            if(last!=([&](){int s=0;for(int r=0;r<old.k;r++)s+=old.t[r];return s;})())break;
            int collapsed[M]={};
            for(int j=0;j<path[h].k;j++)collapsed[path[h].par[j]]+=hits[j];
            for(int j=old.k-1;j>=0;j--){
                if(collapsed[j]!=old.t[j]){
                    if((collapsed[j]>old.t[j])!=reverse_ties)return;
                    break;
                }
            }
            copy(collapsed,collapsed+old.k,hits);
        }
    }
    Node&w=path[d+1];w.k=0;
    for(int g=0;g<2;g++)for(int j=0;j<v.k;j++){
        int size=g?v.t[j]:v.a[j]-v.t[j];
        if(!size)continue;
        w.p[w.k]=v.p[j]|(B(g)<<d);
        w.par[w.k]=j; w.a[w.k++]=size;
    }
    w.init();
    if(!direct)assert(increase+v.bound==w.bound+count*gain);
    explore(d+1,count,before+count*gain);
    return;
 }
 const int a=v.a[i];
 for(int z=0;z<=min(a,last-count);z++){
    steps++;
    const int x=a-z;
    I e=E[a][x];
    I inc=z*e+D[x]+D[z]+V[x][z]-D[a];
    assert(inc>=0);
    bool ok=true;
    for(int j=i+1;j<v.k;j++){
        int r=v.join[i][j],b=v.a[j],u=v.t[j],y=b-u;
        int f=v.t[r],h=v.a[r]-f;
        if((x&&y&&!h)||((z||u)&&!f)){ok=false;break;}
        if(direct)continue;
        I g=z*E[b][y]+u*e;
        if(r==j){
            g+=V[x][y]+V[x][u]+V[z][u]+T[z][y][u]-V[a][b];
        }else{
            g+=T[x][y][h]+T[x][u][f]+T[z][y][f]+T[z][u][f]-T[a][b][v.a[r]];
        }
        assert(g>=0);inc+=g;
        if(before+v.bound+increase+inc>=target){ok=false;break;}
    }
    if(!ok)continue;
    if(!direct && before+v.bound+increase+inc>=target)continue;
    v.t[i]=z;
    extend(d,last,before,i-1,count+z,gain+e,increase+inc,split||(z&&x));
 }
}
void explore(int d,int last,I before){
 Node&v=path[d];
 visits++;
 if(before+v.bound>=target)return;
 if(v.bound>last*v.entropy)return;
 if(v.k==N){
    leaves++;
    bool cube=(B(1)<<d)==B(N);
    if(cube)same++;else others++;
    if(output && !cube){
       printf("%d",N);
       for(int i=0;i<N;i++)printf(" %llx",(unsigned long long)v.p[i]);
       puts("");
    }
    return;
 }
 maxdepth=max(d,maxdepth);
 extend(d,last,before,v.k-1,0,0,0,false);
}
int main(int argc,char**argv){
 direct=argc>1&&atoi(argv[1])==1;
 reverse_ties=argc>1&&atoi(argv[1])==2;
 output=argc>2;
 assert(scanf("%d",&cap)==1&&cap<=M);
 for(int i=1;i<=cap;i++)assert(scanf("%lld%lld",&lo[i],&hi[i])==2);
 tables();
 while(scanf("%d%lld",&N,&target)==2){
    assert(N<=cap&&N>=2);
    visits=steps=leaves=same=others=maxdepth=0;
    path[0].a[0]=N;path[0].k=1;path[0].p[0]=0;path[0].init();
    explore(0,N,0);
    fprintf(stderr,"N=%d D=%lld visits=%lld steps=%lld depth=%d cube=%lld other=%lld\n",
       N,D[N],visits,steps,maxdepth,same,others);
 }
}
