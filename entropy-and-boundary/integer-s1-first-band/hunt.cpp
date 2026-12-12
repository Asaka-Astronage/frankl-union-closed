// Deterministic search. Membership and the one-root plane are recomputed
// after every accepted or rejected distinct generator proposal.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <deque>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Z=uint64_t;using G=vector<int>;
int pc(int x){return __builtin_popcount(x);}
int pop(Z x){return __builtin_popcountll(x);}
int n,V;
Z state;
int roll(int bound){
    Z x=(state+=0x9e3779b97f4a7c15ULL);
    x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;
    x=(x^(x>>27))*0x94d049bb133111ebULL;
    return (x^(x>>31))%bound;
}
Z low[64];
vector<Z> memberbits;
#include "replay.hpp"
struct Result {int N,e,gap,singles;};
Result evaluate(const G &g){
    int N=0,e=0,singles=0;
    for(int x:g)singles+=pc(x)==1;
    for(int h=0;h<V;h+=64){
        Z r[20];
        for(int j=0;j<6;j++)r[j]=low[1<<j];
        for(int j=6;j<n;j++)r[j]=Z(0)-Z((h>>j)&1);
        for(int x:g)if(!(x&~(h+63))){
            Z z=~low[x&63];
            for(int m=x;m;m&=m-1)r[__builtin_ctz(m)]&=z;
        }
        Z ok=~Z(0),one=0;
        for(int j=0;j<n;j++){
            one=(one&~r[j])|(ok&r[j]);ok&=~r[j];
        }
        memberbits[h/64]=ok;
        N+=pop(ok);e+=pop(one);
    }
    // Second count by ranks and internal edges (and bottom deletion).
    int W=0,E=0;
    for(int i=0;i<V/64;i++){
        Z y=memberbits[i];
        if(!y)continue;
        W+=pc(i)*pop(y);
        for(int j=1;j<64;j*=2){W+=pop(y&low[j]);E+=pop(y&~low[j]&(y>>j));}
        for(int k=i;k;k&=k-1)E+=pop(y&memberbits[i^(k&-k)]);
    }
    assert((memberbits[0]&1)&&n*N-W-E==e);
    replay(g,memberbits,N,e,singles);
    int gap=V/4+N-e;
    assert(n*(N-1)-W-(E-singles)==e-n+singles);
    if(gap<0||gap+n-1-singles<0){cerr<<"violation ";for(int g1:g)cerr<<g1<<" ";abort();}
    return {N,e,gap,singles};
}
G canonical(G g){
    sort(g.begin(),g.end());
    G out;
    for(int x:g){
        int s=0;for(int y:out)if(!(y&~x))s|=y;
        if(s!=x)out.push_back(x);
    }
    return out;
}
int randomset(int size){
    int x=0;while(pc(x)<size)x|=1<<roll(n);return x;
}
G xorlines(int d){
    G f;for(int i=1;i<=d;i++)for(int j=i+1;j<=d;j++)if((i^j)>j && (i^j)<=d)f.push_back((1<<(i-1))|(1<<(j-1))|(1<<((i^j)-1)));
    return f;
}
G plane3(){
    G pts,lines;
    for(int i=1;i<27;i++){int k=i;while(k%3==0)k/=3;if(k%3==1)pts.push_back(i);}
    for(int m:pts){
        int x=0;
        for(int i=0;i<13;i++){int a=pts[i],b=m,s=0;for(;a;a/=3,b/=3)s+=(a%3)*(b%3);if(s%3==0)x|=1<<i;}
        assert(pc(x)==4);lines.push_back(x);
    }
    return lines;
}
int mod(int a,int t){return (a%t+t)%t;}
G bose(int d){
    int t=d/3;G g;
    for(int u=0;u<t;u++){
        g.push_back(7<<(3*u));
        for(int v=u+1;v<t;v++)for(int i=0;i<3;i++){
            int z=mod((u+v)*((t+1)/2),t);
            g.push_back((1<<(3*u+i))|(1<<(3*v+i))|(1<<(3*z+(i+1)%3)));
        }
    }
    return g;
}
G witness={4,10,48,64,129,192,256,388};
G seed(int mode){
    G g;
    if(mode<=2){
        g=witness;
        if(mode==2){
            int bit=1<<roll(9);
            for(int &x:g)if(x&bit)x|=512;
        }
        for(int i=9+(mode==2);i<n;i++)g.push_back(1<<i);
        if(mode==1 && n>=12){
            g=witness;
            for(int j=9;j<n;j+=3){
                if(j+2<n)for(int x:{3,5,6})g.push_back(x<<j);
                else for(int i=j;i<n;i++)g.push_back(1<<i);
            }
        }
    }else if(mode==3)g=xorlines(n);
    else if(mode==4)g=bose(n>=15?15:9);
    else if(mode==5)g=n>=13?plane3():xorlines(7);
    else if(mode==6){g=xorlines(7);for(int i=7;i<n;i++)g.push_back((1<<i)|randomset(2));}
    else if(mode==7){
        for(int i=0;i+5<n;i+=6)for(int x:{7,25,42,52})g.push_back(x<<i);
    }else if(mode==8){
        g={3,12};for(int j=4;j<n;j++)g.push_back(1<<j);
    }else if(mode==9){
        g={3,12,48};for(int j=6;j<n;j++)g.push_back(1<<j);
    }else if(mode==10){
        g=(n>=18?witness:xorlines(7));if(n>=18)for(int a:witness)g.push_back(a<<9);
    }else for(int j=0,k=n+roll(2*n);j<k;j++)g.push_back(randomset(mode==11?3:2+roll(4)));
    return canonical(g);
}
int main(int argc,char**argv){
    assert(argc==3);n=stoi(argv[1]);assert(n>=10&&n<=20);V=1<<n;memberbits.resize(V/64);
    string pref=string(argv[2])+"/"+to_string(n);
    ofstream catalog(pref+".txt"),examples(pref+".sample");
    state=1531000+n;
    for(int b=0;b<64;b++)for(int t=0;t<64;t++)if((t&b)==b)low[b]|=Z(1)<<t;
    set<G> visited;
    int targets[]={90000,75000,60000,42000,31000,23000,16000,10500,6500,3900,2400};
    int limit=targets[n-10],steps=0,ties=0,near=0,active=0,pure=0,freegap=V,puregap=V;
    G free_ex,pure_ex;
    auto save=[](ofstream &out,int mode,Result a,const G &g){
        out<<mode<<" "<<a.N<<" "<<a.e<<" "<<a.gap<<" "<<a.gap+n-1-a.singles;
        for(int x:g)out<<" "<<x;
        out<<"\n";
    };
    for(int epoch=0;int(visited.size())<limit;epoch++){
        int mode=epoch%14;G g=seed(mode);
        bool uniform=mode==3||mode==4||mode==6||mode==11;
        Result cur=evaluate(g);deque<int> tabu;
        int span= n<=15?180:100;
        for(int k=0;k<span && int(visited.size())<limit;k++){
            G t=g;int edit=0;
            if(k){
                bool drop= !t.empty() && roll(100)<(int(t.size())>3*n?75:47);
                if(drop){
                    int id=roll(t.size());edit=t[id];t.erase(t.begin()+id);
                    if(roll(4)==0){
                        int y=edit;
                        y^=1<<roll(n);
                        if(uniform)y=randomset(3);
                        if(y)t.push_back(y);
                    }
                }else{
                    int size=uniform?3:1+roll(mode==5?6:4);
                    edit=randomset(size);
                    t.push_back(edit);
                }
                if(find(tabu.begin(),tabu.end(),edit)!=tabu.end())continue;
                t=canonical(t);
            }
            if(!visited.insert(t).second)continue;
            Result a=evaluate(t);steps++;active+=a.N*8>=V&&a.N*4<=V;
            if(!k)save(examples,mode,a,t);
            if(a.gap<=4){ties+=!a.gap;near+=!!a.gap;save(catalog,mode,a,t);}
            int supp=0;bool singleton=false,trip=!t.empty();
            for(int x:t){supp|=x;singleton|=pc(x)==1;trip&=pc(x)==3;}
            pure+=trip;
            if(trip&&a.gap<puregap){puregap=a.gap;pure_ex=t;}
            if(!singleton&&supp==V-1&&a.gap<freegap){freegap=a.gap;free_ex=t;}
            // Integer temperature, uniform uphill allowance.
            int temp=(long long)(span-k)*V/(span*16);
            if(k&&a.gap<=cur.gap+roll(temp+1)){
                cur=a;g=t;tabu.push_back(edit);if(tabu.size()>5)tabu.pop_front();
            }
        }
    }
    assert(steps==limit && pure_ex.size()&&free_ex.size());
    save(examples,20,evaluate(pure_ex),pure_ex);
    save(examples,21,evaluate(free_ex),free_ex);
    cout<<n<<" "<<steps<<" "<<active<<" "<<pure<<" "<<ties<<" "<<near<<" "<<puregap<<" "<<freegap<<"\n";
}
