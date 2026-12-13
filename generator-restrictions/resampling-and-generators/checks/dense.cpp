// Finite checks for the generator-density note. Count directly on physical rows,
// without using the dual filters, pivot/partner scores, or symmetry pruning.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Row=uint64_t;
struct Counts{
    long long representations=0,pivots=0,dense=0,quarterDense=0,sharp=0,over=0,forms[2]={};
} count0;
void check(bool b){if(!b){cerr<<"failed assertion\n";exit(1);}}
bool free_set(const vector<Row>&g){
    for(size_t i=0;i<g.size();i++){
        Row val=g[i];for(size_t j=0;j<g.size();j++)if(i!=j)val&=~g[j];
        if(!val)return false;
    }
    return true;
}
vector<Row> generate(const vector<Row>&g){
    vector<Row> a{0};a.reserve(1<<g.size());
    for(Row x:g){
        auto size=a.size();
        for(size_t j=0;j<size;j++)a.push_back(a[j]|x);
    }
    sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());
    return a;
}
bool boolean(const vector<Row>&F){
    vector<Row> atoms;
    for(Row r:F)if(r){
        bool ok=true;
        for(Row y:atoms)if((y&r)==y){ok=false;break;}
        if(ok)atoms.push_back(r);
    }
    return free_set(atoms)&&generate(atoms)==F;
}
void test(int k,const vector<int>&masks,int last_only){
    int v=1<<k,half=v/2,m=masks.size();
    check(m<64);vector<Row> gens(k,0);
    for(int j=0;j<m;j++)for(int i=0;i<k;i++)if(masks[j]>>i&1)gens[i]|=Row(1)<<j;
    if(find(gens.begin(),gens.end(),Row(0))!=gens.end())return;
    ++count0.representations;
    vector<Row> F=generate(gens);
    vector<int>d(m,0);
    for(Row r:F)for(;r;r&=r-1)d[countr_zero(r)]++;
    int mx=*max_element(d.begin(),d.end());
    for(int x=last_only?m-1:0;x<m;x++)if(d[x]==mx){
        vector<Row>L;
        for(Row r:F)if(!(r>>x&1))L.push_back(r);
        check(L.size()>=2);
        for(int dup=0;dup<2;dup++){
            // An identical second x column provides one more partner.
            // Other duplicates have no effect for this fixed pivot.
            int fourDnum=10*(F.size()+1);
            bool fair=false;
            for(int j=0;j<m;j++)if(j!=x||dup){
                int both=0;
                for(Row r:L)both+=!(r>>j&1);
                int loss=4*both+2*abs(d[x]-d[j]);
                fourDnum=min(fourDnum,loss);
                if(2*both==(int)L.size()&&2*d[j]==(int)F.size())fair=true;
            }
            for(int del=0;del<=1;del++){
                ++count0.pivots;
                int N=F.size()-del;
                int w=fourDnum-4*del;
                if(N>=half){
                    ++count0.dense;
                    check(w<=N);
                    if(w==N){
                        ++count0.quarterDense;
                        check(!del&&fair&&boolean(L));
                    }
                }
                if(w>N)++count0.over;
                if(w<N)check(w*(half+1)<=half*N);
                bool sharp=w*(half+1)==half*N;
                if(sharp){
                    ++count0.sharp;
                    check(!del&&N==half+1&&boolean(L));
                }
                if(!del&&N==half+1){
                    bool found=false;
                    for(int b=0;b<k;b++){
                        vector<Row> H=gens;
                        H.erase(H.begin()+b);
                        if(!free_set(H))continue;
                        found=true;
                        vector<Row> body=generate(H);
                        check(!binary_search(body.begin(),body.end(),gens[b]));
                        if(k<5)continue;
                        int mask=((1<<k)-1)^(1<<b);
                        int I=masks[x]&mask;
                        bool present=masks[x]>>b&1;
                        bool form=present?(I&&I!=mask):I==mask;
                        for(int j=0;j<m;j++)if(j!=x||dup){
                            int J=masks[j]&mask;
                            form&=popcount(unsigned(J))<=1||
                                  (present&&I==J&&popcount(unsigned(I))==2);
                        }
                        if(form)++count0.forms[present];
                        check(form==sharp);
                    }
                    if(sharp)check(found);
                }
            }
        }
    }
}
void report(int k){
    cout<<"k="<<k<<" representations="<<count0.representations<<" pivot_cases="<<count0.pivots
        <<" dense="<<count0.dense<<" dense_quarter="<<count0.quarterDense
        <<" gap_equality="<<count0.sharp<<" above_quarter="<<count0.over;
    if(k>=5)cout<<" deleted_x_absent="<<count0.forms[0]<<" deleted_x_present="<<count0.forms[1];
    cout<<endl;
}
int main(){
    for(int k=3;k<=5;k++){
        count0={};vector<int>base,more;
        for(int i=1;i<(1<<k)-1;i++)
            (k<=4||popcount(unsigned(i))<=2?base:more).push_back(i);
        for(int set=1;set<(1<<base.size());set++){
            vector<int> masks;
            for(int i=0;i<(int)base.size();i++)if(set>>i&1)masks.push_back(base[i]);
            test(k,masks,0);
            for(int u:more){
                masks.push_back(u);
                test(k,masks,1);
                masks.pop_back();
            }
        }
        report(k);
    }
    // For d=4 vary which private points lie in R. Optionally add
    // a point occurring only in R, and any one extra point.
    count0={};
    for(int I=1;I<16;I++)for(int flag=0;flag<2;flag++){
        if(I==15&&flag)continue;
        for(int subset=0;subset<32;subset++)for(int extra=0;extra<31;extra++){
            vector<int> a;
            int pivot=I|(flag<<4);
            for(int i=1;i<=8;i*=2){
                int v=i|((subset&i)?16:0);
                if(v!=pivot)a.push_back(v);
            }
            if(subset&16)a.push_back(16);
            if(extra&&extra!=pivot&&find(a.begin(),a.end(),extra)==a.end())a.push_back(extra);
            a.push_back(pivot);
            test(5,a,1);
        }
    }
    cout<<"additional_k5 ";report(5);
    // Cube with one more generator, at all dimensions below.
    for(int k=6;k<=13;k++){
        count0={};int d=k-1,x=1<<d;
        for(int t=1;t<=d;t++){
            vector<int> A;
            for(int i=0;i<d;i++)A.push_back((1<<i)|(i<t?x:0));
            A.push_back(x-1);
            test(k,A,1);
            if(t==d)continue;
            // Add the full top with a private coordinate.
            vector<int> B{x};
            for(int i=0;i<d;i++)B.push_back((1<<i)|x);
            B.push_back(x|((1<<t)-1));
            test(k,B,1);
        }
        check(count0.sharp>=2*d-1);
        report(k);
    }
    cout<<"PASS"<<endl;
}
