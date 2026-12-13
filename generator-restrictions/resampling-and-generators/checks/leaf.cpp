// Direct test of the leaf collision bound in note 11 for t=4..6.
// First u rows have the same nonempty high trace. Vertex 0 is a leaf
// with neighbour 1 and all singleton representatives there are private.
// Duplicating identical point columns has no effect on the tests.
#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
void check(bool ok){if(!ok)abort();}
void test(int t,int u){
    vector<int> low,high;
    int n=1<<t,mask=(1<<u)-1;
    for(int p=1;p<n;p++){
        if(popcount((unsigned)p)<=2){
            if(!(p&1))low.push_back(p);
        }else if((p&mask)==mask)high.push_back(p);
    }
    long cases=0,dense=0,saturated=0;
    int maxloss=-256,bestH=0,bestL=1;
    for(int r=1;r<(1<<high.size());++r)
    for(int s=0;s<(1<<low.size());++s){
        unsigned G[6]={3,2};
        for(int i=0;i<t;i++){
            for(int j=0;j<(int)low.size();j++)if((s>>j&1)&&(low[j]>>i&1))G[i]|=1u<<(j+2);
            for(int j=0;j<(int)high.size();j++)if((r>>j&1)&&(high[j]>>i&1))G[i]|=1u<<(j+low.size()+2);
        }
        bool ok=true;
        for(int i=0;i<t;i++)for(int j=0;j<t;j++)if(i!=j&&!(G[i]&~G[j]))ok=false;
        if(!ok)continue;
        ++cases;
        unsigned H[64]={};
        for(unsigned z=1;z<(unsigned)n;z++)H[z]=H[z&(z-1)]|G[countr_zero(z)];
        sort(H,H+n);
        int l=unique(H,H+n)-H;
        int h=0;
        for(int z=0;z<l;z++)if(!(H[z]&1))++h;
        int losses=2*h-l;
        int cap=n>>3;
        check(losses<=cap);
        maxloss=max(maxloss,losses);
        if(losses==cap)++saturated;
        if(l<n/2)continue;
        ++dense;
        check(8*h<=5*l);
        if(h*bestL>bestH*l){bestH=h;bestL=l;}
    }
    check(cases&&dense);
    cout<<"t="<<t<<" u="<<u<<" checked="<<cases<<" dense="<<dense<<" max_loss="<<maxloss
        <<" cap="<<(n>>3)<<" cap_attained="<<saturated<<" largest_dense_h/l="<<bestH<<"/"<<bestL<<endl;
}
int main(){
    for(int t=4;t<=6;t++)for(int u=4;u<=t;u++)test(t,u);
    cout<<"PASS"<<endl;
}
