// Check the five-coordinate stabilizer lemma twice. First insert or skip
// a row in increasing order. Then build the entire closure catalogue
// by adjoining generators to already closed systems.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;
U unit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcount(x);}
U down[32],high[5];
vector<U> first;
void list(U f,int i){
    if(i==32){
        first.push_back(f);
        int d=-pc(f);
        for(U a=f;a;a&=a-1){
            int x=__builtin_ctz(a);
            for(int b=1;b<32;b*=2)d+=!(f&unit(x|b));
        }
        if(d<=0)return;
        for(int x=0;x<32;x++)if(pc(x)!=1&&!(f&unit(x))){
            bool ok=true;
            for(U a=f;a;a&=a-1)if(!(f&unit(x|__builtin_ctz(a)))){ok=false;break;}
            d+=ok;
        }
        assert(d<=8);
        return;
    }
    int core=0;
    for(U a=f&down[i];a;a&=a-1)core|=__builtin_ctz(a);
    if(core!=i)list(f,i+1);
    list(f|unit(i),i+1);
}
U image(U f,int x){
    for(int j=0;j<5;j++)if(x>>j&1)
        f=(f&high[j])|((f&~high[j])<<(1<<j));
    return f;
}
int main(){
    for(int x=0;x<32;x++){
        for(int j=0;j<5;j++)if(x&(1<<j))high[j]|=unit(x);
        for(int y=0;y<32;y++)if((y|x)==x)down[x]|=unit(y);
    }
    list(0,1);
    unordered_set<U> all{0};
    vector<U> queue{0};
    for(size_t i=0;i<queue.size();i++){
        U f=queue[i],newbits=~(f|1);
        int score=-pc(f);
        for(int j=0;j<5;j++)score+=pc(((f&~high[j])<<(1<<j))&~f);
        if(score>0){
            for(int x=31;x>=0;x--)if(!(f&unit(x))&&(!x||(x&(x-1)))&&!(image(f,x)&~f))score++;
            assert(score<=8);
        }
        for(U a=newbits;a;a&=a-1){
            U b=a&-a;
            U g=f|b|image(f,__builtin_ctz(a));
            if(all.insert(g).second)queue.push_back(g);
        }
    }
    assert(first.size()==1385552&&all.size()==first.size());
    for(U x:first)assert(all.erase(x)==1);
    cout<<"Stabilizer lemma checked twice on "<<queue.size()<<" bottomless systems.\n";
}
