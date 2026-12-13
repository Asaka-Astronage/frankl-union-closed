// Independent audit of the normalized-score certificate. C++20, macOS.
// Only the search for feasible trial arguments uses floating point.
#include <CommonCrypto/CommonDigest.h>
#include <algorithm>
#include <array>
#include <bit>
#include <charconv>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <sstream>
#include <string>
#include <thread>
#include <vector>
using namespace std;
using Int = int64_t;
using Big = __int128;
using Nat = uint64_t;
constexpr Int unit=1LL<<48, cap=1LL<<61, mesh=1000000000, decimalScale=1000000000000LL;
constexpr Int alphabet=1LL<<40;
constexpr Int epsNum=26550632383127709LL;
constexpr Big epsDen=Big(104)*1000000000000000000LL*100;
[[noreturn]] void reject(const string& s) {
    fprintf(stderr,"REJECT %s\n",s.c_str()); fflush(stderr); _Exit(2);
}
inline void demand(bool test,const char *s) { if(!test) reject(s); }
inline Int narrow(Big n) {
    if(n>cap || n< -cap) reject("overflow guard");
    return Int(n);
}
Int floorRat(Big n, Big d) {
    demand(d>0,"denominator");
    return narrow(n<0 ? -1-((-1-n)/d) : n/d);
}
Int upPos(Big n,Big d) {
    demand(n>=0 && d>0, "positive ratio");
    return narrow((n+d-1)/d);
}
struct Iv {
    Int lo=0,hi=0;
    Iv()=default;
    Iv(Int l,Int h):lo(l),hi(h) { demand(l>=-cap && h<=cap && l<=h,"bad interval"); }
    static Iv rat(Big n,Big d=1) {
        demand(-Big(cap)*cap/unit<n && n<Big(cap)*cap/unit, "fraction guard");
        Big x=n*unit;
        return {floorRat(x,d),-floorRat(-x,d)};
    }
    Iv operator-() const {return {-hi,-lo};}
    Iv operator+(Iv v) const {return {lo+v.lo,hi+v.hi};}
    Iv operator-(Iv v) const {return *this + (-v);}
    Iv operator*(Iv v) const {
        Big a=lo,b=hi;
        Big l=min(a*(lo<0?v.hi:v.lo),b*(hi<0?v.hi:v.lo));
        Big h=max(a*(lo<0?v.lo:v.hi),b*(hi<0?v.lo:v.hi));
        return {narrow(l>>48),narrow((h+unit-1)>>48)};
    }
    Iv over(int n)const {return {floorRat(lo,n),-floorRat(-hi,n)};}
    Iv times(int n)const {
        demand(n>=0,"negative factor");
        return {narrow(Big(lo)*n),narrow(Big(hi)*n)};
    }
};
const Iv one=Iv::rat(1), half3=Iv::rat(3,4), omit=Iv::rat(1196589,2000000),
    goal=Iv::rat(7241,4000)+Iv::rat(epsNum,epsDen);
const Iv price[]={Iv::rat(191,250),Iv::rat(17,20)};

