#include <algorithm>
#include <bit>
#include <cstdio>
#include <cstdlib>
using namespace std;
using B=unsigned;
bool alternate=false;
int b;
B downset[16],upset[16];int lg[17],hg[17];
long long posets,semi,passed,worst=1LL<<60;
B first(B s){return countr_zero(s);}
void score(){
    ++posets;
    downset[b-1]=(1u<<b)-1;
    // two elements have a least common upper bound iff the intersection
    // of two principal ideals is principal or empty (top is present).
    if(alternate){
        for(int i=0;i<b;i++){
            upset[i]=0;
            for(int j=0;j<b;j++)if(downset[j]>>i&1)upset[i]|=1u<<j;
        }
        for(int i=1;i<b;i++)for(int j=0;j<i;j++){
            B common=upset[i]&upset[j];
            if(!common || upset[first(common)]!=common)return;
        }
    }else for(int i=1;i<b-1;i++)for(int j=0;j<i;j++){
        B t=downset[i]&downset[j];
        if(t && downset[bit_width(t)-1]!=t)return;
    }
    ++semi;
    int idx[16],r=0;
    for(int i=0;i<b-1;i++){
        int j=i+1;
        while(!(downset[j]>>i&1))j++;
        bool required=true;
        for(int k=j+1;k<b;k++)if((downset[k]>>i&1)&&!(downset[k]>>j&1))required=false;
        if(alternate){
            B upper=upset[i] ^ (1u<<i),covers=upper;
            for(B t=upper;t;t&=t-1){
                int k=first(t);
                if((downset[k]&upper)!=(1u<<k))covers^=1u<<k;
            }
            if(required!=(popcount(covers)==1))abort();
        }
        if(required)idx[r++]=i;
    }
    sort(idx,idx+r,[](int i,int j){return popcount(downset[i])<popcount(downset[j]);});
    B cells[16]={downset[b-1]};int m=1;
    long long sum=0;
    for(int z=0;z<r;z++){
        B t=downset[idx[z]];
        int count=m;
        for(int i=0;i<count;i++){
            B c=cells[i]&t,d=cells[i]&~t;
            if(c&&d){
                int u=popcount(c),v=popcount(d);
                sum+=1LL*(b-popcount(t))*((u+v)*lg[u+v]-u*hg[u]-v*hg[v]);
                cells[i]=c;cells[m++]=d;
            }
        }
    }
    if(m!=b)abort();
    worst=min(worst,sum);
    if(sum>=32768LL*b*(b+2))passed++;
    else if(semi-passed<8){for(int i=0;i<b;i++)printf("%x ",downset[i]);printf(" score=%lld target=%lld\n",sum,32768LL*b*(b+2));}
}
void gen(int j){
    if(j==b-1){score();return;}
    for(B t=0;t<(1u<<j);t++){
        bool valid=true;
        for(B z=t;z;z&=z-1)if(downset[first(z)]&~t){valid=false;break;}
        if(!valid)continue;
        downset[j]=t|(1u<<j);
        gen(j+1);
    }
}
int main(int argc,char**argv){
    alternate=(argc>1);
    for(int i=1;i<=10;i++)if(scanf("%d%d",&lg[i],&hg[i])!=2)abort();
    for(b=7;b<=9;b++){
        posets=semi=passed=0;worst=1LL<<60;
        gen(0);
        if(passed!=semi||!semi)abort();
        printf("b=%d posets=%lld semi=%lld passed=%lld worst=%lld target=%lld\n",b,posets,semi,passed,worst,32768LL*b*(b+2));
    }
}
