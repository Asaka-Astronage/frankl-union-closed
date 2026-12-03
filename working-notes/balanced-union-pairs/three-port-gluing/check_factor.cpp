// Exact factorization of a specified eight-cell count vector into fair local tables.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>

using Table = std::array<int,8>;
using Mask = std::uint32_t;
struct Local { Table count{}, first{}, second{}; };
std::vector<Local> tables;
int full = 0;

void enumerate(int row, Mask family) {
    if (row >= 0) {
        enumerate(row-1, family);
        for (Mask rest=family; rest; rest &= rest-1) {
            int join = row | std::countr_zero(rest);
            if (!(family & (Mask{1} << join))) return;
        }
        enumerate(row-1, family | (Mask{1} << row));
        return;
    }
    Local data;
    for (Mask rest=family; rest; rest &= rest-1) {
        int r=std::countr_zero(rest), u=r%8;
        ++data.count[u];
        data.first[u] += (r&8) ? 1 : -1;
        data.second[u] += (r&16) ? 1 : -1;
    }
    if (*std::min_element(data.count.begin(),data.count.end())==0) return;
    ++full;
    if (*std::max_element(data.count.begin(),data.count.end())==1) return;
    for (int u=0;u<8;++u) {
        data.first[u] *= 12/data.count[u];
        data.second[u] *= 12/data.count[u];
    }
    tables.push_back(data);
}

bool factor(const Table& remaining, const std::set<Table>& available, std::set<Table>& seen) {
    if (*std::max_element(remaining.begin(),remaining.end())==1) return true;
    if (!seen.insert(remaining).second) return false;
    for (const Table& t:available) {
        Table next{};
        int u=0;
        for (;u<8 && remaining[u]%t[u]==0;++u) next[u]=remaining[u]/t[u];
        if (u==8 && factor(next,available,seen)) return true;
    }
    return false;
}
int main() {
    enumerate(30, Mask{1} << 31);
    std::cout<<"full-support local tables on five active points "<<full<<'\n';
    int inputs=0, realizable=0, rejected_prime=0;
    Table target;
    while (std::cin >> target[0]) {
        for (int i=1;i<8;++i) if (!(std::cin>>target[i])) return 2;
        std::set<Table> available;
        int compatible=0, has_top_three=0;
        for (const Local& t:tables) {
            int u=0, x=0, y=0;
            for (;u<8 && target[u]%t.count[u]==0;++u) {
                x+=target[u]*t.first[u]; y+=target[u]*t.second[u];
            }
            if (u==8 && !x && !y) {
                ++compatible;
                has_top_three += t.count[7]==3;
                available.insert(t.count);
            }
        }
        bool missing=false;
        for (int u=0;u<8;++u) for (int p : {2,3}) {
            if (target[u]%p) continue;
            if (std::none_of(available.begin(),available.end(),[&](const Table& t){return t[u]%p==0;})) missing=true;
        }
        std::set<Table> seen;
        ++inputs;
        rejected_prime+=missing;
        realizable+=(!missing && factor(target,available,seen));
        if (target==Table{1,512,512,1,27,486,486,27}) {
            std::cout<<"extreme profile: locally fair nonunit tables "<<compatible
                     <<" distinct signatures "<<available.size()<<" c111=3 tables "<<has_top_three<<'\n';
            for (const auto& v:available) {
                std::cout<<" signature";
                for (auto x:v) std::cout<<" "<<x;
                std::cout<<'\n';
            }
        }
    }
    std::cout<<"critical positive profiles "<<inputs<<" excluded by one missing prime "<<rejected_prime
             <<" realizable "<<realizable<<'\n';
    assert(inputs==1768 && realizable==0);
}
