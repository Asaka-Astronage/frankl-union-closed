// Section 2. A histogram records how many outside axes have each |J_j|.
// A row type records how many axes of each size contain a given point of S.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <vector>
using std::array;
using std::vector;
constexpr int limit = 18;
using Counts = array<int,limit>;
struct Type {
    Counts v{};
    int axes = 0, load = 0;
};
struct Scan {
    int b, s, m, cells;
    vector<int> ds;
    Counts count{}, target{};
    vector<Type> types;
    long long histograms = 0, live = 0, pairs = 0;
    struct Choice {
        int index, quota;
    };
    vector<Choice> options;

    Scan(int low_points, int hit_size)
        : b(low_points), s(hit_size), m(5+b-s), cells(1<<m) {}

    void make_types(int k, Type type) {
        if(k>s) {
            types.push_back(type);
            return;
        }
        for(int n=0; n<=count[k]; ++n) {
            if(k!=s || n==count[k]) {
                type.v[k]=n;
                make_types(k+1,type);
            }
            ++type.axes;
            type.load+=1<<(k-1);
        }
    }

    bool solve(int left, int first, Counts &remain, int need) {
        if(left==0) return need<=0;
        for(int pos=first; pos<(int)options.size(); ++pos) {
            const auto [index,quota]=options[pos];
            if(left*quota<need) break;
            const auto &v=types[index].v;
            bool fit=true;
            for(int k=1;k<=s;++k)
                if(v[k]>remain[k] || remain[k]-v[k]>(left-1)*count[k]) {
                    fit=false;
                    break;
                }
            if(!fit) continue;
            for(int k=1;k<=s;++k) remain[k]-=v[k];
            bool ok=solve(left-1,pos,remain,need-quota);
            for(int k=1;k<=s;++k) remain[k]+=v[k];
            if(ok) return true;
        }
        return false;
    }
    void histogram() {
        ++histograms;
        int reserve=std::max(0,b-s-count[s]);
        int rows=(1<<s)-1+reserve, load=s*((1<<(s-1))+reserve);
        for(int k=1;k<=s;++k) {
            rows+=count[k]*((1<<k)-1);
            load+=count[k]*k*(1<<(k-1));
            target[k]=k*count[k];
        }
        bool made_types=false, any=false;
        for(int d:ds) {
            int M=(33+b)*d/b+1;
            int K=M-32-rows, B=s*d-load;
            if(B<0 || B<K) continue;
            if(!made_types) {
                types.clear();
                make_types(1,Type{});
                made_types=true;
            }
            int harris=d*cells/(cells+std::max(0,M-32-d));
            options.clear();
            for(int j=0;j<(int)types.size();++j) {
                const Type &t=types[j];
                int slack=d-(1<<(s-1))-reserve-t.load;
                int quota=std::min({slack,(1<<t.axes)-1-t.axes,harris-1-t.axes});
                if(quota>=0 && B-slack+quota>=K)
                    options.push_back({j,quota});
            }
            std::sort(options.begin(),options.end(),[](Choice a,Choice b){
                return a.quota!=b.quota ? a.quota>b.quota : a.index<b.index;
            });
            if(!solve(s,0,target,2*K-B)) continue;
            if(!any) {
                std::cout<<"hist";
                for(int k=0;k<=s;++k) std::cout<<" "<<count[k];
                std::cout<<" |";
            }
            std::cout<<" "<<d;
            ++pairs;
            any=true;
        }
        if(any) {
            ++live;
            std::cout<<"\n";
        }
    }
    void enumerate(int k,int left) {
        if(k==s) {
            count[k]=left;
            histogram();
            return;
        }
        for(int n=0;n<=left;++n) {
            count[k]=n;
            enumerate(k+1,left-n);
        }
    }
};
int main(int argc,char **argv) {
    if(argc!=3) return 2;
    int b=std::atoi(argv[1]),s=std::atoi(argv[2]);
    if(b<9 || b>12 || s<1 || s>b) return 2;
    Scan scan(b,s);
    int d;
    while(std::cin>>d) scan.ds.push_back(d);
    scan.enumerate(0,scan.m);
    std::cout<<"total "<<scan.histograms<<" "<<scan.live<<" "<<scan.pairs<<"\n";
}
