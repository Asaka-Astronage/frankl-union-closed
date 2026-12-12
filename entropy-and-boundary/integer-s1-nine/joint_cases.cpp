// Place the nonisolated vertices of a residual implication order in each
// exact pair graph. Positions differing only by a graph-twin swap are equivalent.
#define main order_driver
#include "certify_n9.cpp"
#undef main
using Order=std::array<int,n>;
struct Instance {
    Rows fixed,allowed;
    vector<int> must;
    bool init(const Order& d,const Order& adj,int ceiling){
        fixed.reset();allowed.reset();must={0};fixed.set(0);
        auto add=[&](int g){
            int len=must.size();
            for(int j=0;j<len;j++){int z=g|must[j];if(!fixed[z]){fixed.set(z);must.push_back(z);}}
        };
        for(int i=0;i<n;i++){
            int above=1<<i;
            for(int j=0;j<n;j++)if(d[j]>>i&1)above|=1<<j;
            add(511^above);add((511^above)|(1<<i));
            for(int j=0;j<i;j++)if(adj[i]>>j&1)add((1<<i)|(1<<j));
            if((int)must.size()>ceiling)return false;
        }
        for(int x=0;x<U;x++){
            bool ok=pc(x)!=1;
            if(pc(x)==2){int i=__builtin_ctz(x);ok=(adj[i]&(x^(1<<i)))!=0;}
            for(int v=x;ok&&v;v&=v-1)if(d[__builtin_ctz(v)]&~x)ok=false;
            if(ok)allowed.set(x);
        }
        return (fixed&~allowed).none();
    }
};
bool twins(const Order& adj,int a,int b){return !((adj[a]^adj[b])&~((1<<a)|(1<<b)));}
bool pairFits(const Order& adj,int high,int parents){
    if(!adj[high])return true;
    return pc(parents)==1 && !(adj[high]&~parents);
}
void generate(const Order& adj,int type){
    // High roles first. Distinct low roles follow them in these three shapes.
    int arity=type==1?2:(type==10?4:3);
    int role[4]={};
    auto place=[&](auto&& self,int depth,int used)->void{
        if(depth<arity){
            int tried=0;
            for(int i=0;i<n;i++)if(!(used>>i&1)){
                if((depth==0||(depth==1&&(type==9||type==10)))&&pc(adj[i])>(type==2?0:1))continue;
                bool skip=false;
                for(int bits=tried;bits;bits&=bits-1)if(twins(adj,i,__builtin_ctz(bits))){skip=true;break;}
                if(skip)continue;
                tried|=1<<i;role[depth]=i;self(self,depth+1,used|(1<<i));
            }
            return;
        }
        Order d{};
        if(type==1)d[role[0]]=1<<role[1];
        if(type==2)d[role[0]]=(1<<role[1])|(1<<role[2]);
        if(type==9)d[role[0]]=d[role[1]]=1<<role[2];
        if(type==10){d[role[0]]=1<<role[2];d[role[1]]=1<<role[3];}
        for(int i=0;i<n;i++)if(d[i]&&!pairFits(adj,i,d[i]))return;
        Instance node;if(!node.init(d,adj,127))return;
        for(int x:d)std::cout<<x<<" ";for(int x:adj)std::cout<<x<<" ";std::cout<<"\n";
    };
    place(place,0,0);
}
int main(int argc,char**argv){
    if(argc==3&&std::string(argv[1])=="generate"){
        int type=std::stoi(argv[2]);
        if(type!=1&&type!=2&&type!=9&&type!=10)return 1;
        Order adj;
        while(std::cin>>adj[0]){
            for(int i=1;i<n;i++)if(!(std::cin>>adj[i]))return 1;
            // Placement-independent necessary size cap.
            Rows seen;vector<int> f{0};seen.set(0);
            for(int i=0;i<n&&(int)f.size()<=127;i++)for(int v=adj[i]&((1<<i)-1);v;v&=v-1){
                int g=(v&-v)|(1<<i),len=f.size();
                for(int j=0;j<len;j++){int z=f[j]|g;if(!seen[z]){seen.set(z);f.push_back(z);}}
            }
            if(f.size()<=127)generate(adj,type);
        }
        return 0;
    }
    if(argc!=4 && argc!=5)return 1;
    enhanced=argc==5 && (std::string(argv[4])=="enhanced" || std::string(argv[4])=="tieplus");
    tieOffset=argc==5 && (std::string(argv[4])=="tie" || std::string(argv[4])=="tieplus");intercept-=tieOffset;
    lo=std::stoi(argv[1]);hi=std::stoi(argv[2]);limit=std::stoll(argv[3]);tight=true;
    if(lo<64||hi>127||hi<lo||limit<1)return 1;
    for(int x=0;x<U;x++){
        if(pc(x)%2==0)even.set(x);
        for(int i=0;i<n;i++)if(x>>i&1)ones[i].set(x);
        for(int k=pc(x);k<=n;k++)lowRank[k].set(x);
    }
    Order d,adj;
    while(std::cin>>d[0]){
        for(int i=1;i<n;i++)if(!(std::cin>>d[i]))return 1;
        for(int &v:adj)if(!(std::cin>>v))return 1;
        ++orders;Instance node;
        if(!node.init(d,adj,hi))continue;
        vector<int> cells;
        for(int i=0;i<n;i++){
            bool placed=false;
            for(int &c:cells){
                int j=__builtin_ctz(c);bool ok=twins(adj,i,j)&&d[i]==d[j];
                for(int v:d)if(((v>>i)^(v>>j))&1)ok=false;
                if(ok){placed=true;c|=1<<i;break;}
            }
            if(!placed)cells.push_back(1<<i);
        }
        visited=0;++survive;
        if(search(node.must,node.fixed,node.allowed,cells))++finished;
        else std::cerr<<orders-1<<"\n";
        total+=visited;
    }
    std::cout<<lo<<" "<<hi<<" templates "<<orders<<" surviving "<<survive<<" unfinished "<<survive-finished<<" nodes "<<total<<"\n";
}
