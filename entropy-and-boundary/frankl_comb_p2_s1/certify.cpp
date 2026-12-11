// Independent strict-violation checker. Binary branching on labelled rows.
// Each descendant contains exactly the mandatory closure plus a subset of optional rows.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using Rows=std::bitset<256>;
using std::vector;
bool argc_projection;
int dim, cube, first, last, slope;
long long nodes, rejected_size, rejected_price, rejected_shift, rejected_projection, branches;
int bits(int x){return __builtin_popcount((unsigned)x);}
int bound(int m){int h=31-__builtin_clz((unsigned)m);return (h+2)*m-(2<<h);}
struct Candidate {int row,price;};
void visit(const vector<int>& must,const Rows& fixed,Rows allowed,int cost,const vector<int>& cells){
    ++nodes;
    int size=must.size();
    if(size>=first && size<=last && cost<bound(size)){
        std::cerr<<"COUNTEREXAMPLE";for(int x:must)std::cerr<<" "<<x;std::cerr<<"\n";std::exit(2);
    }
    if(size>=last){++rejected_size;return;}
    vector<Candidate> choices;
    int forced_bits[256]={};
    for(int x:must)forced_bits[x]=x;
    for(int bit=1;bit<cube;bit*=2)
        for(int x=0;x<cube;x++)if(x&bit)forced_bits[x]|=forced_bits[x-bit];
    for(int x=1;x<cube;x++)if(allowed[x]&&!fixed[x]){
        bool can_add=true;
        for(int a:must)if(!allowed[x|a]){can_add=false;break;}
        if(!can_add)continue;
        int price=bits(x);
        for(int bit=1;bit<cube;bit*=2){
            int other=x^bit;
            if(fixed[other] || (!(x&bit) && (forced_bits[other]&bit)))++price;
        }
        choices.push_back({x,price});
    }
    std::sort(choices.begin(),choices.end(),[](Candidate a,Candidate b){
        if(a.price!=b.price)return a.price<b.price;
        return a.row>b.row;
    });
    int cheapest=cost;
    bool live=false;
    for(int k=1;k<=(int)choices.size() && k<=last-size;k++){
        cheapest+=choices[k-1].price;
        if(size+k>=first && cheapest<bound(size+k)){live=true;break;}
    }
    if(!live){++rejected_price;return;}
    // A linear relaxation for one dyadic interval. Split positive prices among
    // negative predecessors only when the implication follows from a mandatory union.
    int net[256]={};
    for(auto c:choices)net[c.row]=c.price-slope;
    for(auto c:choices){
        int x=c.row;
        if(net[x]>=0)continue;
        for(auto it=must.rbegin();it!=must.rend();++it){
            int y=x|*it;
            if(net[y]>0){
                int moved=std::min(net[y],-net[x]);net[y]-=moved;net[x]+=moved;
                if(!net[x])break;
            }
        }
    }
    int affine=cost-slope*size;
    for(auto c:choices)affine+=std::min(0,net[c.row]);
    if(affine>=bound(first)-slope*first){++rejected_shift;return;}
    // Given a vertical internal edge ending at y, a horizontal extension to y+t
    // is internal whenever a mandatory subset of y+t already covers t.
    // This charges optional vertical edges only for positive possible excess.
    if(argc_projection && first==cube/8){
        for(int bit=1;bit<cube;bit*=2){
            int excess=0;
            for(int y=bit;y<cube;y++)if((y&bit) && allowed[y] && allowed[y-bit]){
                int available=0;
                for(int t=1;t<cube;t*=2)if(!(y&t) && !(forced_bits[y+t]&t))++available;
                if(fixed[y] && fixed[y-bit])excess+=available-2;
                else excess+=std::max(0,available-2);
            }
            if(excess<=0){++rejected_projection;return;}
        }
    }
    ++branches;
    int pivot=choices.front().row;
    auto extended=must;
    Rows marked=fixed;
    int new_cost=cost;
    for(int a:must){
        int y=a|pivot;
        if(!allowed[y])break;
        if(marked[y])continue;
        new_cost+=bits(y);
        for(int bit=1;bit<cube;bit*=2)new_cost+=marked[y^bit];
        marked.set(y);extended.push_back(y);
    }
    bool compatible=true;
    for(int a:must)if(!allowed[a|pivot])compatible=false;
    vector<int> refined;
    for(int cell:cells){
        if(cell&pivot)refined.push_back(cell&pivot);
        if(cell&~pivot)refined.push_back(cell&~pivot);
    }
    if(compatible)visit(extended,marked,allowed,new_cost,refined);
    for(auto c:choices){
        bool same=true;
        for(int cell:cells)if(bits(c.row&cell)!=bits(pivot&cell)){same=false;break;}
        if(same)allowed.reset(c.row);
    }
    visit(must,fixed,allowed,cost,cells);
}
int main(int argc,char**argv){
    if(argc!=3 && argc!=4)return 1;
    argc_projection=argc==4;
    dim=std::stoi(argv[1]);first=std::stoi(argv[2]);cube=1<<dim;last=2*first-1;
    slope=2+31-__builtin_clz((unsigned)first);
    std::ifstream in("orders"+std::to_string(dim)+".txt");if(!in)return 3;
    int count=0,admissible=0;
    vector<int> down(dim);
    while(in>>down[0]){
        for(int i=1;i<dim;i++)if(!(in>>down[i]))return 4;
        ++count;
        Rows allowed,fixed;
        vector<int> must={0};fixed.set(0);
        for(int x=0;x<cube;x++){
            bool ideal=bits(x)!=1;
            for(int i=0;i<dim;i++)if((x>>i&1) && (down[i]&~x))ideal=false;
            allowed[x]=ideal;
        }
        for(int i=0;i<dim;i++){
            int avoid=0;
            for(int x=0;x<cube;x++)if(!(x&(1<<i)) && ((allowed[x]) || bits(x)==1)){
                // The union of all order ideals avoiding i is the complement of its principal filter.
                bool ideal=true;
                for(int j=0;j<dim;j++)if((x>>j&1) && (down[j]&~x))ideal=false;
                if(ideal)avoid|=x;
            }
            for(int gen:{avoid,avoid+(1<<i)}){
                int length=must.size();
                for(int k=0;k<length;k++){int y=must[k]|gen;if(!fixed[y]){fixed.set(y);must.push_back(y);}}
            }
        }
        if((fixed&~allowed).any() || (int)must.size()>last)continue;
        ++admissible;
        int cost=0;
        for(int x:must){cost+=bits(x);for(int b=1;b<cube;b*=2)if((x&b)&&fixed[x-b])++cost;}
        vector<int> cells;
        for(int i=0;i<dim;i++){
            bool placed=false;
            for(int& cell:cells){
                int j=__builtin_ctz((unsigned)cell);
                bool twins=down[i]==down[j];
                for(int lower:down)if(((lower>>i)^(lower>>j))&1)twins=false;
                if(twins){cell|=1<<i;placed=true;break;}
            }
            if(!placed)cells.push_back(1<<i);
        }
        visit(must,fixed,allowed,cost,cells);
    }
    std::cout<<dim<<" "<<first<<" "<<last<<" "<<count<<" "<<admissible<<" "<<nodes<<" "<<branches<<" "<<rejected_size<<" "<<rejected_price<<" "<<rejected_shift<<" "<<rejected_projection<<"\n";
}
