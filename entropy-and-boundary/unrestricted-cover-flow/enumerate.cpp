#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
using U=uint32_t;
U bit(int i){return U(1)<<i;}
vector<array<U,32>> actions;
int n, total, check;
void visit(int a,U F){
    if(a>=0){
        visit(a-1,F);
        for(U R=F;R;R&=R-1)if(!(F&bit(a|__builtin_ctz(R))))return;
        visit(a-1,F|bit(a));
    }else if(F){
        ++total;
        unsigned stabilizer=0;
        for(auto &p:actions){
            U G=0;
            for(U R=F;R;R&=R-1)G|=p[__builtin_ctz(R)];
            if(G<F)return;
            stabilizer+=G==F;
        }
        int mass=actions.size()/stabilizer;
        cout<<n<<" "<<F<<" "<<mass<<"\n";
        check+=mass;
    }
}
int main(){
    for(n=1;n<=5;++n){
        int b[5]={0,1,2,3,4};
        actions.clear();
        do{
            array<U,32> p{};
            for(int x=0;x<(1<<n);x++){
                int y=0;
                for(int i=0;i<n;i++)if(x&bit(i))y|=bit(b[i]);
                p[x]=bit(y);
            }
            actions.push_back(p);
        }while(next_permutation(b,b+n));
        check=total=0;
        visit((1<<n)-1,0);
        assert(check==total);
        cerr<<"labelled "<<n<<" "<<check<<"\n";
    }
}
