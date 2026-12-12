// Check the same prices using independently generated UC families, then
// test every row by optimizing over all integral numbers of blocked pairs.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
const I scale=1000000000;
int bits(int x){return __builtin_popcount(x);}
I choose(int n,int j){
    I z=1;
    if(j<0||j>n)return 0;
    for(int i=1;i<=j;i++)z=z*(n-i+1)/i;
    return z;
}
string dec(I x){return x<0?"-"+dec(-x):x<10?string(1,'0'+int(x)):dec(x/10)+dec(x%10);}
using Mask=uint64_t;
using Vec=array<int,23>;
Mask unit(int i){return Mask(1)<<i;}
Mask sub[64],four;
vector<int> triples;
set<Vec> profiles;
int indexOf(int s,int t){return (s-1)*(s-2)/2+t;}
int core(Mask family,int x){
    int a=0;
    for(Mask m=family&sub[x];m;m&=m-1)a|=__builtin_ctzll(m);
    return a;
}
// Process candidate rows by inclusion. Omission is legal only when
// the union of all strictly smaller members inside x is proper.
void finish(Mask family,Mask undecided,Vec &v){
    if(!undecided){profiles.insert(v);return;}
    int x=__builtin_ctzll((undecided&four)?(undecided&four):undecided);
    Mask rest=undecided-unit(x);
    int u=core(family,x),j=indexOf(bits(x),0);
    // At the last four-set count every triple's missing extensions
    // in a copy of v. All subsequent decisions preserve the counts.
    auto push=[&](Mask f){
        if(!(unit(x)&four)||(rest&four)){finish(f,rest,v);return;}
        Vec w=v;
        for(int t:triples)if(f&unit(t)){
            int d=0;
            for(int b=1;b<=32;b*=2)if(!(t&b)&&!(f&unit(t+b)))d++;
            if(d>1)w[19+d]++;
        }
        finish(f,rest,w);
    };
    if(u!=x){
        int k=j+bits(u^x);
        if(u)v[k]++;
        push(family);
        if(u)v[k]--;
    }
    v[j]++;
    push(family|unit(x));
    v[j]--;
}
void enumerate(){
    Mask undecided=0;
    for(int x=0;x<64;x++){
        for(int j=0;j<=x;j++)if((j&x)==j)sub[x]|=unit(j);
        if(bits(x)==3)triples.push_back(x);
        if(bits(x)>=4)undecided|=unit(x);
        if(bits(x)==4)four|=unit(x);
    }
    // Sort by triple degree within each part, with pair 0,1 when present.
    for(int pair=0;pair<=1;pair++){
        int prefixes=0;
        for(int m=0;m<(1<<20);m++){
            int degree[6]={};Mask fam=1;
            for(int z=m;z;z&=z-1){
                int x=triples[__builtin_ctz(z)];fam|=unit(x);
                for(int t=x;t;t&=t-1)degree[__builtin_ctz(t)]++;
            }
            if(degree[0]>degree[1]||!is_sorted(degree+2*pair,degree+6))continue;
            prefixes++;
            Vec v{};v[0]=pair;v[1]=bits(m);
            if(pair)fam|=unit(3);
            for(int a:triples){
                if(fam&unit(a)){
                    for(int b:triples)if(b<a&&(fam&unit(b)))v[15+bits(a&b)]++;
                    if(pair)v[18+bits(a&3)]++;
                }else if(pair&&(a&3)==3)v[2]++;
            }
            finish(fam,undecided,v);
        }
        cout<<"Independent enumeration, pairs "<<pair<<", "<<prefixes<<" ordered prefixes, "<<profiles.size()<<" cumulative profiles"<<endl;
    }
    assert(profiles.size()==19937+172373);
}
I readprice(bool sign=false){
    long long a;cin>>a;
    assert(cin&&a>=-24000000000LL&&a<=24000000000LL&&(sign||a>=0));
    return a;
}
I check(int n,int d){
    assert(readprice()==n&&readprice()==d);
    bool linear=d>=1 && d<=3;
    int first=d==5?2:3;
    const I D=d==5?105:linear?60*4194304:15*262144;
    I root[51]={};
    I cost=0, V=I(1)<<n, p[51][51]={},z[51][51]={};
    for(int s=0;s<=n;s++){
        I a=readprice(true);cost+=D*a*choose(n,s);
        for(int t=0;t<=s;t++)z[s-t][t]=scale*((t==1)-(t==0))-a;
    }
    for(int s=0;s<=n;s++){
        I a=readprice(linear); if(!a)continue;
        if(linear){
            assert(s>=3);root[s]=a;
            for(int j=1;j<=s;j++)z[s-j][j]-=a*j;
            continue;
        }
        assert(d==4&&s>=3);
        I avoid=0;
        for(int i=0;i<=4;i++)avoid+=(i%2?-1:1)*choose(4,i)*choose(n-1-2*i,s-1-2*i);
        cost-=D*n*a*avoid;
        for(int j=0;j<=s;j++)z[s-j][j]+=a*j;
    }
    for(int h=0;h<=n;h++){
        I a=readprice();if(!a)continue;
        if(linear){
            assert(d==2||d==3);
            I b=n*243-2048*h;
            cost+=V*a*60*(b*b+n*27*32768);
        }else{
            assert(d==4);
            I q=h*512-81*n;
            cost+=V*15*a*(n*81*(256+8*175)+q*q);
        }
        for(int t=0;t<h;t++)for(int r=0;r<=n-t;r++)z[r][t]-=a*(h-t)*(h-t);
    }
    for(int r=first;r<=n;r++)for(int j=0;j<=n-r;j++){
        I a=readprice();
        for(int c=0;c<=j;c++)p[r][c]+=a;
    }
    if(linear){
        I bonus[3];for(auto &v:bonus)v=readprice(true);
        z[3][1]-=bonus[0];z[4][0]-=bonus[1];z[5][0]-=bonus[2];
        if(d!=1)for(I v:bonus)assert(v==0);
        // Enumerate ordered block sizes, using inclusion-exclusion on
        // contained blocks instead of the polynomial product in Python.
        I best=-(I(1)<<105);
        auto visit=[&](const vector<int>& blocks){
            int a=count(blocks.begin(),blocks.end(),2);
            I q=bonus[0]*20*(n-3)*a+bonus[1]*15*count(blocks.begin(),blocks.end(),3)
                +bonus[2]*(12*count(blocks.begin(),blocks.end(),4)+60*choose(a,2));
            for(int b=0;b<(1<<blocks.size());b++){
                int k=0;
                for(int i=0;i<int(blocks.size());i++)if(b>>i&1)k+=blocks[i];
                for(int s=k+1;s<=n;s++)q+=(bits(b)%2?-60:60)*root[s]*choose(n-1-k,s-1-k);
            }
            best=max(best,q);
        };
        if(d==1){
            vector<int> b;
            auto list=[&](auto&& self,int left)->void{
                visit(b);
                for(int i=left;i>=2;i--){
                    b.push_back(i);self(self,left-i);b.pop_back();
                }
            };
            list(list,n-1);
        }else if(d==2){
            for(int i=2;i<=5;i++)visit(vector<int>(i,2));
        }else{
            for(I v:root)assert(!v);
            best=0;
        }
        cost+=best*n*(D/60);
    }
    I flags[2]={};
    if(!d||d==5){
        I unitPrice[23]={};
        for(int s=first;s<=6;s++)for(int t=0;t<=s-first;t++){
            I a=readprice(true);unitPrice[indexOf(s,t)]=(d?105:15)*a;
            z[s-t][t]-=a*choose(10-s,4);
        }
        I b=readprice();z[3][0]-=(d?28:30)*b;
        for(int i=0;i<3;i++)unitPrice[15+i]=(d?105:15)*b/choose(4+i,4);
        if(d){
            for(int i=0;i<2;i++){
                flags[i]=readprice(true);unitPrice[21+i]=105*flags[i];
            }
            I mix=readprice(true),one=readprice(true);
            z[3][0]-=mix;z[2][0]-=one;
            cost+=D*(one+406*b-z[0][2]);
            for(int j=0;j<3;j++)unitPrice[18+j]=105*mix/choose(5+j,4);
        }
        I mx[]={-(I(1)<<90),-(I(1)<<90)};
        for(const auto& v:profiles){
            I q=0;for(int j=0;j<23;j++)q+=unitPrice[j]*v[j];
            mx[v[0]]=max(mx[v[0]],q);
        }
        if(!d)cost+=D*(465*b+14*mx[0]);
        else cost+=140*mx[0]+70*mx[1];
        cout<<"Independent local maxima (scaled) "<<dec(mx[0]);
        if(d)cout<<" "<<dec(mx[1]);
        cout<<endl;
    }
    for(int t=0;t<=n;t++)cost+=D*choose(n,t)*(t<=2?z[0][t]:max(I(0),z[0][t]));
    for(int r=first;r<=n;r++){
        int u=n-r;
        for(int t=3;t<=u;t++)if(z[r][t]>0)cost+=D*choose(n,r+t)*z[r][t];
        I worst=0;
        for(int c=0;c<=u;c++){
            I x=z[r][0]+z[r][1]*c+r*p[r][c]-(u-c)*p[r+1][c];
            if(d==5&&r==3)for(int j=2;j<=3;j++)x-=flags[j-2]*choose(c,j)*choose(u-c,3-j);
            for(int b=0;b<=c*(c-1)/2;b++){
                I y=x+(choose(c,2)-b)*z[r][2];
                if(b)y-=2*b*p[r+2][c-2];
                if(c>=3){
                    I need=max(I(0),choose(c,3)-b*(c-2));
                    I unblocked=need*min(I(0),z[r][3]);
                    I blocked=-3*need*p[r+3][c-3];
                    y+=max(unblocked,blocked);
                }
                worst=max(worst,y);
            }
        }
        cost+=D*worst*choose(n,r);
    }
    assert(cost<(d==5?257:d?V/4:254)*D*scale);
    return cost;
}
int main(int argc,char**argv){
    assert(argc==3);
    enumerate();
    ifstream in(argv[1]),bounds(argv[2]);
    for(Vec v:profiles)for(int a:v){int x;assert(in>>x&&x==a);}
    string s;assert(!(in>>s));
    for(int k=8;k<=49;k++){
        I v=k==8?check(10,0):check(k,4);
        assert(bounds>>s&&dec(v)==s);
    }
    for(int n=11;n<=42;n++){
        I v=check(n,n<=15?1:n<=20?2:3);
        assert(bounds>>s&&dec(v)==s);
    }
    I last=check(10,5);assert(bounds>>s&&dec(last)==s);
    assert(!(cin>>s)&&!(bounds>>s));
    cout<<"Both integer checks agree on all 75 numerators.\n";
}
