// Phase 19. Standalone checker for cert.txt, see PROOF.md for the reductions.
// No optimizer or reference files are used. The two floating-point routines
// suggest rationals only. All logical tests of inequalities use integers.
#include <algorithm>
#include <array>
#include <atomic>
#include <bit>
#include <cmath>
#include <cctype>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <thread>
#include <vector>
using namespace std;
using Z=int64_t;
using W=__int128_t;
constexpr Z S=Z(1)<<45, U=Z(1)<<40, G=1000000000, P=1000000000000LL;
constexpr Z lim=Z(1)<<61;
[[noreturn]] void fail(const char* why){cerr<<"FAIL "<<why<<endl;exit(1);}
void check(bool b,const char* why){if(!b)fail(why);}
Z readZ(Z l,Z h){
    Z z;
    if (!(cin >> z) || z < l || z > h) fail("token range");
    const int next = cin.peek();
    if (next != char_traits<char>::eof() && !isspace(static_cast<unsigned char>(next)))
        fail("integer separator");
    return z;
}
Z fit(W z){if(z < -W(lim)||z>lim)fail("narrowing");return Z(z);}
Z fl(W a,W b){if(b<=0)fail("denominator");return fit(a/b-(a%b<0));}
Z ce(W a,W b){return -fl(-a,b);}
struct I { Z l=0,r=0; };
I num(Z z){return {z,z};}
I frac(Z a,Z b){return {fl(W(S)*a,b),ce(W(S)*a,b)};}
I operator+(I a,I b){return {fit(W(a.l)+b.l),fit(W(a.r)+b.r)};}
I operator-(I a,I b){return {fit(W(a.l)-b.r),fit(W(a.r)-b.l)};}
I operator*(I a,I b){
    W ll=W(a.l)*b.l,lr=W(a.l)*b.r,rl=W(a.r)*b.l,rr=W(a.r)*b.r;
    return {fit(min({ll,lr,rl,rr})>>45),fit(-((-max({ll,lr,rl,rr}))>>45))};
}
I times(Z n,I a){check(n>=0,"scale");return {fit(W(n)*a.l),fit(W(n)*a.r)};}
const I one=num(S),q=frac(5982945,10000000),mix=frac(1,40),three=frac(3,4);
struct Price{Z A,B; I k()const{return frac(A,4*B);}};
constexpr Price K[2]={{382,125},{17,5}};
constexpr Z epsN=26550632383127709LL;
constexpr W epsD=W(10400)*1000000000000000000LL;
const I epsilon{fl(W(epsN)*S,epsD),ce(W(epsN)*S,epsD)};
const I goal=one+K[0].k()+mix*(one+K[1].k())+epsilon;
constexpr int R=8192;
array<I,R+1> table;
void init(){
    for(int j=0;j<=R;j++){
        I v=frac(j,2*R+j),w=v,a{};
        for(int k=1;k<=39;k+=2){
            a=a+I{fl(w.l,k),ce(w.r,k)};
            w=w*v*v;
        }
        table[j]=times(2,a)+I{0,1};
    }
}
// log(a/2^shift). Mantissa bucket of width 2^-13. Residual atanh
// argument <= 2^-14 so the tail after the linear term is < 6 units.
I logpt(Z a,int shift=40){
    if(a<=0)fail("log input");
    using U64=uint64_t;
    int b=bit_width(U64(a))-1,ex=b-shift;
    U64 m=U64(a)<<(62-b), y=(m>>49)<<49;
    Z w=Z((W(2*S)*(m-y))/(m+y));
    I z=table[(y>>49)-R]+I{w,w+7};
    return ex<0?z-times(-ex,table[R]):z+times(ex,table[R]);
}
I ln(I z){return {logpt(z.l,45).l,logpt(z.r,45).r};}
I root(I x){
    check(x.r>=0,"root");
    auto floor_root=[](W a){
        Z p=0;
        for(Z h=Z(1)<<53;h;h>>=1)if(W(p+h)*(p+h)<=a)p+=h;
        check(W(p+1)*(p+1)>a,"sqrt range");
        return p;
    };
    return {floor_root(W(max<Z>(0,x.l))*S),floor_root(W(x.r)*S)+1};
}
I binary(I x){
    if(x.r==0||x.l==S)return {};
    return I{}-x*ln(x)-(one-x)*ln(one-x);
}
using Vec=vector<I>;
Vec coefficients(int n,bool positive=false){
    Vec a(n);for(auto&x:a)x=frac(readZ(positive?0:-500*P,500*P),P);return a;
}
struct Grid {
    int n; vector<Z> raw; Vec x,h;
    explicit Grid(int n):n(n),raw(n),x(n),h(n){
        for(int i=0;i<n;i++){
            raw[i]=readZ(i?raw[i-1]+1:0,G);
            x[i]=frac(raw[i],G);h[i]=binary(x[i]);
        }
        check(!raw[0]&&raw.back()==G,"mesh endpoints");
    }
};
I poly(const Vec& a,I x,I y,I u,I v){
    return a[0]+a[1]*(x+y)+a[2]*x*y+a[3]*(u+v)+a[4]*(x*v+y*u)+a[5]*u*v;
}
struct Transfer{
    Vec c,v;
    explicit Transfer(int n):c(coefficients(n)),v(coefficients(n)){}
    I at(int i,int j)const{return c[i]+c[j]+v[i]*v[j];}
};
Z meanMin=lim,capMin=lim;
void require_gap(I z,Z& track,const char* why){
    if(z.l<0){cerr<<"slack "<<z.l<<" / 2^45 ";fail(why);}
    track=min(track,z.l);
}
const unsigned workers=clamp(thread::hardware_concurrency(),1u,16u);
template<class Job> void split(int n,Job job){
    atomic<int> next{0};vector<thread> pool;
    for(unsigned w=0;w<workers;w++)pool.emplace_back([&,w]{
        for(;;){int i=next.fetch_add(1);if(i>=n)break;job(i,w);}
    });
    for(auto& t:pool)t.join();
}
// Untrusted proposal for the low range. Any interior dyadic t,s will do
// if their independently evaluated scores pass.
Z interior(double t){
    check(isfinite(t)&&t>=0&&t<=1,"trial");
    return clamp<Z>(Z(t*U+0.5),1,U-1);
}
array<Z,2> propose(double x,double y,double lam,double k){
    double a=x*(1-y),b=y*(1-x),p=(a+b)/(1-x*y),r=a/(a+b);
    auto find_zero=[](auto D){
        double lo=1e-13,hi=1-lo;
        for(int i=0;i<33;i++){double m=(lo+hi)*.5;if(D(m)>0)lo=m;else hi=m;}
        return (lo+hi)*.5;
    };
    auto C=[](double s){
        const double a=1-s*s,b=1-s*(1-s),c=s*(2-s);
        return (a*sqrt(a)+2*b*sqrt(b)+c*sqrt(c))/3;
    };
    auto scale=[&](double t,double c){
        double z=1-t*t,d=t*c,v=z*sqrt(z)+d*d*d;
        return 1.5*lam*t/(k*v*sqrt(max(1e-25,-2*log(v))));
    };
    double s=r,t=p;
    for(int i=0;i<3;i++){
        double c=C(s);
        t=find_zero([&](double u){return p-u+u*(1-u)*scale(u,c)*(sqrt(1-u*u)-u*c*c*c);});
        s=find_zero([&](double v){
            double dc=(1-v)*sqrt(v*(2-v))+(2*v-1)*sqrt(1-v*(1-v))-v*sqrt(1-v*v);
            double w=C(v);
            return p*(r-v)-v*(1-v)*scale(t,w)*t*t*w*w*dc;
        });
    }
    return {interior(t),interior(s)};
}
struct Small {
    I k,l1,l2,l3,gain;
    Small(Price price,Z lambda,double x,double y):k(price.k()){
        auto [T,V]=propose(x,y,double(lambda)/G,double(price.A)/(4*price.B));
        I t=frac(T,U),s=frac(V,U),z=one-s,eta=frac(lambda,G);
        auto cube=[](I a){return a*root(a);};
        I sum=cube(one-s*s)+times(2,cube(one-s*z))+cube(one-z*z);
        I d=t*I{fl(sum.l,3),ce(sum.r,3)};
        I arg=cube(one-t*t)+d*d*d;
        I f=root(I{}-times(2,ln(arg)));
        f.l=max(f.l,root(num(max<Z>(0,2*(S-arg.r)))).l);
        gain=eta*(f-eta);
        l1=ln(t)+ln(s);l2=ln(t)+ln(z);l3=ln(one-t);
    }
    I score(I x,I y,I hx,I hy,I hg)const{
        I tail=x*(one-y)*l1+(one-x)*y*l2+(one-x)*(one-y)*l3;
        return times(2,k)*(hx+hy+tail)+(three-k)*hg+(one-x*y)*gain;
    }
};
void low(){
    Grid base(readZ(2,800));
    Vec sigma=coefficients(base.n,true);
    for(int i=0;i<base.n;i++)
        check(times(10,sigma[i]).r<=(times(9,base.h[i])+base.x[i]).l,"sigma");
    Z count=readZ(1,200),prev=0,corners=0,gap=lim;
    for(int p=0;p<count;p++){
        int n=readZ(2,800);
        Z a=readZ(prev,prev),b=readZ(a+1,G),lambda=readZ(0,G);prev=b;
        Grid g(n);Vec s(n),c=coefficients(10),w=coefficients(n);
        check(includes(g.raw.begin(),g.raw.end(),base.raw.begin(),base.raw.end()),"sigma subdivision");
        int pos=1;
        for(int j=0;j<n;j++){
            Z x=g.raw[j];
            while(x>base.raw[pos])++pos;
            Z l=base.raw[pos-1],r=base.raw[pos];
            s[j]=sigma[pos-1]+frac(x-l,r-l)*(sigma[pos]-sigma[pos-1]);
        }
        Transfer C(n);
        check(c[5].r<=0&&c[9].r<=0,"squares");
        vector<double> mid;
        auto ang=[](Z x){return asin(sqrt(double(x)/G));};
        for(int i=0;i<n;i++){

            I d=c[3]+c[4]*g.x[i]+c[5]*g.h[i]+c[8]*s[i];
            require_gap(K[0].k()+three-d,capMin,"low curvature");
            if(i){double v=sin((ang(g.raw[i])+ang(g.raw[i-1]))/2);mid.push_back(v*v);}
        }
        auto extra=[&](I x,I y,I hx,I hy,I r,I t){
            return c[6]*(r+t)+c[7]*(r*y+t*x)+c[8]*(r*hy+t*hx)+c[9]*r*t;
        };
        for(I e:{frac(1,10000),frac(366,1000)})for(I r:{frac(a,G),frac(b,G)})
            require_gap(poly(c,q,q,e,e)+extra(q,q,e,e,r,r)-goal*e,meanMin,"low mean");
        vector<Z> least(workers,lim);
        split(n-1,[&](int i,unsigned tid){
            for(int j=0;j<=i;j++){
                Small t(K[0],lambda,mid[i],mid[j]),u(K[1],lambda,mid[i],mid[j]);
                for(int r:{i,i+1})for(int l:{j,j+1}){
                    I x=g.x[r],y=g.x[l],hx=g.h[r],hy=g.h[l],xy=x*y,hg{};
                    if(xy.r&&xy.l<S)hg=I{}-xy*(ln(x)+ln(y))-(one-xy)*ln(one-xy);
                    I B=poly(c,x,y,hx,hy)+extra(x,y,hx,hy,s[r],s[l])+w[r]*(y-q)+w[l]*(x-q);
                    I z=C.at(r,l);
                    I h0=t.score(x,y,hx,hy,hg)+mix*z-B,h1=u.score(x,y,hx,hy,hg)-z;
                    if(min(h0.l,h1.l)<0){
                        cerr<<"plane "<<p<<" cell "<<i<<","<<j<<" corner "<<r<<","<<l<<" gaps "<<h0.l<<" "<<h1.l<<endl;
                        fail("low scores");
                    }
                    least[tid]=min({least[tid],h0.l,h1.l});
                }
            }
        });
        gap=min(gap,*min_element(least.begin(),least.end())); corners+=2*n*(n-1);
    }
    check(times(10,frac(prev,G)).l>=(times(9,frac(366,1000))+q).r,"sigma coverage");
    cout<<"Low PASS planes "<<count<<" corners/arm "<<corners<<" min gap "<<gap<<"/2^45"<<endl;
}
// Exact polynomial evaluation in units of 1/(13 * 4 * 10^24).
int exactCount=0,ties=0;
Vec high_coefficients(Z lo,Z hi){
    constexpr W R=2000000, Q=1196589;
    array<Z,6> a;
    Vec c;
    for(Z& z:a){z=readZ(-500*P,500*P);c.push_back(frac(z,P));}
    for(Z e:{lo,hi}){
        W E=W(2000)*e;
        W value=a[0]*R*R+2*Q*R*a[1]+Q*Q*a[2]+2*E*R*a[3]+2*Q*E*a[4]+E*E*a[5];
        W diff=13*(value-W(7241)*1000000000000000000LL*e)-W(5)*epsN*e;
        check(diff>=0,"exact mean");
        ++exactCount;ties+=(diff==0);
    }
    return c;
}
struct Plane{
    Vec c,w,delta,cost;
    Transfer transfer;
    Plane(const Grid& g,Z lo,Z hi):c(high_coefficients(lo,hi)),w(coefficients(g.n)),delta(g.n),cost(g.n),
        transfer(read_tail(g.n,frac(lo,1000),frac(hi,1000))){
        check(c[5].r<=0,"quadratic");
        for(int i=0;i<g.n;i++){
            I d=c[3]+c[4]*g.x[i]+c[5]*g.h[i]+delta[i];
            require_gap(times(2,K[0].k())-d,capMin,"high curvature");
        }

    }
    Transfer read_tail(int n,I lo,I hi){
        Vec pos=coefficients(n,true),neg=coefficients(n,true);
        for(int i=0;i<n;i++){
            delta[i]=pos[i]-neg[i];cost[i]=lo*pos[i]-hi*neg[i];
        }
        return Transfer(n);
    }
    I value(const Grid&g,int i,int j)const{
        I x=g.x[i],y=g.x[j],u=g.h[i],v=g.h[j];
        return poly(c,x,y,u,v)+w[i]*(y-q)+w[j]*(x-q)+delta[i]*v+delta[j]*u-cost[i]-cost[j];
    }
};
constexpr Z F=100000000;
struct Cell{
    array<Z,4> z;
    Z splitpoint,amp,feature;
    vector<Z> fee;
    Cell(){
        for(Z& a:z)a=readZ(1,2*U);
        splitpoint=readZ(0,U-1);amp=readZ(0,1024);feature=readZ(-F,F);
        check(!amp||splitpoint,"empty signal");
    }
};
using Six=array<Z,6>;
Six weights(const Cell& x,const Cell& y){
    const Z m=x.amp*y.amp,den=1<<20;
    // overlap of the two unsmoothed densities equals U*n/d.
    auto combine=[&](Z a,Z b,Z n,W d){
        W xy=W(a)*b;
        Z base=ce(xy,U);
        if(!m)return base;
        return ce(W(den-m)*base+W(m)*ce(xy*n,d),den);
    };
    auto cross=[&](const Cell& a,const Cell& b){
        return combine(a.z[1]+a.z[2],b.z[3],max<Z>(0,a.splitpoint-b.splitpoint),W(a.splitpoint)*(U-b.splitpoint));
    };
    Z lo=min(x.splitpoint,y.splitpoint),hi=max(x.splitpoint,y.splitpoint);
    Six a;
    a[0]=ce(W(x.z[0])*y.z[0],U);
    a[1]=fit(W(cross(x,y))+cross(y,x)+combine(x.z[3],y.z[3],1,U-lo));
    for(int j=0;j<4;j++)a[2+j]=combine(x.z[1+j/2],y.z[1+j%2],1,hi);
    return a;
}
Z hdown(Z t){
    if(t==0||t==U)return 0;
    return fl(-W(t)*logpt(t).r-W(U-t)*logpt(U-t).r,U);
}
struct Stats{
    Z pairs=0,boxes=0,slack=lim;
    int depth=0;
};
using Guess=array<double,4>;
struct Norm {
    Six mass,logmass;
    Z A,B,threshold,tilt;
    Stats& stats;
    Norm(const Cell& x,const Cell& y,Price k,Stats& s):mass(weights(x,y)),A(k.A),B(k.B),stats(s){
        Z v=lim;
        for(size_t i=0;i<x.fee.size();++i)v=min(v,fit(W(x.fee[i])+y.fee[i]));
        threshold=fit(W(2*B)*v);
        tilt=ce(W(A)*S*x.feature*y.feature,W(F)*F);
        for(int j=0;j<6;j++)logmass[j]=fit(W(A)*logpt(mass[j]).r);
    }
    // Untrusted trial points for the entropy tangents.
    Guess propose_m(Guess v,Z odds,int it)const{
        for(int t=0;t<it;t++){
            double sum=double(mass[1]);
            for(int j=0;j<4;j++){
                double r=(double(odds)/U+v[j])/max(1.e-16,1.-v[j]);
                v[j]=mass[j+2]*pow(r,double(B)/A);
                sum+=v[j];
            }
            for(double& r:v)r/=sum;
        }
        return v;
    }
    bool box(Z l,Z r,Z hl,Z hr,Guess v,int depth){
        stats.boxes++;stats.depth=max(depth,stats.depth);
        Z mid=(l+r)/2;
        Z odds=Z(min<W>(lim-U,W(mid)*U/(U-mid)));
        check(odds>0&&odds<=lim-U,"tangent odds");
        v=propose_m(v,odds,depth<4?4:depth<9?7:depth<14?14:depth<18?32:90);
        Z room=U;
        W a=W(logmass[0])-W(4*B)*logpt(odds).l;
        W b=tilt,top=-W(lim)*16;
        for(int j=0;j<4;j++){
            Z count=min(room-(4-j),interior(1.e-11+(1.-8.e-11)*v[j]));
            check(count>0&&count<room,"tangent vector");
            room-=count;
            I tail=logpt(U-count);
            Z plus=logpt(odds+count).r;
            a+=W(B)*plus;b+=W(B)*tail.r;
            top=max(top,W(logmass[j+2])-W(A)*logpt(count).l+W(B)*(plus-tail.l));
        }
        b+=max(top,W(logmass[1])-W(A)*logpt(room).l);
        auto margin=[&](Z x,Z e){
            return W(U)*(W(threshold)+W(4*B-A)*e)-x*a-(U-x)*b;
        };
        W gap=min(margin(l,hl),margin(r,hr));
        if(gap>=0){
            if(gap<W(stats.slack)*U)stats.slack=Z(gap/U);
            return true;
        }
        if(depth==31){
            cerr<<"box endpoints "<<l<<' '<<r<<" /2^40 gap "<<fl(gap,U)<<"/2^45"<<endl;
            return false;
        }
        Z hm=hdown(mid);
        return box(l,mid,hl,hm,v,depth+1)&&box(mid,r,hm,hr,v,depth+1);
    }
};
I value(Price k,I x,I y,I delta,const array<I,4>& lz){
    array<I,4> p={x*y+delta,x*(one-y)-delta,(one-x)*y-delta,(one-x)*(one-y)+delta};
    I out{};
    for(int t=0;t<4;t++){
        I a={max<Z>(0,p[t].l),min(S,p[t].r)};
        check(a.l<=a.r,"probability");
        out=out+a*lz[t];
        // Only the lower endpoint of out will be used. The omitted
        // term -a log(a) at an uncertain boundary is nonnegative.
        if(a.l&&a.r<S)out=out-a*ln(a);
    }
    return times(2,k.k())*out;
}
void high(const Grid&g,const vector<Plane>& planes,int arm,Z rho,Z start,Z end){
    const I d=frac(31,50),scale=frac(2500*rho,1000*31*19);
    Vec height;
    for(int i=0;i<g.n;i++)height.push_back(g.raw[i]<=620000000?g.x[i]*(one-d):d*(one-g.x[i]));
    vector<Cell> cells;
    for(int i=0;i<g.n-1;i++)for(int j=0;j<=i;j++){
        Cell& t=cells.emplace_back();
        array<I,4> lz;
        for(int a=0;a<4;a++)lz[a]=logpt(t.z[a]);
        t.fee.assign(planes.size(),lim);
        for(int a:{i,i+1})for(int b:{j,j+1}){
            I delta=arm?scale*height[a]*height[b]:I{};
            I J=value(K[arm],g.x[a],g.x[b],delta,lz);
            for(size_t l=0;l<planes.size();l++){
                I z=planes[l].transfer.at(a,b);
                I fee=arm?J-z:J+mix*z-planes[l].value(g,a,b);
                t.fee[l]=min(t.fee[l],fee.l);
            }
        }
    }
    int n=int(cells.size());
    vector<Stats> local(workers);
    split(n,[&](int i,unsigned w){
        for(int j=0;j<=i;j++){
            Norm test(cells[i],cells[j],K[arm],local[w]);
            if(!test.box(0,U,0,0,{.15,.15,.15,.15},0)){
                cerr<<"start "<<start<<" arm "<<arm<<" cells "<<i<<" "<<j<<endl;
                fail("norm");
            }
            ++local[w].pairs;
        }
    });
    Stats all;
    for(Stats a:local){
        all.pairs+=a.pairs;all.boxes+=a.boxes;
        all.depth=max(all.depth,a.depth);all.slack=min(all.slack,a.slack);
    }
    check(all.pairs==Z(n)*(n+1)/2,"pair count");
    cout<<"High PASS "<<start<<".."<<end<<"/1000 arm "<<arm<<" cells "<<n<<" pairs "<<all.pairs
        <<" boxes "<<all.boxes<<" depth "<<all.depth<<" min scaled tangent gap "<<all.slack<<"/2^45"<<endl;
}
int main(){
    for(Price k:K)check(3*k.B<=k.A&&k.A<=4*k.B,"price");
    init();low();
    Z end=366;
    for(Z b=readZ(1,100);b>0;b--){
        Z n=readZ(2,250),rho=readZ(0,1000),m=readZ(1,100);
        Grid g(n);
        check(binary_search(g.raw.begin(),g.raw.end(),620000000),"kink");
        Z start=end;
        vector<Plane> planes;
        while(m--){
            Z a=readZ(end,end);
            end=readZ(a+1,1000);
            planes.emplace_back(g,a,end);
        }
        for(int arm:{0,1})high(g,planes,arm,rho,start,end);
    }
    check(binary(q).r<=frac(end,1000).l,"Jensen range");
    cin>>ws;check(cin.eof(),"extra data");
    cout<<"PASS q=5982945/10000000 s=1/40 epsilon=26550632383127709/10400000000000000000000"
        <<"\nHigh exact endpoints "<<exactCount<<" equalities "<<ties<<" min low mean gap "<<meanMin<<"/2^45 min curvature gap "<<capMin<<"/2^45"<<endl;
}
