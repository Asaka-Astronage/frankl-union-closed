#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using I=long long;
using W=__int128;
constexpr I S=10000000000LL;
I dn(I x,I y,I d=S){assert(x>=0&&y>=0&&d>0);return W(x)*y/d;}
vector<I> lg;
I logN(int a){ // lower bound log(a), error < 128 units
    int k=0;while((1<<(k+1))<=a)k++;
    I z=dn(a-(1<<k),S,a+(1<<k)),s=0,v=z;
    for(int i=1;i<=31;i+=2){s+=2*v/i;v=dn(dn(v,z),z);}
    return s+k*6931471805LL;
}
I part(int x,int y,int n){ // x log(x/(ny))
    if(!x)return 0;
    assert(y>0);
    return x*(lg[x]-lg[n]-lg[y]-256);
}
int g[4001],n,m,a,b,h,d,cap;
I need,cnt,checks;
I more(int t,int z,int M,int Wt){ // Pinsker per output cell, counts
    // input t/M; output z/Wt
    if(!M)return 0;
    I x=I(M)*z-I(t)*Wt;
    if(x<=0)return 0;
    return (W(2)*x*x*S)/(I(M)*M*Wt);
}
struct Oct{int l[8],r[8];};
I visits;
bool fourth(int* row, int* Wt, Oct x,I got){
    ++visits;
    int *l=x.l,*r=x.r;
    int sums[2]={};
    for(int i=0;i<8;i++){
        sums[0]+=l[i];
        if(!(i&2))sums[1]+=l[i];
    }
    if(sums[0]>m||sums[1]>b||l[0]+l[4]>row[4])return true;
    int choice=0;
    for(int i=0;i<8;i++){
        r[i]=min(r[i],l[i]+m-sums[0]);
        if(!(i&2))r[i]=min(r[i],l[i]+b-sums[1]);
        if(i==0||i==4)r[i]=min(r[i],row[4]-l[4-i]);
        if(r[i]<l[i])return true;
        if(r[i]-l[i]>r[choice]-l[choice])choice=i;
    }
    int neg[8]={};
    for(int u=0;u<8;u++)for(int v=0;v<8;v++)neg[u|v]+=(row[u]-l[u])*(row[v]-l[v]);
    I cost=got;
    for(int i=0;i<8;i++){
        int s=0;
        for(int j=0;j<8;j++)if((i|j)==i)s+=row[j]-l[j];
        int t=r[i]-l[i];
        cost+=min(more(l[i],Wt[i]-neg[i],row[i],Wt[i]),more(r[i],Wt[i]-neg[i]+t*(2*s-t),row[i],Wt[i]));
    }
    if(cost>need)return true;
    if(l[choice]==r[choice]){
        I z=0;
        for(int i=0;i<8;i++){
            if((neg[i]&&! (row[i]-l[i]))||(Wt[i]-neg[i]&&!l[i]))return true;
            z+=part(neg[i],row[i]-l[i],n)+part(Wt[i]-neg[i],l[i],n);
        }
        return z>need;
    }
    Oct y=x;
    r[choice]=(l[choice]+r[choice])/2;
    y.l[choice]=r[choice]+1;
    return fourth(row,Wt,x,got)&&fourth(row,Wt,y,got);
}
struct Box{int l[4],r[4];};
bool third(Box x,I got){
    ++cnt;
    int *l=x.l,*r=x.r;
    if(l[0]+l[1]>b||l[0]+l[1]+l[2]+l[3]>m)return true;
    for(int i=0;i<4;i++){
        r[i]=min(r[i],m-l[0]-l[1]-l[2]-l[3]+l[i]);
        if(i<2)r[i]=min(r[i],b-l[1-i]);
        if(r[i]<l[i])return true;
    }
    // a,b,h,d are the 00,01,10,11 input counts.
    auto zero=[](int e){return more(e,e*(2*a-e),a,a*a);};
    auto mid=[&](int f,int B){return more(f,f*(2*B-f)+2*(a*f+l[0]*(B-f)),B,B*(B+2*a));};
    auto last=[&](int j){
        int z=j*(2*d-j)+2*((n-d)*j+(d-j)*(l[0]+l[1]+l[2]))+2*(b*l[2]+h*l[1]-l[1]*l[2]);
        return more(j,z,d,d*(2*n-d)+2*b*h);
    };
    I cost=got+min(zero(l[0]),zero(r[0]))+min(mid(l[1],b),mid(r[1],b))
            +min(mid(l[2],h),mid(r[2],h))+min(last(l[3]),last(r[3]));
    if(cost>need)return true;
    int i=0;
    for(int j=1;j<4;j++)if(r[j]-l[j]>r[i]-l[i])i=j;
    if(r[i]==l[i]){
        int in[8]={a-l[0],b-l[1],h-l[2],d-l[3],l[0],l[1],l[2],l[3]},out[8]={};
        for(int u=0;u<8;u++)for(int v=0;v<8;v++)out[u|v]+=in[u]*in[v];
        I z=0;
        for(int u=0;u<8;u++){
            if(out[u]&&!in[u])return true;
            z+=part(out[u],in[u],n);
        }
        if(z>need)return true;
        if(in[0]<2)return false;
        Oct y{};
        y.l[0]=g[in[0]];y.l[7]=1;
        copy(in,in+8,y.r);
        return fourth(in,out,y,z);
    }
    Box y=x;
    r[i]=(l[i]+r[i])/2;
    y.l[i]=r[i]+1;
    return third(x,got)&&third(y,got);
}
bool test(){
    for(m=g[n];m<=cap;m++){
        int w=n-m;
        for(b=g[w];b<=min(w,m-1);b++){
            a=w-b;
            I base=part(a*a,a,n)+part(b*(2*a+b),b,n);
            for(d=m-b;d>=1;--d){
                h=m-d;
                I got=base+part(h*(2*a+h),h,n)+part(d*(2*n-d)+2*b*h,d,n);
                ++checks;
                if(got>need)continue;
                if(a<2 || !third({{g[a],0,0,1},{a,b,h,d}},got))return false;
            }
        }
    }
    return true;
}
int main(){
    int N; if(!(cin>>N))return 2;
    assert(0<N&&N<=2400);
    for(int i=0;i<=N;i++)cin>>g[i];
    lg.resize(N*N+1);
    for(int i=1;i<=N*N;i++)lg[i]=logN(i);
    int A,t,ok=0,bad=0;
    while(cin>>A>>n>>cap>>t){
        assert(n<=N&&t<500000000);
        need=I(t)*10*n*n;
        if(test())ok++;
        else{cout<<"unresolved "<<A<<" "<<n<<" "<<cap<<" "<<t<<" m,b,d "<<m<<" "<<b<<" "<<d<<endl;bad++;}
    }
    cout<<"resolved "<<ok<<" unresolved "<<bad<<" checks "<<checks<<" boxes "<<cnt<<" oct "<<visits<<endl;
    return !!bad;
}
