// Integer interval verification. The slope table is an untrusted list of proposed witnesses.
#include <cassert>
#include <algorithm>
#include <vector>
#include <fstream>
#include <iostream>
using namespace std;
using I=long long;
using Wide=__int128;
constexpr I S=100000000000000LL,N=10000000,K=88;
struct Interval{ I l,h; };
I dn(I a,I b,I d=S){assert(a>=0&&b>=0&&d>0);return Wide(a)*b/d;}
I up(I a,I b,I d=S){assert(a>=0&&b>=0&&d>0);return (Wide(a)*b+d-1)/d;}
I signedDn(I a,I b,I d=S){return a<0?-up(-a,b,d):dn(a,b,d);}
Interval logUnit(I x){
    assert(0<x && x<=S);
    if(x==S)return {0,0};
    int k=0;
    while(x<S){k++;x*=2;}
    I a=dn(x-S,S,x+S), b=up(x-S,S,x+S);
    I l=a,h=b,y=0,z=0;
    for(int j=1;j<=33;j+=2){
        y+=2*l/j;z+=(2*h+j-1)/j;
        l=dn(dn(l,a),a);h=up(up(h,b),b);
    }
    return {y-k*69314718055995LL,z+1-k*69314718055994LL};
}
Interval F(I x){
    if(x==S)return {0,0};
    auto a=logUnit(x),b=logUnit(S-x);
    return {-a.h+dn(-b.h,S-x,x),-a.l+up(-b.l,S-x,x)};
}
constexpr int L=N/1000;
I n,P,w,T,c,lambda_,mu,charge;
int tag;
struct Node{
    int x;
    I f,g,gl;
    Node(int i):x(i){
        if(i<L){f=g=gl=0;return;}
        I y=I(i)*(S/N);
        f=F(y).h;
        auto t=F(I(i)*i);
        g=t.l;gl=t.h;
    }
    I value() const{return x*(S/N);}
};
// R(r,t) from K positive squares. Lower value and, optionally, derivative bounds.
I calc(I r,I t,I &dl,I &dh){
    I a=dn(r,S,P),b=up(r,S,P),v=a,z=b,s=t,h=t;
    I y=0;dl=dh=0;
    for(I k=1;k<=K;k++){
        I l=max(0LL,v-h),u=max(0LL,z-s),j=k*(k+1);
        y+=dn(l,l)/j;
        dl+=dn(l,l+2*k*v)/j;dh+=(up(u,u+2*k*z)+j-1)/j;
        v=dn(v,a);z=up(z,b);s=dn(s,t);h=up(h,t);
    }
    return dn(r,y);
}
// For r in [0,n], lower R(r,t)+mu*(n-r) by a tangent's minimum.
I tangent(I t){
    I l=0,h=n,dl,dh;
    for(int i=0;i<21;i++){
        I m=(l+h)/2;
        calc(m,t,dl,dh);
        if(dl<mu)l=m;else h=m;
    }
    I a=calc(h,t,dl,dh);
    return a+min(dn(mu,n)-up(h,dh),dn(n-h,dl));
}
I leaves,boxes,bands;
I base(Node a,Node b){
    I simple=dn(w,b.g)-up(T,a.f);
    if(a.x==b.x || b.x==N)return simple;
    // |(w F(x^2)-T F(x))''| <= 12/[x^2(1-x)].
    I d=b.value()-a.value(),s=a.value(),t=b.value();
    I e=up(3*d,d,2*s);
    if(e>S)return simple;
    e=up(e,S,s);
    if(e>S)return simple;
    e=up(e,S,S-t);
    return max(simple,min(dn(w,a.g)-up(T,a.f),dn(w,b.g)-up(T,b.f))-e);
}
bool direct;
void cover(Node a,Node b){
    I s=a.value(),t=b.value(),d=base(a,b),dl,dh;
    I cost=charge>c?-up(charge-c,S-s):dn(c-charge,S-t);
    I x=d+cost;
    if(x<0)x+=tangent(t);
    I y=0;
    if(direct)y=d-up(c,S-s)+calc(n,t,dl,dh);
    if(x>=0 && y>=0){leaves++;return;}
    if(b.x-a.x<=1){
        cerr<<"scalar failure stage "<<tag<<" at "<<a.x<<" first "<<x<<" second "<<y<<endl;
        exit(1);
    }
    Node m((a.x+b.x)/2);cover(a,m);cover(m,b);
}
I D(Node a,Node b){
    if(b.x<=L)return S/5; // includes the limit at zero
    if(a.x>=N-L)return 0;
    return base(a,b)-up(c,S-a.value());
}
I kernel(Node a,Node b){
    if(!a.x || !b.x)return 0;
    return max(0LL,2*F(I(a.x)*b.x).l-a.gl-b.gl);
}
bool certify(Node a,Node b,Node l,Node h,I dv,I slope,int depth){
    // D(u)+(w-n) K(u,v)+(w-n)/n D(v) >= slope*(1-n/(P*u))
    boxes++;
    I offset=dn(slope,n,up(P,b.value()))-slope;
    I lower=D(a,b)+signedDn(dv,w-n,n)+offset;
    if(lower>=0)return true;
    if(l.x>=b.x && l.x>=L)lower+=dn(w-n,kernel(b,l));
    if(h.x<=a.x && a.x>=L)lower+=dn(w-n,kernel(a,h));
    if(lower>=0)return true;
    if(b.x-a.x<=1 || !a.x || a.x>=N-L || depth>23)return false;
    Node m((a.x+b.x)/2);
    return certify(a,m,l,h,dv,slope,depth+1)&&certify(m,b,l,h,dv,slope,depth+1);
}
void band(Node l,Node h,I slope){
    I dv=D(l,h);
    assert(0<=slope&&slope<=S);
    for(auto rng:vector<pair<int,int>>{{0,L},{L,N-L},{N-L,N}}){
        if(!certify(Node(rng.first),Node(rng.second),l,h,dv,slope,0)){
            cerr<<"dual failure stage "<<tag<<" interval "<<l.x<<" "<<h.x<<" slope "<<slope<<endl;
            exit(1);
        }
    }
    ++bands;
}
int main(){
    ifstream slopes("bands.dat");
    int count;
    if(!(cin>>count))return 2;
    for(tag=0;tag<count;tag++){
        if(!(cin>>P>>n>>T>>c>>lambda_>>direct>>charge))return 2;
        w=S-P;
        assert(P>=38*S/100&&P<=42*S/100 && S/5<=n&&n<P && S<=T&&T<=104*S/100 && 0<c&&c<=8*S/100 && lambda_>0&&lambda_<=S/2);
        I A=dn(2*n,n,P)-c;assert(A>0);
        assert(charge>=0);
        assert(charge-c<S/10);
        mu=dn(lambda_,S,w);
        leaves=boxes=bands=0;
        cover(Node(L),Node(N-L));
        if(!direct){
            int i=0,j; I slope;
            while(i<N){
                if(!(slopes>>j>>slope))return 2;
                assert(i<j && j<=N && (i>=L || j==L) && (j<=N-L || i==N-L));
                band(Node(i),Node(j),slope);
                i=j;
            }
        }
        cout<<tag<<" scalar intervals "<<leaves<<" dual bands "<<bands<<" boxes "<<boxes<<endl;
    }
}
