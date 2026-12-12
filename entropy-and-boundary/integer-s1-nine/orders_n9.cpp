// Extend each of Track D's eight-point orders by all maximal-point extensions.
// Canonical form: lexicographically first strict predecessor masks in a linear extension.
#include <algorithm>
#include <array>
#include <fstream>
#include <iostream>
#include <set>
using Order=std::array<int,9>;
struct Canonical {
    Order down,above{},answer,work{};
    int image[512]{};
    void visit(int used,int depth){
        if(depth==9){if(work<answer)answer=work;return;}
        int least=512, tied=0;
        for(int i=0;i<9;i++)if(!(used>>i&1) && !(down[i]&~used)){
            int val=image[down[i]];
            if(val<least){least=val;tied=0;}
            if(val==least)tied|=1<<i;
        }
        work[depth]=least;
        if(std::lexicographical_compare(answer.begin(),answer.begin()+depth+1,work.begin(),work.begin()+depth+1))return;
        while(tied){
            int p=tied&-tied, i=__builtin_ctz(p);
            tied-=p;
            for(int j=i+1;j<9;j++)if(above[j]==above[i])tied&=~(1<<j);
            int s=used;
            while(true){image[s|p]=image[s]|(1<<depth);if(!s)break;s=(s-1)&used;}
            visit(used|p,depth+1);
        }
    }
    Order run(Order d){
        down=d;answer.fill(512);above.fill(0);
        for(int i=0;i<9;i++)for(int j=0;j<9;j++)if(down[j]>>i&1)above[i]|=1<<j;
        visit(0,0);return answer;
    }
};
int main(){
    Order d{};std::set<Order> orders;Canonical c;int parents=0;
    while(std::cin>>d[0]){
        for(int i=1;i<8;i++)if(!(std::cin>>d[i]))return 1;
        ++parents;
        for(int s=0;s<256;s++){
            bool ideal=true;
            for(int i=0;i<8;i++)if((s>>i&1) && (d[i]&~s))ideal=false;
            if(ideal){d[8]=s;orders.insert(c.run(d));}
        }
    }
    std::cerr<<parents<<" parents, "<<orders.size()<<" nine-point orders\n";
    if(parents!=16999 || orders.size()!=183231)return 2;
    for(auto &p:orders){for(int x:p)std::cout<<x<<" ";std::cout<<"\n";}
}
