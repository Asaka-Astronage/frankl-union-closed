// Count all passing sorted column-mask lists, with the points in S labelled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using std::array;
using std::vector;
namespace marked {
void init(int low,int size,int depth);
void check(const vector<int> &columns,const vector<int> &ds);
void report();
}
using Counts=array<int,10>;
using Key=std::uint64_t;

struct BlockCounts {
    int s;
    vector<int> masks[10];
    std::unordered_map<Key,long long> cache[10][14];
    explicit BlockCounts(int size):s(size) {
        for(int j=1;j<(1<<s);++j) masks[__builtin_popcount(j)].push_back(j);
    }
    long long count(int k,int n,Counts degrees) {
        if(n==0 || k==s || k==0) return 1;
        std::sort(degrees.begin(),degrees.begin()+s);
        Key key=0;
        for(int i=0;i<s;++i) key=(key<<4)+degrees[i];
        auto &memo=cache[k][n];
        auto found=memo.find(key);
        if(found!=memo.end()) return found->second;
        // Count (matrix multiset, distinguished copy) in two ways.
        long long total=0;
        for(int mask:masks[k]) {
            int upto=n, from=0;
            for(int i=0;i<s;++i) {
                if(mask>>i&1) upto=std::min(upto,degrees[i]);
                else from=std::max(from,degrees[i]);
            }
            upto=std::min(upto,n-from);
            for(int l=1;l<=upto;++l) {
                Counts rest=degrees;
                for(int i=0;i<s;++i) if(mask>>i&1) rest[i]-=l;
                total+=count(k,n-l,rest);
            }
        }
        assert(total%n==0);
        return memo[key]=total/n;
    }
};
struct Row {
    Counts chosen{};
    int p=0, load=0;
    vector<int> quota;
};
struct Detail {
    int b,s,m,base,rows,total_load;
    Counts c{},p{},target{},assignment{};
    vector<int> ds,required;
    vector<Row> choices;
    vector<int> by_size[14], optimistic[14];
    BlockCounts blocks;
    long long profiles=0,signatures=0, representatives=0;
    int depth=0;
    long long stride=1, seen=0, offset=0;
    Detail(int low,int size):b(low),s(size),m(5+low-size),blocks(size) {}
    void row_types(int k,Row t) {
        if(k==s+1) {
            int j=choices.size();
            for(int d:ds) {
                int minimum=(33+b)*d/b+1;
                int harris=d*(1<<m)/((1<<m)+std::max(0,minimum-32-d));
                int slack=d-base-t.load;
                int quota=std::min({slack,(1<<t.p)-1-t.p,harris-1-t.p});
                int B=s*d-total_load, K=minimum-32-rows;
                if(quota<0 || B-slack+quota<K) quota=-1;
                t.quota.push_back(quota);
                auto &u=optimistic[t.p];
                size_t idx=t.quota.size()-1;
                u[idx]=std::max(u[idx],quota);
            }
            choices.push_back(t);
            by_size[t.p].push_back(j);
            return;
        }
        for(int n=0;n<=c[k];++n) {
            t.chosen[k]=n;
            if(k!=s || n==c[k]) row_types(k+1,t);
            ++t.p;
            t.load+=1<<(k-1);
        }
    }
    // Enumerate the sorted columns of one size class with exact row sums.
    // Different classes concatenate in size order; the marked checker sorts masks.
    void generate(int k,int left,int first,Counts &need,vector<int> &columns,
                  const vector<int> &valid) {
        if(!left) {
            while(++k<=s && c[k]==0) {}
            if(k>s) {
                if(seen++%stride==offset) marked::check(columns,valid);
                return;
            }
            Counts new_need{};
            for(int i=0;i<s;++i) new_need[i]=choices[assignment[i]].chosen[k];
            generate(k,c[k],0,new_need,columns,valid);
            return;
        }
        int must=0,allowed=0;
        for(int i=0;i<s;++i) {
            if(need[i]==left) must|=1<<i;
            if(need[i]) allowed|=1<<i;
        }
        const auto &masks=blocks.masks[k];
        for(int x=first;x<(int)masks.size();++x) {
            int mask=masks[x];
            if((mask&must)!=must || (mask&~allowed)) continue;
            for(int i=0;i<s;++i) need[i]-=(mask>>i)&1;
            columns.push_back(mask);
            generate(k,left-1,x,need,columns,valid);
            columns.pop_back();
            for(int i=0;i<s;++i) need[i]+=(mask>>i)&1;
        }
    }
    bool enough_quota(size_t index) const {
        int sum=0;
        for(int i=0;i<s;++i) {
            int value=choices[assignment[i]].quota[index];
            if(value<0) return false;
            sum+=value;
        }
        return sum>=required[index];
    }

