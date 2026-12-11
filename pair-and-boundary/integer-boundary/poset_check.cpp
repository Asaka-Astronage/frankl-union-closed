// Search the remaining singleton-free, edge-in-every-direction case by its
// implication poset. Inputs and the finite node budget are recorded in output.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using Mask=std::bitset<256>;
using std::vector;
int n,U,lo,hi,cap;
long long nodes,unfinished,ties,violations,orders,resolved;
int pc(int x){return __builtin_popcount((unsigned)x);}
int B(int m){int k=31-__builtin_clz((unsigned)m);return (k+2)*m-(2<<k);}
int visited;
using Image=std::array<unsigned char,256>;
std::vector<Image> perms;
std::vector<int> stabilizer(const std::array<int,8>& down){
    std::vector<int> result;
    for(int j=0;j<(int)perms.size();j++){
        const auto& im=perms[j];
        bool ok=true;
        for(int i=0;i<n;i++)if(im[down[i]]!=down[__builtin_ctz(im[1<<i])]){ok=false;break;}
        if(ok)result.push_back(j);
    }
    return result;
}
std::array<int,8> current_order;

bool dfs(const vector<int>& members,const Mask& present,const Mask& permitted,const vector<int>& group){
    ++nodes;
    if(++visited>cap)return false;
    int size=members.size(),C=0;
    if(size>hi)return true;
    int core[256]={};
    for(int x:members)core[x]=x;
    for(int i=0;i<n;i++)for(int x=0;x<U;x++)if(x&(1<<i))core[x]|=core[x^(1<<i)];
    for(int x:members){
        C+=pc(x);
        for(int i=0;i<n;i++)if(!(x&(1<<i)) && present[x|(1<<i)])++C;
    }
    if(size>=lo && C<=B(size)){
        if(C==B(size))ties++;else violations++;
    }
    if(size==hi)return true;
    struct Item{int x,w;};
    vector<Item> opt;
    Mask viable=permitted;
    for(int x=0;x<U;x++)if(permitted[x]&&!present[x]){
        int size_extra=0;
        Mask seen;
        bool ok=true;
        for(int a:members){
            int y=x|a;
            if(!permitted[y]){ok=false;break;}
            if(!present[y]&&!seen[y]){seen[y]=1;size_extra++;}
        }
        if(!ok||size+size_extra>hi){viable[x]=0;continue;}
        int w=pc(x);
        for(int i=0;i<n;i++){
            int b=1<<i,y=x^b;
            if(present[y] || (!(x&b) && (core[y]&b)))++w;
        }
        opt.push_back({x,w});
    }
    std::sort(opt.begin(),opt.end(),[](Item a,Item b){return a.w<b.w || (a.w==b.w&&a.x<b.x);});
    int lower=C;
    bool possible=false;
    for(int k=0;k<(int)opt.size()&&size+k<hi;k++){
        lower+=opt[k].w;
        if(size+k+1>=lo && lower<=B(size+k+1)){possible=true;break;}
    }
    if(!possible)return true;
    // Each optional row implies every union with a mandatory row.
    // Move positive upper weight to negative lower weight along implications.
    // For any actual completion this only decreases the affine lower bound.
    int affine=2+31-__builtin_clz((unsigned)hi);
    int shifted[256]={};
    int affine_lower=C-affine*size;
    for(auto a:opt)shifted[a.x]=a.w-affine;
    for(auto a:opt)if(shifted[a.x]<0){
        for(int b:members){
            int y=a.x|b;
            int transfer=std::min(-shifted[a.x],shifted[y]);
            if(transfer>0){shifted[a.x]+=transfer;shifted[y]-=transfer;}
            if(shifted[a.x]==0)break;
        }
    }
    for(auto a:opt)affine_lower+=std::min(0,shifted[a.x]);
    bool passes=false;
    for(int k=std::max(size+1,lo);k<=hi && k<=size+(int)opt.size();k++)
        if(affine_lower+affine*k<=B(k)){passes=true;break;}
    if(!passes)return true;
    // A shadow head y with root bit b requires the feasible predecessor y-b.
    // Every mandatory row inside y must avoid b.
    int root[256]={};
    int possible_heads=0;
    for(int y=1;y<U;y++)if(!present[y]){
        for(int bits=y&~core[y];bits;bits&=bits-1){
            int b=bits&-bits;
            if(viable[y^b])root[y]|=b;
        }
        possible_heads+=root[y]!=0;
    }
    if(lo==U/4 && hi<U/2){
        if(possible_heads<U/2)return true;
        // An unshadowed vertex can join at most one colour, without adding
        // an edge in that colour's missing direction.
        for(int y=0;y<U;y++)if(!root[y]){
            int colors=0;
            for(int i=0;i<n;i++)colors|=root[y^(1<<i)];
            if(colors==0 || ((colors&(colors-1))==0 && (colors&y)))return true;
        }
    }
    if(lo==U/8 && hi<U/4){
        if(possible_heads<lo+U/4)return true;
        for(int i=0;i<n;i++){
            int b=1<<i,upper=0;
            for(int y=b;y<U;y++)if((y&b) && viable[y] && viable[y^b]){
                int count=0;
                for(int z=(U-1)^y;z;z&=z-1){int v=z&-z;count+=!!(root[y|v]&v);}
                if(present[y]&&present[y^b])upper+=count-2;
                else upper+=std::max(count-2,0);
            }
            if(upper<0)return true;
        }
    }
    int x=opt.front().x;
    vector<int> init_group;
    const vector<int>* sym=&group;
    if(visited==1){init_group=stabilizer(current_order);sym=&init_group;}
    vector<int> next_group;
    Mask orbit;
    for(int p:*sym){
        int y=perms[p][x];
        orbit[y]=1;
        if(y==x)next_group.push_back(p);
    }
    orbit[x]=1;
    Mask next=present;
    auto more=members;
    for(int a:members){
        int y=a|x;
        if(!next[y]){next[y]=1;more.push_back(y);}
    }
    if((next&~viable).none() && !dfs(more,next,viable,next_group))return false;
    viable &= ~orbit;
    return dfs(members,present,viable,*sym);
}
int main(int argc,char**argv){
    if(argc!=5)return 1;
    n=std::stoi(argv[1]);lo=std::stoi(argv[2]);hi=std::stoi(argv[3]);cap=std::stoi(argv[4]);U=1<<n;
    std::vector<int> perm;
    for(int i=0;i<n;i++)perm.push_back(i);
    do{
        Image image={};
        for(int x=1;x<U;x++)image[x]=image[x&(x-1)]|(1<<perm[__builtin_ctz((unsigned)x)]);
        perms.push_back(image);
    }while(std::next_permutation(perm.begin(),perm.end()));
    std::ifstream in("posets"+std::to_string(n)+".txt");
    if(!in)return 2;
    std::ofstream out("poset_"+std::to_string(n)+"_"+std::to_string(lo)+"_"+std::to_string(hi)+".json");
    std::array<int,8> down={};
    while(in>>down[0]){
        for(int i=1;i<n;i++)in>>down[i];
        ++orders;current_order=down;
        Mask allowed,forced;
        vector<int> members={0};
        forced[0]=1;
        for(int x=0;x<U;x++){
            bool ok=pc(x)!=1;
            for(int i=0;i<n;i++)if((x&(1<<i))&&(down[i]&~x))ok=false;
            allowed[x]=ok;
        }
        for(int i=0;i<n;i++){
            int omit=0;
            for(int k=0;k<n;k++)if(i!=k && !(down[k]&(1<<i)))omit|=1<<k;
            for(int g:{omit,omit|(1<<i)}){
                auto old=members;
                for(int x:old)if(!forced[x|g]){members.push_back(x|g);forced[x|g]=1;}
            }
        }
        visited=0;
        if((forced&~allowed).any() || dfs(members,forced,allowed,{}))resolved++;
        else unfinished++;
    }
    out<<"{\"orders\":"<<orders<<",\"resolved\":"<<resolved<<",\"unresolved\":"<<unfinished
       <<",\"nodes\":"<<nodes<<",\"ties_seen\":"<<ties<<",\"violations_seen\":"<<violations
       <<",\"n\":"<<n<<",\"min\":"<<lo<<",\"max\":"<<hi<<",\"per_order_budget\":"<<cap<<"}\n";
}
