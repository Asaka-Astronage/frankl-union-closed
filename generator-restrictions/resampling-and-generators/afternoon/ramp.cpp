// Note 60. Enumerate finite join-semilattices, with a lower bound on
// sum of k log2 k for the as-yet unassigned rows. Input from ramp.py.
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using B=unsigned;
using I=long long;
constexpr int N=20;
struct Entry{B set; int sum;};
vector<Entry> choices[N+1];
B ideal[N+1],lower[N+1],firstUpper[N+1];
int sizeI[N+1],b;
int rankOf[1<<N];  // 0 for empty, index+1 for a principal ideal, -1 otherwise
I lo[N*N+1],hi[N*N+1],cut[N+1][N*N+1],target;
I tried,pruned,passed,survived;
bool alternate;

B check_columns(int j){
    // An element has at least two covers iff it is an intersection
    // of the ideals of two strictly higher, incomparable elements.
    B ans=(1u<<(j+1))-1;
    for(int i=0;i<=j;i++)for(int h=0;h<i;h++){
        B t=ideal[i]&ideal[h];
        if(!t || t==ideal[h])continue;
        int p=rankOf[t]-1;
        assert(0<=p && p<h);
        ans&=~(1u<<p);
    }
    return ans;
}

bool score(B columns){
    // For alternate, also reverse ties and telescope at changes in count.
    B cells[N+1]={(1u<<b)-1};
    int m=1;
    I value=0,rem=hi[b];
    int last=0;
    for(B part=columns;part;){
        int c=sizeI[countr_zero(part)];
        B same=0;
        while(part && sizeI[countr_zero(part)]==c){
            same|=part&-part;
            part&=part-1;
        }
        if(alternate){
            if(!last)value=(b-c)*lo[b];
            else value-=(c-last)*rem;
            last=c;
        }
        for(;same;){
            int i=alternate?bit_width(same)-1:countr_zero(same);
            same^=1u<<i;
            int upto=m;
            for(int a=0;a<upto;a++){
                B p=cells[a]&ideal[i],q=cells[a]&~ideal[i];
                if(!p||!q)continue;
                int u=popcount(p),v=popcount(q);
                if(alternate)rem+=hi[u]+hi[v]-hi[u+v];
                else value+=(b-c)*(lo[u+v]-hi[u]-hi[v]);
                cells[a]=p;cells[m++]=q;
            }
            if(!alternate && value>=target)return true;
        }
    }
    assert(m==b);
    return value>=target;
}

void visit(int j,int mass,I sum,B twins,B columns){
    for(auto [d,p]:choices[j]){
        int c=popcount(d)+1;
        if(j && (c<sizeI[j-1] || (c==sizeI[j-1] &&
              (alternate?d>lower[j-1]:d<lower[j-1]))))continue;
        if((alternate?(d&~(d>>1)):((d>>1)&~d))&twins)continue;
        ++tried;
        int k=c*c-p;
        assert(k>0 && mass+k<=(j+1)*(j+1));
        int mu=mass+k;
        I w=sum+lo[k];
        if(w>=cut[j+1][mu]){++pruned;continue;}
        ideal[j]=d|(1u<<j);sizeI[j]=c;lower[j]=d;
        B forced=columns|(1u<<j),seen=0;
        for(B q=d&columns;q;q&=q-1){
            int i=countr_zero(q);
            if(!firstUpper[i]){seen|=1u<<i;firstUpper[i]=1u<<j;}
            else if(!(firstUpper[i]&d))forced^=1u<<i;
        }
        if(j==b-2){
            if(alternate && b<=14)assert(check_columns(j)==forced);
            if(score(forced))++passed;
            else{
                assert(check_columns(j)==forced);
                ++survived;
                for(int i=0;i<=j;i++)printf("%x ",ideal[i]);
                puts("");
            }
        }else{
            B T=twins&~(d^(d>>1));
            if(j && d==lower[j-1])T|=1u<<(j-1);
            auto& next=choices[j+1];next.clear();
            for(auto [x,h]:choices[j]){
                B v=x&d;
                if(rankOf[v]>=0)next.push_back({x,h});
                if(v==d)next.push_back({x|(1u<<j),h+k});
            }
            rankOf[ideal[j]]=j+1;
            visit(j+1,mu,w,T,forced);
            rankOf[ideal[j]]=-1;
        }
        for(B q=seen;q;q&=q-1)firstUpper[countr_zero(q)]=0;
    }
}

int main(int argc,char**argv){
    assert(argc>=2);b=atoi(argv[1]);alternate=argc>2;
    assert(5<=b && b<=N);
    for(int i=1;i<=b*b;i++)
        assert(scanf("%lld%lld",&lo[i],&hi[i])==2);
    assert(scanf("%lld",&target)==1);
    for(int j=1;j<b;j++)for(int m=0;m<=j*j;m++)
        assert(scanf("%lld",&cut[j][m])==1);
    fill(rankOf,rankOf+(1<<N),-1);rankOf[0]=0;
    choices[0].push_back({0,0});
    visit(0,0,0,0,0);
    fprintf(stderr,"b=%d tried=%lld cut=%lld score=%lld residual=%lld\n",b,tried,pruned,passed,survived);
    assert(tried>=passed+survived+pruned);
}