// log(1+j/4096) via -log(1-u), u=j/(4096+j), at guard scale 2^60.
// The stored sum is low by <401 guard units (see AUDIT_REPORT).
struct Anchor { Int base; Nat reciprocal; };
Anchor tab[4097];
void makeTable() {
    constexpr Big guard=Big(1)<<60;
    for(int j=0;j<=4096;j++){
        Big v=guard*j/(4096+j), p=v, sum=0;
        for(int n=1;n<=80;n++) {sum+=p/n; p=(p*v)>>60;}
        tab[j]={narrow(sum>>12),Nat((Big(1)<<74)/(4096+j))};
    }
}
// Bound the residual by a cubic log1p with a one-sided Taylor remainder.
inline Iv logScaled(Int x,int bits) {
    demand(x>0 && x<=cap,"log argument");
    int order=63-countl_zero(Nat(x)), e=order-bits;
    Nat m=Nat(x)<<(62-order);
    auto [base,recip]=tab[(m>>50)-4096];
    Int z=Int((Big(m% (Nat(1)<<50))*recip)>>76);
    Int z2=Int(Big(z)*z>>48), z3=Int(Big(z2)*z>>48);
    Int v=base+e*tab[4096].base+z-z2/2+z3/3;
    return {v-2+2*min(e,0),v+6+2*max(e,0)};
}
Iv logarithm(Iv v) {return {logScaled(v.lo,48).lo,logScaled(v.hi,48).hi};}
Int integerRoot(Int scaled){
    if(scaled==0)return 0;
    demand(scaled>0 && scaled<=cap,"root input");
    Big n=Big(scaled)*unit;
    Big x=Big(1)<<((bit_width(Nat(scaled))+49)/2);
    while(true) {
        Big y=(x+n/x)/2;
        if(y>=x)break;
        x=y;
    }
    demand(x*x<=n && n<(x+1)*(x+1),"root bracket");
    return narrow(x);
}
Iv radical(Iv a) {
    demand(a.hi>=0,"negative square");
    Int h=integerRoot(a.hi);
    return {integerRoot(max<Int>(0,a.lo)),h+(Big(h)*h<Big(a.hi)*unit)};
}
Iv entropy(Iv p){
    demand(p.lo>=0 && p.hi<=unit,"entropy domain");
    if(p.hi==0 || p.lo==unit)return {};
    return -(p*logarithm(p)+(one-p)*logarithm(one-p));
}
string digits(Big n) {
    if(n<0)return "-"+digits(-n);
    if(n<10)return string(1,char('0'+n));
    return digits(n/10)+char('0'+n%10);
}
struct Stream {
    string data; size_t pos=0, count=0;
    explicit Stream(const char* name) {
        ifstream file(name,ios::binary);
        demand(file.good(),"open");
        ostringstream buf;buf<<file.rdbuf();data=buf.str();
        demand(!data.empty() && data.size()<16000000,"input length");
    }
    bool space()const {return data[pos]==' '||(data[pos]>='\t'&&data[pos]<='\r');}
    void skip(){while(pos<data.size()&&space())++pos;}
    Int pull(Int low,Int high,const char* what="number") {
        skip();Int v=0;
        auto t=from_chars(data.data()+pos,data.data()+data.size(),v);
        pos=t.ptr-data.data();
        if(t.ec!=errc{}||v<low||v>high||(pos<data.size()&&!space()))
            reject(string(what)+" token "+to_string(count+1));
        ++count;return v;
    }
    void digest() {
        skip(); demand(pos==data.size(),"trailing data");
        unsigned char h[32];CC_SHA256(data.data(),CC_LONG(data.size()),h);
        string actual;
        for(unsigned c:h)for(int d:{4,0})actual+="0123456789abcdef"[(c>>d)&15];
        cout<<"SHA256 "<<actual<<" integers "<<count<<endl;
        demand(actual=="33eba76aad419539d40186a8a0fb6f0be4e397a2107e9542b7253bfbb47f94b9","digest");
    }
};
using Row=vector<Iv>;
Row fields(Stream& s,int n,bool nonneg=false) {
    Row out;
    for(int j=0;j<n;++j)out.push_back(Iv::rat(s.pull(nonneg?0:-500*decimalScale,500*decimalScale),decimalScale));
    return out;
}
struct Mesh {
    vector<Int> raw;
    Row x,h;
    Mesh(Stream& s,int n) {
        Int last=-1;
        for(int j=0;j<n;j++){
            last=s.pull(last+1,mesh,"node order");raw.push_back(last);
            x.push_back(Iv::rat(last,mesh));h.push_back(entropy(x.back()));
        }
        demand(raw.front()==0&&last==mesh,"mesh endpoints");
    }
};
struct Terms {
    Row c,w,u,v;
    Iv base(Iv x,Iv y,Iv a,Iv b)const {
        return (c[0]+c[2]*(x*y)+c[5]*(a*b))+(c[3]*(a+b)+c[1]*(x+y))+c[4]*(x*b+y*a);
    }
    Iv centered(const Mesh& m,int i,int j)const{
        return w[i]*(m.x[j]-omit)+w[j]*(m.x[i]-omit);
    }
    Iv transfer(int i,int j)const{return v[i]*v[j]+(u[i]+u[j]);}
};
struct Low : Terms {
    Mesh m; Int lambda;
    Row sig;
    Low(Stream& s,int n,Int lam):m(s,n),lambda(lam){
        c=fields(s,10); w=fields(s,n); u=fields(s,n); v=fields(s,n);
        demand(c[5].hi<=0&&c[9].hi<=0,"low squares");
    }
    Iv rhs(Iv x,Iv y,Iv a,Iv b,Iv r,Iv t)const {
        return base(x,y,a,b)+c[6]*(r+t)+c[7]*(x*t+y*r)+c[8]*(a*t+b*r)+c[9]*(r*t);
    }
};
void record(Int& a,Iv v,const char* why){
    if(v.lo<0)reject(string(why)+" slack "+to_string(v.lo));
    a=min(a,v.lo);
}
vector<Low> readLow(Stream& s) {
    int size=s.pull(2,800);
    Mesh m(s,size);Row sig=fields(s,size,true);
    Int env=cap,curv=cap,mean=cap;
    for(int i=0;i<size;i++)record(env,m.x[i]+m.h[i].times(9)-sig[i].times(10),"sigma envelope");
    int count=s.pull(1,200);Int end=0;
    vector<Low> tables;
    for(int z=0;z<count;z++){
        int n=s.pull(2,800);
        Int begin=s.pull(end,end,"low continuity");
        end=s.pull(begin+1,mesh);
        Low& l=tables.emplace_back(s,n,s.pull(0,mesh));
        for(auto x:m.raw)demand(binary_search(l.m.raw.begin(),l.m.raw.end(),x),"refinement");
        for(int i=0;i<n;i++){
            Int x=l.m.raw[i];
            int r=lower_bound(m.raw.begin(),m.raw.end(),x)-m.raw.begin();
            if(m.raw[r]==x)l.sig.push_back(sig[r]);
            else{
                Int span=m.raw[r]-m.raw[r-1];
                l.sig.push_back(Iv::rat(m.raw[r]-x,span)*sig[r-1]+Iv::rat(x-m.raw[r-1],span)*sig[r]);
            }
            Iv t=l.c[3]+l.c[4]*l.m.x[i]+l.c[5]*l.m.h[i]+l.c[8]*l.sig[i];
            record(curv,Iv::rat(1514,1000)-t,"low curvature");
        }
        for(Int x:{begin,end})for(Int y:{1,3660}){
            auto a=Iv::rat(y,10000),r=Iv::rat(x,mesh);
            record(mean,l.rhs(omit,omit,a,a,r,r)-goal*a,"low mean");
        }
    }
    demand(end>=389229450 && size==155 && count==24,"low coverage");
    cout<<"low nodes "<<size<<" planes "<<count<<" sigmaEnd "<<end
        <<" envelope "<<env<<" curvature "<<curv<<" mean "<<mean<<endl;
    return tables;
}
struct Plane:Terms {
    Row pos,neg;
    Iv left,right;
    Iv value(const Mesh& m,int i,int j)const{
        Iv a=m.h[i], b=m.h[j];
        return base(m.x[i],m.x[j],a,b)+centered(m,i,j)
             +pos[i]*(b-left)+pos[j]*(a-left)+neg[i]*(right-b)+neg[j]*(right-a);
    }
};
struct Tile {
    array<Int,4> label;
    Int cut,gamma,feature;
    vector<Int> debit;
};
struct Block {
    int start,stop,rate;
    Mesh m;
    vector<Plane> planes;
    array<vector<Tile>,2> tiles;
    Block(Stream& s,int n):m(s,n){}
};
void exactEndpoints(const array<Int,6>& a,Int l,Int r,int& zeros,Big& smallest){
    // Convert each monomial independently to a common rational denominator.
    constexpr Big scale=epsDen*5000, Q=1196589, R=2000000;
    for(Big e:{Big(l),Big(r)}){
        Big val=a[0]*(scale/decimalScale)+2*a[1]*Q*(scale/(decimalScale*R))
            +a[2]*Q*Q*(scale/(decimalScale*R*R))+2*a[3]*e*(scale/(Big(decimalScale)*1000))
            +2*a[4]*Q*e*(scale/(Big(decimalScale)*R*1000))+a[5]*e*e*(scale/(Big(decimalScale)*1000000));
        Big gap=val-(7241*(scale/4000000)+epsNum*(scale/(epsDen*1000)))*e;
        if(gap<0) reject("exact mean e="+digits(e)+" diff="+digits(gap));
        if(gap==0){
            ++zeros;cout<<"exact zero plane "<<l<<".."<<r<<" at "<<digits(e)<<" value "<<digits(val)<<endl;
        } else smallest=min(gap,smallest);
    }
}
vector<Block> readHigh(Stream& s){
    int count=s.pull(1,100),end=366,tot=0,zeros=0;
    vector<Block> out;
    Int curvature=cap;
    Big positive=Big(1)<<125;
    for(int z=0;z<count;z++){
        int n=s.pull(2,250),rate=s.pull(0,1000),k=s.pull(1,100);
        Block& b=out.emplace_back(s,n);
        b.rate=rate;b.start=end;
        const auto& m=b.m;
        demand(find(m.raw.begin(),m.raw.end(),620000000)!=m.raw.end(),"missing pivot");
        for(int j=0;j<k;j++){
            Int l=s.pull(end,end,"high continuity");
            end=s.pull(l+1,1000);
            auto& t=b.planes.emplace_back();
            array<Int,6> a;
            for(auto& v:a){v=s.pull(-500*decimalScale,500*decimalScale);t.c.push_back(Iv::rat(v,decimalScale));}
            exactEndpoints(a,l,end,zeros,positive);++tot;
            demand(a[5]<=0,"high quadratic");
            t.left=Iv::rat(l,1000); t.right=Iv::rat(end,1000);
            t.w=fields(s,n);t.pos=fields(s,n,true);t.neg=fields(s,n,true);
            t.u=fields(s,n);t.v=fields(s,n);
            for(int h=0;h<n;h++){
                Iv v=t.c[3]+t.c[4]*m.x[h]+t.c[5]*m.h[h]+t.pos[h]-t.neg[h];
                record(curvature,Iv::rat(191,125)-v,"high curvature");
            }
        }
        b.stop=end;
        for(auto& group:b.tiles){
            group.resize(n*(n-1)/2);
            for(auto& t:group) {
                for(auto& v:t.label)v=s.pull(1,2*alphabet);
                t.cut=s.pull(0,alphabet-1); t.gamma=s.pull(0,1024);
                t.feature=s.pull(-100000000,100000000);
                demand(t.cut||!t.gamma,"invalid density");
            }
        }
    }
    demand(count==4 && tot==34 && zeros==1 && end==674 && entropy(omit).hi<=Iv::rat(end,1000).lo,"high coverage");
    for(auto& b:out) {
        int rate=b.stop<=530?0:b.start>=570?225:115;
        demand(rate==b.rate && !(b.start<530&&b.stop>530) && !(b.start<570&&b.stop>570),"rate schedule");
    }
    cout<<"high planes "<<tot<<" ties "<<zeros<<" smallestPositive "<<digits(positive)
        <<"/"<<digits(epsDen*5000)<<" curvature "<<curvature<<" Jensen "<<Iv::rat(end,1000).lo-entropy(omit).hi<<endl;
    return out;
}
constexpr unsigned workers=16;
template<class Work> void batch(Work fn){
    vector<thread> handles;
    for(int k=0;k<int(workers);k++)handles.emplace_back(fn,k);
    for(auto& t:handles)t.join();
}
// Low proposals solve the two first order conditions by coordinate sweeps.
// The midpoints are in the variance-stabilizing coordinate.
constexpr Int priorDen=1LL<<46;
array<Int,2> suggest(double x,double y,double weight,double k,int steps) {
    double l=x*(1-y),h=y*(1-x),joint=(l+h)/(1-x*y),first=l/(l+h);
    auto factor=[](double v){
        auto f=[](double b){return pow(1-b,1.5);};
        return (f(v*v)+f((1-v)*(1-v))+2*f(v*(1-v)))/3;
    };
    auto solve=[](auto d){
        double low=0,high=1;
        for(int i=0;i<39;i++) {
            double x=midpoint(low,high);
            if(d(x)>0)low=x;else high=x;
        }
        return midpoint(low,high);
    };
    double s=first,t=joint;
    auto gain=[&](double v,double w){
        double a=1-v*v, b=v*w;
        double z=a*sqrt(a)+b*b*b;
        return 3*weight/(2*k*z*sqrt(max(1e-30,-2*log(z))));
    };
    for(int rep=0;rep<steps;rep++){
        double c=factor(s);
        t=solve([&](double a){
            return joint-a+a*a*(1-a)*gain(a,c)*(sqrt(1-a*a)-a*c*c*c);
        });
        s=solve([&](double b){
            double c=factor(b),q=1-b;
            double deriv=q*sqrt(1-q*q)-b*sqrt(1-b*b)+(b-q)*sqrt(1-b*q);
            return joint*(first-b)-gain(t,c)*t*t*t*c*c*b*q*deriv;
        });
    }
    auto quantize=[](double x){
        demand(isfinite(x)&&x>=0&&x<=1,"low proposal");
        return clamp<Int>(llround(x*priorDen),1,priorDen-1);
    };
    return {quantize(t),quantize(s)};
}
struct Trial {
    Iv common,ratio,reversed,other,reward;
    Trial(array<Int,2> args,Int lam) {
        auto [a,b]=args;
        demand(0<a&&a<priorDen&&0<b&&b<priorDen,"bad prior");
        Iv p=Iv::rat(a,priorDen),r=Iv::rat(b,priorDen),s=one-r;
        common=logarithm(p);ratio=logarithm(r);reversed=logarithm(s);other=logarithm(one-p);
        auto pow3half=[](Iv v){return radical(v)*v;};
        Iv c=(pow3half(one-r*r)+pow3half(one-s*s)+pow3half(one-r*s).times(2)).over(3);
        Iv pc=p*c;
        Iv value=pc*pc*pc+pow3half(one-p*p);
        Iv square=(-logarithm(value)).times(2);
        square.lo=max(square.lo,2*(unit-value.hi));
        Iv lambda=Iv::rat(lam,mesh);
        reward=(radical(square)-lambda)*lambda;
    }
    Iv score(int a,Iv x,Iv y,Iv marginal,Iv h)const {
        Iv left=x*(one-y),right=y*(one-x);
        Iv mixed=common*(left+right)+ratio*left+reversed*right;
        Iv inside=marginal+mixed+other*((one-x)*(one-y));
        return inside*price[a].times(2)-h*(price[a]-half3)+reward*(one-x*y);
    }
};
void checkLow(const vector<Low>& tables){
    struct Min {Int tested=0,retry=0;Int margin[2]={cap,cap};};
    array<Min,workers> result;
    batch([&](int worker){
        auto& stat=result[worker];
        for(const Low& l:tables){
            auto& g=l.m;
            vector<double> mid;
            for(size_t k=1;k<g.raw.size();k++){
                double a=double(g.raw[k-1])/mesh,b=double(g.raw[k])/mesh;
                double s=sqrt(a*(1-b))+sqrt(b*(1-a));
                double c=sqrt(a*b)+sqrt((1-a)*(1-b));
                double cosine=c-2*sqrt(a*b); mid.push_back(cosine<0?(1-cosine)/2:s*s/(2*(1+cosine)));
            }
            for(size_t i=worker;i<mid.size();i+=workers)for(size_t j=0;j<=i;j++){
                struct Vertex{Iv x,y,marg,h,sub[2];};
                array<Vertex,4> bound;
                for(int corner=0;corner<4;corner++){
                    int a=i+(corner&1),b=j+(corner>>1);
                    Iv x=g.x[a],y=g.x[b],z=x*y,h;
                    if(z.hi!=0&&z.lo!=unit)
                        h=-(z*(logarithm(x)+logarithm(y))+(one-z)*logarithm(one-z));
                    Iv target=l.rhs(x,y,g.h[a],g.h[b],l.sig[a],l.sig[b])+l.centered(g,a,b);
                    Iv move=l.transfer(a,b);
                    bound[corner]={x,y,g.h[a]+g.h[b],h,{target-move.over(40),move}};
                }
                for(int arm:{0,1}){
                    Int best=-cap;
                    for(int steps:{5,4,3,2}) {
                        auto arg=suggest(mid[i],mid[j],double(l.lambda)/mesh,arm?.85:.764,steps);
                        Trial trial(arg,l.lambda);
                        Int least=cap;
                        for(auto& u:bound){
                            Iv slack=trial.score(arm,u.x,u.y,u.marg,u.h)-u.sub[arm];
                            least=min(least,slack.lo);
                        }
                        best=max(best,least);
                        if(least>=0)break;
                        stat.retry++;
                    }
                    if(best<0)reject("no low prior at "+to_string(i)+","+to_string(j));
                    stat.margin[arm]=min(stat.margin[arm],best);
                }
                stat.tested+=4;
            }
        }
    });
    Min total;
    for(auto& r:result){
        total.tested+=r.tested;total.retry+=r.retry;
        for(int a:{0,1})total.margin[a]=min(total.margin[a],r.margin[a]);
    }
    demand(total.tested==2767448,"low visits");
    cout<<"low corners/arm "<<total.tested<<" score margins "<<total.margin[0]<<" "<<total.margin[1]<<" retries "<<total.retry<<endl;
}
// High probabilities: compute the rational numerators BEFORE enclosing them.
// Two stages of long division avoid multiplying a 79-bit denominator by unit.
Iv probability(Big n,Big d) {
    demand(0<=n && n<=d && d<(Big(1)<<80),"Frechet");
    Big a=n*(1<<24);
    Big rest=(a%d)*(1<<24);
    Int base=narrow((a/d)*(1<<24)+rest/d);
    return {base,base+(rest%d!=0)};
}
Iv highScore(Int x,Int y,int rate,int arm,const Tile& t){
    constexpr Big common=589000,den=common*mesh*mesh;
    auto profile=[](Int a){return min(19*a,31*(mesh-a));};
    Big z=common*x*y+Big(rate)*profile(x)*profile(y);
    Big l=common*x*mesh-z, r=common*y*mesh-z;
    Big counts[]={z,l,r,den-z-l-r};
    Iv sum;
    for(int j=0;j<4;j++){
        Iv p=probability(counts[j],den);
        Iv contribution=logScaled(t.label[j],40);
        if(p.lo>0)contribution=contribution-logarithm(p);
        sum=sum+p*contribution;
    }
    return sum*price[arm].times(2);
}
void account(Block& b,int arm) {
    auto& rows=b.tiles[arm];
    auto& g=b.m;
    size_t id=0;
    Int bottom=cap,top=-cap,allOne=cap;
    size_t tight=0;
    for(size_t i=1;i<g.raw.size();i++)for(size_t j=1;j<=i;j++,id++) {
        Tile& t=rows.at(id);
        t.debit.resize(b.planes.size(),cap);
        for(int r:{int(i)-1,int(i)})for(int c:{int(j)-1,int(j)}) {
            Iv score=highScore(g.raw[r],g.raw[c],arm?b.rate:0,arm,t);
            for(size_t k=0;k<t.debit.size();k++) {
                auto& plane=b.planes[k];
                Iv shift=plane.transfer(r,c);
                Iv sub=arm?shift:plane.value(g,r,c)-shift.over(40);
                t.debit[k]=min(t.debit[k],(score-sub).lo);
            }
        }
        for(Int d:t.debit){
            top=max(top,d);bottom=min(bottom,d);
            Iv cost=price[arm].times(2)*logScaled(t.label[0],40);
            if(d-cost.hi<allOne){allOne=d-cost.hi;tight=id;}
        }
    }
    demand(id==rows.size(),"cell count");
    cout<<"fees "<<b.start<<" arm "<<arm<<" range "<<bottom<<" "<<top<<" minOne "<<allOne<<" cell "<<tight<<endl;
}
// Sum the nine nonzero label products individually at 2^46.
// The order below is four singletons, empty pattern, full pattern.
using Mass=array<Int,6>;
Mass pattern(const Tile& a,const Tile& b) {
    Mass coef{};
    Int mix=a.gamma*b.gamma;
    for(int i=1;i<4;i++)for(int j=1;j<4;j++){
        Big product=Big(a.label[i])*b.label[j];
        Int flat=narrow((product+((Big(1)<<34)-1))>>34);
        Int piece=flat;
        if(mix){
            Int n=1;Big d;
            if(i!=3 && j!=3)d=max(a.cut,b.cut);
            else if(i==3 && j==3)d=alphabet-min(a.cut,b.cut);
            else{
                Int lower=i==3?b.cut:a.cut,upper=i==3?a.cut:b.cut;
                n=max<Int>(0,lower-upper);d=Big(lower)*(alphabet-upper);
            }
            demand(d>0,"overlap denominator");
            Big h=product*n;
            Int pure=narrow(64*(h/d)+upPos((h%d)*64,d));
            piece=upPos(Big(mix)*pure+Big(1048576-mix)*flat,1048576);
        }
        int slot=i==3||j==3?4:2*(i-1)+(j-1);
        coef[slot]=narrow(Big(coef[slot])+piece);
    }
    coef[5]=upPos(Big(a.label[0])*b.label[0],Big(1)<<34);
    return coef;
}
constexpr Int refScale=1LL<<41, domain=1LL<<35;
Int lowerEntropy(Int t) {
    if(t==0||t==domain)return 0;
    Big a=-Big(t)*logScaled(t,35).hi-Big(domain-t)*logScaled(domain-t,35).hi;
    return narrow(a>>35);
}
struct Counts {
    Int pairs=0,visits=0,worst=cap;
    int depth=0,x=-1,y=-1;
};
using Proposal=array<double,4>;
struct Bound {
    Mass raw; array<Big,6> logs;
    int a,b;
    Big limit, boost;
    Counts& info;
    Bound(const Tile& first,const Tile& second,int arm,Counts& track)
        :raw(pattern(first,second)),a(arm?17:382),b(arm?5:125),info(track) {
        Int v=cap;
        for(size_t j=0;j<first.debit.size();j++)
            v=min(v,narrow(Big(first.debit[j])+second.debit[j]));
        limit=Big(v)*(2*b);
        boost=-floorRat(-Big(unit)*a*first.feature*second.feature,10000000000000000LL);
        for(int j=0;j<6;j++)logs[j]=Big(logScaled(raw[j],46).hi)*a;
    }
    // Search only. Starting from the parent, iterate the stationary equation
    // for the five-way split with a convergence cutoff.
    void refine(Proposal& v,Int odds,int depth)const {
        double t=double(odds)/refScale;
        int budget=depth<5?5:depth<10?9:depth<15?20:depth<19?45:110;
        for(int it=0;it<budget;it++){
            double total=raw[4];
            Proposal w;
            for(int j=0;j<4;j++){
                double ratio=(t+v[j])/max(1-v[j],1e-18);
                w[j]=double(raw[j])*pow(ratio,double(b)/a);
                total+=w[j];
            }
            double change=0;
            for(int j=0;j<4;j++){
                double f=w[j]/total;
                change+=abs(f-v[j]);v[j]=f;
            }
            if(change<5e-16)break;
        }
    }
    bool prove(Int l,Int r,Int h0,Int h1,Proposal seed,int depth) {
        ++info.visits;info.depth=max(info.depth,depth);
        Int center=(l+r)/2;
        Int odds=Int(min<Big>(cap-refScale,(Big(center)*refScale+(domain-center)/2)/(domain-center)));
        demand(odds>0,"odds");
        refine(seed,odds,depth);
        Big line1=logs[5],line0=boost;
        Int rest=refScale;
        Big peak=-(Big(1)<<100);
        for(int j=0;j<4;j++){
            double p=seed[j];
            demand(p>=0.0 && p<=1.0,"proposed probability");
            Int n=clamp<Int>(llround(p*(refScale-20))+2,1,rest-(4-j));
            demand(n>0&&n<rest,"reference mass");rest-=n;
            Iv base=logScaled(refScale-n,41);
            Int plus=logScaled(odds+n,41).hi;
            line1+=Big(b)*plus;
            line0+=Big(b)*base.hi;
            peak=max(peak,Big(logs[j])-Big(a)*logScaled(n,41).lo+Big(b)*(plus-base.lo));
        }
        line1-=Big(4*b)*logScaled(odds,41).lo;
        line0+=max(peak,Big(logs[4])-Big(a)*logScaled(rest,41).lo);
        // A convex upper bound on a log N; test both endpoints against limit.
        auto excess=[&](Int t,Int h)->Big{
            return domain*(line0-limit-Big(4*b-a)*h)+t*(line1-line0);
        };
        Big need=max(excess(l,h0),excess(r,h1));
        if(need<=0){
            if(-need<Big(info.worst)*domain) info.worst=Int((-need)>>35);
            return true;
        }
        if(depth>=32) {
            cerr<<"interval "<<l<<","<<r<<" excess "<<digits(need)<<" L1 "<<digits(line1)<<" L0 "<<digits(line0)<<" lim "<<digits(limit)<<" odds "<<odds<<endl;
            for(auto x:raw)cerr<<x<<" "; for(auto v:seed)cerr<<v<<" "; cerr<<endl;
            return false;
        }
        Int h=lowerEntropy(center);
        if(!prove(center,r,h,h1,seed,depth+1))return false;
        return prove(l,center,h0,h,seed,depth+1);
    }
};
Int checkPairs(Block& block,int arm,bool sample) {
    account(block,arm);
    auto& v=block.tiles[arm];int n=int(v.size());
    array<Counts,workers> stats;
    batch([&](int worker){
        auto& tally=stats[worker];
        // Reverse triangular traversal, striped statically by the smaller index.
        for(int j=worker;j<n;j+=workers)for(int i=n-1;i>=j;i--){
            if(sample && j!=i && j%128!=0)continue;
            Bound bound(v[j],v[i],arm,tally);
            Int before=tally.worst;
            if(!bound.prove(0,domain,0,0,{.2,.2,.2,.2},0))
                reject("norm block "+to_string(block.start)+" arm "+to_string(arm)+" pair "+to_string(i)+","+to_string(j));
            if(before>tally.worst){tally.x=i;tally.y=j;}
            ++tally.pairs;
        }
    });
    Counts sum;
    for(auto& part:stats){
        sum.pairs+=part.pairs;sum.visits+=part.visits;sum.depth=max(sum.depth,part.depth);
        if(part.worst<sum.worst){sum.worst=part.worst;sum.x=part.x;sum.y=part.y;}
    }
    demand(sample||sum.pairs==Int(n)*(n+1)/2,"missing pairs");
    cout<<"high "<<block.start<<".."<<block.stop<<" rho "<<block.rate<<" arm "<<arm<<" cells "<<n
        <<" pairs "<<sum.pairs<<" visits "<<sum.visits<<" depth "<<sum.depth<<" min "<<sum.worst
        <<" at "<<sum.x<<","<<sum.y<<endl;
    return sum.pairs;
}
int main(int argc,char** argv) {
    makeTable();
    if(argc==2 && string(argv[1])=="--kernel") {
        Int n;
        while(cin>>n) {
            Iv l=logScaled(n,48);
            cout<<n<<" "<<l.lo<<" "<<l.hi<<" "<<integerRoot(n)<<"\n";
        }
        return 0;
    }
    demand(argc>=2&&argc<=3,"usage indep_verify cert.txt [--sample|--mutation]");
    string style=argc==3?argv[2]:"";
    demand(style.empty()||style=="--sample"||style=="--mutation","invalid mode");
    Stream reader(argv[1]);
    auto low=readLow(reader);auto high=readHigh(reader);
    reader.skip();demand(reader.pos==reader.data.size(),"trailing data");
    if(style!="--mutation")reader.digest();
    checkLow(low);
    Int total=0;
    for(auto& b:high)for(int a:{0,1}) total+=checkPairs(b,a,style=="--sample");
    if(style!="--sample")demand(total==104963546,"wrong total");
    cout<<(style.empty()?"FULL PASS":style=="--sample"?"SAMPLE ONLY":"MUTATION ACCEPTED")
        <<" pairs "<<total<<" margins in 2^-48"<<endl;
}
