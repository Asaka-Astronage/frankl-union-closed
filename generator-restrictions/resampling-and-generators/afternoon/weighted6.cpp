// Union-closed families including the empty row, on [6]. Also check their duals.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
using namespace std;
using B=unsigned long long;
using Z=long long;
B one(int i){return 1ULL<<i;}
int first(B x){return countr_zero(x);}
B ge[64],sz[7],images[720][64],w;
int lo[65],hi[65],group[720],len;
bool direct=false;
B computed,labels,bases,trips;
void require(bool v){if(!v)abort();}
// Compare the mask closure with the actual row unions of the dual family.
void verify_dual(B P,B U){
    B S[6],rows[64]={},codes=0;
    for(int i=0;i<6;i++)S[i]=P&ge[1<<i];
    for(int j=0;j<64;j++){
        if(j)rows[j]=rows[j&(j-1)]|S[first(j)];
        int u=0;
        for(int i=0;i<6;i++)if(S[i]&~rows[j])u|=1<<i;
        codes|=one(u);
    }
    require(codes==U);
}
struct Stats{B total=0,pass=0,trivial=0,eq=0,fail=0;Z worst=1LL<<61;B witness=0;};
Stats out[4];
B add(B U,int s){
    B V=U;
    for(int i=s;i;i&=i-1){
        int t=i&-i;V=(V&ge[t])|((V&~ge[t])<<t);
    }
    return U|V;
}
B closeup(B P){B U=1;for(;P;P&=P-1)U=add(U,first(P));return U;}
bool canonical3(B P,B& mass){
    int fix=0;
    for(int i=0;i<len;i++){
        B s=0;
        for(B f=P;f && s<=P;f&=f-1)s|=images[group[i]][first(f)];
        if(s<P)return false;
        if(s==P)fix++;
    }
    if(!fix || 720%fix)abort();
    mass=720/fix;return true;
}
void check(B P,B U,int kind,B weight){
    auto &st=out[kind];
    B rows=U;
    if(kind==1)rows&=~one(0);
    if(kind==3)rows&=~one(bit_width(U)-1); // drop greatest unused set = empty primal row
    int n=popcount(rows);
    if(n<2)return;
    st.total+=weight;
    B a[64];int h=0;
    if(kind<2){
        for(int i=0;i<6;i++)a[h++]=rows&ge[1<<i];
    }else{
        for(B f=P;f;f&=f-1)a[h++]=rows&~ge[first(f)];
    }
    int ids[64],r=0;bool more=false,less=false;
    for(int j=0;j<h;++j){
        int c=popcount(a[j]);
        if(c==0||c==n)continue;
        less|=2*c<n;more|=2*c>n;
        ids[r++]=(n-c)*64+j;
    }
    if(!less){
        st.trivial+=weight;
        if(!more){
            st.eq+=weight;
            int t=0;
            for(int i=0;i<r;i++){
                bool fresh=true;
                for(int j=0;j<i;j++)if(a[ids[j]%64]==a[ids[i]%64])fresh=false;
                if(fresh)t++;
            }
            require(t<=6 && n==(1<<t)); // Every bit pattern occurs.
        }
        return;
    }
    sort(ids,ids+r);
    B cells[64]={rows};int m=1;
    Z result=0;
    if(direct){
        // Reverse all ties, telescope at changes of frequency only.
        for(int i=0;i<r;){
            int t=i+1;
            while(t<r && ids[i]/64==ids[t]/64)++t;
            reverse(ids+i,ids+t);
            i=t;
        }
        int cost=n-2*(ids[0]/64);
        result=Z(cost)*n*(cost<0?hi[n]:lo[n]);
    }
    for(int z=0;z<r && m<n;z++){
        B mask=a[ids[z]%64];int cost=n-2*(ids[z]/64);
        int size=m;
        for(int i=0;i<size;i++){
            B p=cells[i]&mask,q=cells[i]&~mask;
            if(!p||!q)continue;
            int u=popcount(p),v=popcount(q);
            int gain=(cost>0?(u+v)*lo[u+v]-u*hi[u]-v*hi[v]:(u+v)*hi[u+v]-u*lo[u]-v*lo[v]);
            if(!direct)result+=Z(cost)*gain;
            cells[i]=p;cells[m++]=q;
        }
        if(direct && z+1<r && ids[z]/64!=ids[z+1]/64 && m<n){
            Z total=0;
            for(int i=0;i<m;i++){int k=popcount(cells[i]);total+=Z(k)*hi[k];}
            result-=2LL*(ids[z+1]/64-ids[z]/64)*total;
        }
    }
    if(m!=n)abort();
    if(result>=0)st.pass+=weight;
    else{
        if(!st.fail)fprintf(stderr,"FIRST %d %llx %llx\n",kind,P,U);
        if(st.fail<100000)printf("%d %llx %llx %lld\n",kind,P,U,result);
        st.fail+=weight;
    }
    if(result<st.worst){st.worst=result;st.witness=P;}
}
void ext(B P,B U,B remaining,int k,B mass){
    if(k<6)ext(P,U,sz[k+1],k+1,mass);
    else{
        ++computed;labels+=mass;if(direct)verify_dual(P,U);
        for(int kind=0;kind<4;kind++)check(P,U,kind,mass);
    }
    for(B f=remaining&~U;f;f&=f-1){
        int x=first(f);
        ext(P|one(x),add(U,x),f&(f-1),k,mass);
    }
}
void top3(B P,B U,B choices){
    B mass=0;
    if(canonical3(P&sz[3],mass)){++trips;ext(P,U,sz[4],4,mass);}
    for(B f=choices&~U;f;f&=f-1){int x=first(f);top3(P|one(x),add(U,x),f&(f-1));}
}
int main(int argc,char**){
    direct=argc>1;
    int p[6]={0,1,2,3,4,5},t=0;
    do{
        for(int j=0;j<64;j++){
            int x=0;
            for(int i=0;i<6;i++)if(j>>i&1)x|=1<<p[i];
            images[t][j]=one(x);
        }t++;
    }while(next_permutation(p,p+6));
    for(int x=0;x<64;x++){
        sz[popcount((unsigned)x)]|=one(x);
        for(int i=0;i<64;i++)if((x&i)==i)ge[i]|=one(x);
    }
    for(int i=1;i<=64;++i)if(scanf("%d%d",&lo[i],&hi[i])!=2)abort();
    B P;
    while(scanf("%llx%llu",&P,&w)==2){
        ++bases;
        len=0;
        for(int i=0;i<720;i++){
            B a=0;
            for(B f=P;f;f&=f-1)a|=images[i][first(f)];
            if(a==P)group[len++]=i;
        }
        if(!len||len*w!=720)abort();
        top3(P,closeup(P),sz[3]);

    }
    if(bases!=1543||!feof(stdin))abort();
    require(labels==75973751474ULL);
    fprintf(stderr,"final %llu triples %llu computed %llu mass %llu\n",bases,trips,computed,labels);
    for(int i=0;i<4;i++){
        auto&z=out[i];
        require(!z.fail && z.trivial+z.pass==z.total && z.worst>0);
        fprintf(stderr,"kind%d total %llu trivial %llu (all half %llu) pass %llu failed %llu min %lld at %llx\n",i,z.total,z.trivial,z.eq,z.pass,z.fail,z.worst,z.witness);
    }
}
