// All labelled full-support families on five points, with and without the empty row.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
using namespace std;
struct Minimum {
    int d=1, m=1;
    long long count=0;
    uint32_t witness=0;
    void update(int x, int size, uint32_t family) {
        if (x*m < d*size) { d=x; m=size; count=0; witness=family; }
        if (x*m == d*size) ++count;
    }
};
array<uint32_t,5> columns{};
array<Minimum,5> best{};
long long total=0, separated=0;
void visit(int row, uint32_t family) {
    if (row == 0) {
        total+=2;
        array<int,5> degrees;
        for (int i=0;i<5;++i) {
            for (int j=0;j<i;++j)
                if (!(family & (columns[i]^columns[j]))) return;
            degrees[i]=__builtin_popcount(family & columns[i]);
        }
        separated+=2;
        sort(degrees.rbegin(),degrees.rend());
        for (auto mask : {family, family|1u}) {
            int size=__builtin_popcount(mask);
            for(int k : {2,4}) best[k].update(degrees[k],size,mask);
        }
        return;
    }
    visit(row-1,family);
    for (uint32_t rest=family;rest;rest &= rest-1) {
        int other=__builtin_ctz(rest);
        if (!(family & (1u<<(other|row)))) return;
    }
    visit(row-1,family|(1u<<row));
}
int main() {
    for(int i=0;i<5;++i) for(int x=0;x<32;++x)
        if(x & (1<<i)) columns[i]|=1u<<x;
    visit(30,1u<<31);
    cout<<"n=5 labelled full support "<<total<<", separating "<<separated<<"\n";
    for(int k : {2,4}) {
        auto r=best[k];
        cout<<"k="<<k+1<<" d/M="<<r.d<<"/"<<r.m<<" labelled minimizers="<<r.count<<" rows:";
        for(int x=0;x<32;++x) if(r.witness & (1u<<x)) cout<<" "<<x;
        cout<<"\n";
    }
}
