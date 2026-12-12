// Alternative cover for the antichain implication order. Exact pair graph first.
#define main order_driver
#include "certify_n9.cpp"
#undef main
int main(int argc,char**argv){
    if(argc!=4 && argc!=5)return 1;
    tight=argc==5;enhanced=tight && (std::string(argv[4])=="enhanced" || std::string(argv[4])=="tieplus");
    tieOffset=tight && (std::string(argv[4])=="tie" || std::string(argv[4])=="tieplus");intercept-=tieOffset;
    lo=std::stoi(argv[1]);hi=std::stoi(argv[2]);limit=std::stoll(argv[3]);
    if(lo<64||hi>127||hi<lo||limit<1)return 1;
    for(int x=0;x<U;x++)for(int i=0;i<n;i++)if(x>>i&1)ones[i].set(x);
    for(int x=0;x<U;x++)if(pc(x)%2==0)even.set(x);
    for(int k=0;k<=n;k++)for(int x=0;x<U;x++)if(pc(x)<=k)lowRank[k].set(x);
    std::array<int,n> adj;
    while(std::cin>>adj[0]){
        for(int i=1;i<n;i++)if(!(std::cin>>adj[i]))return 1;
        ++orders;
        Rows fixed,allowed;fixed.set(0);allowed.set();
        vector<int> must{0},gens;
        for(int i=0;i<n;i++){
            gens.push_back(511^(1<<i));allowed.reset(1<<i);
            for(int j=0;j<i;j++){
                int pair=(1<<i)|(1<<j);
                if(adj[i]>>j&1)gens.push_back(pair);else allowed.reset(pair);
            }
        }
        for(int g:gens){
            int len=must.size();
            for(int k=0;k<len;k++){int y=g|must[k];if(!fixed[y]){fixed.set(y);must.push_back(y);}}
            if((int)must.size()>hi)break;
        }
        if((int)must.size()>hi)continue;
        ++survive;visited=0;
        vector<int> cells;
        for(int i=0;i<n;i++){
            bool found=false;
            for(int &cell:cells){
                int j=__builtin_ctz(cell);
                if(!((adj[i]^adj[j])&~((1<<i)|(1<<j)))){cell|=1<<i;found=true;break;}
            }
            if(!found)cells.push_back(1<<i);
        }
        if(search(must,fixed,allowed,cells))++finished;
        else std::cerr<<orders-1<<"\n";
        total+=visited;
    }
    std::cout<<lo<<" "<<hi<<" templates "<<orders<<" surviving "<<survive<<" unfinished "<<survive-finished<<" nodes "<<total<<"\n";
    return 0;
}
