// Enumerate join-semilattices in the order of a descending linear extension.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <vector>
using Mask = uint32_t;
using namespace std;
int bound;
uint64_t nodes[32], impossible[32], endings;
Mask path[32], is_principal[1<<23];
int inside[32];
int first(Mask a){return __builtin_ctz(a);}
void visit(int k,Mask active,const vector<Mask>& next){
    ++nodes[k];
    int left=bound-k;
    for(Mask a=active;a;a&=a-1)
        if(2*(inside[first(a)]+left)<=bound){++impossible[k];return;}
    if(k==bound){
        ++endings;
        printf("order obstruction of length %d:",k);
        for(int i=0;i<k;++i)printf(" %x",path[i]);
        printf("\n"); exit(1);
    }
    Mask newbit=1u<<k;
    for(Mask u:next){
        Mask pending=active;
        if(is_principal[u]){
            if(2*(1+left-1)<=bound) continue;
            pending|=newbit;
        }
        path[k]=u|newbit;
        inside[k]=1;
        for(Mask a=active&u;a;a&=a-1){
            int i=first(a);
            if(2*++inside[i]>k+1) pending&=~(1u<<i);
        }
        // A new compulsory column is not deficient at its insertion (k>=1).
        vector<Mask> options;
        for(Mask v:next){
            if(is_principal[u&v])options.push_back(v);
            if((v&u)==u)options.push_back(v|newbit);
        }
        is_principal[path[k]]=1;
        visit(k+1,pending,options);
        is_principal[path[k]]=0;
        for(Mask a=active&u;a;a&=a-1)--inside[first(a)];
    }
}
int main(int argc,char**argv){
    if(argc!=2 || (bound=atoi(argv[1]))<2 || bound>22)return 2;
    path[0]=1;is_principal[1]=1;
    visit(1,0,{1});
    printf("bound=%d complete_obstructions=%llu visited=",bound,(unsigned long long)endings);
    for(int i=1;i<=bound;++i)printf("%s%llu",i==1?"":",",(unsigned long long)nodes[i]);
    puts("");return 0;
}