    void accept() {
        ++signatures;
        static const int fact[]={1,1,2,6,24,120,720,5040,40320,362880};
        int copies=fact[s];
        for(int i=0;i<s;) {
            int j=i+1;
            while(j<s && assignment[j]==assignment[i]) ++j;
            copies/=fact[j-i]; i=j;
        }
        long long weight=copies;
        for(int k=1;k<s;++k) if(c[k]) {
            Counts deg{};
            for(int i=0;i<s;++i) deg[i]=choices[assignment[i]].chosen[k];
            weight*=blocks.count(k,c[k],deg);
        }
        // Every admissible row-sum vector in a uniform column class is
        // realizable by cyclic allocation.
        assert(weight>0);
        profiles+=weight;
        const long long end=representatives+weight/copies;
        if(depth && (stride==1 || representatives+(offset-representatives%stride+stride)%stride<end)) {
            vector<int> valid;
            for(size_t j=0;j<ds.size();++j) {
                if(enough_quota(j)) valid.push_back(ds[j]);
            }
            vector<int> columns(c[0],0);
            Counts empty{};
            seen=representatives;
            generate(0,0,0,empty,columns,valid);
            assert(seen==end);
        }
        representatives=end;
    }
    Counts min_rest[10]{},max_rest[10]{};
    void fill(int i,Counts &left,const vector<int> &indexes) {
        int start=(i && p[i]==p[i-1]) ? assignment[i-1] : 0;
        for(int j:by_size[p[i]]) {
            if(j<start) continue;
            const Row &row=choices[j];
            bool good=true;
            for(int k=1;k<=s;++k) {
                int rest=left[k]-row.chosen[k];
                if(rest<min_rest[i+1][k] || rest>max_rest[i+1][k]) {
                    good=false;break;
                }
            }
            if(!good) continue;
            assignment[i]=j;
            if(i+1==s) {
                for(int u:indexes) {
                    if(enough_quota(u)) { accept();break; }
                }
            } else {
                for(int k=1;k<=s;++k) left[k]-=row.chosen[k];
                fill(i+1,left,indexes);
                for(int k=1;k<=s;++k) left[k]+=row.chosen[k];
            }
        }
    }
    void try_sizes() {
        vector<int> indexes;
        for(int j=0;j<(int)ds.size();++j) {
            int u=0;
            bool possible=true;
            for(int i=0;i<s;++i) {
                int best=optimistic[p[i]][j];
                if(best<0) { possible=false; break; }
                u+=best;
            }
            if(possible && u>=required[j]) indexes.push_back(j);
        }
        if(indexes.empty()) return;
        // Try the middle degree first; all retained degrees are still checked.
        std::rotate(indexes.begin(),indexes.begin()+indexes.size()/2,indexes.end());
        Counts saved=p;
        std::sort(p.begin(),p.begin()+s,[&](int x,int y){
            if(by_size[x].size()!=by_size[y].size()) return by_size[x].size()<by_size[y].size();
            return x<y;
        });
        for(int i=s-1;i>=0;--i) for(int k=1;k<=s;++k) {
            min_rest[i][k]=min_rest[i+1][k]+std::max(0,p[i]-(m-c[0]-c[k]));
            max_rest[i][k]=max_rest[i+1][k]+std::min(p[i],c[k]);
        }
        fill(0,target,indexes);
        p=saved;
    }
    void sizes(int i,int low,int sum) {
        if(i==s) { if(sum==0) try_sizes();return; }
        for(int v=std::max(low,sum-(s-i-1)*(m-c[0]));v*(s-i)<=sum;++v) {
            if(v>m-c[0] || by_size[v].empty()) continue;
            p[i]=v;
            sizes(i+1,v,sum-v);
        }
    }
    void run() {
        int reserve=std::max(0,b-s-c[s]);
        rows=(1<<s)-1+reserve;
        base=(1<<(s-1))+reserve;
        total_load=s*base;
        int n=0;
        for(int k=1;k<=s;++k) {
            target[k]=k*c[k]; n+=target[k];
            rows+=c[k]*((1<<k)-1);
            total_load+=target[k]*(1<<(k-1));
        }
        for(auto &v:by_size) v.clear();
        for(auto &v:optimistic) v.assign(ds.size(),-1);
        required.clear(); choices.clear();
        for(int d:ds) required.push_back(2*((33+b)*d/b+1-32-rows)-(s*d-total_load));
        row_types(1,Row{});
        sizes(0,c[s],n);
    }
};

int main(int argc,char **argv) {
    if(argc!=3 && argc!=6) return 2;
    int b=std::atoi(argv[1]),s=std::atoi(argv[2]);
    if(b<11 || b>12 || s<4 || s>9) return 2;
    Detail detail(b,s);
    if(argc==6) {
        detail.depth=std::atoi(argv[3]); detail.stride=std::atoll(argv[4]);
        detail.offset=std::atoll(argv[5]);
        if(detail.stride<1 || detail.offset<0 || detail.offset>=detail.stride) return 2;
        marked::init(b,s,detail.depth);
    }
    std::string line;
    int hist=0;
    while(std::getline(std::cin,line)) {
        if(line.compare(0,5,"hist ")) continue;
        auto pos=line.find('|');
        if(pos==std::string::npos) return 2;
        std::istringstream a(line.substr(5,pos-5)),b(line.substr(pos+1));
        for(int i=0;i<=s;++i) if(!(a>>detail.c[i])) return 2;
        detail.ds.clear();
        int d;
        while(b>>d) detail.ds.push_back(d);
        detail.run();
        ++hist;
    }
    if(detail.depth) marked::report();
    std::cout<<hist<<" "<<detail.signatures<<" "<<detail.profiles<<" "<<detail.representatives<<"\n";
}
