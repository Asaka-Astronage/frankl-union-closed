// Read 64-bit member masks, check all pairwise unions, and compute longest chains.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using Row = uint64_t;
int main() {
    std::vector<Row> rows;
    for (Row a; std::cin>>a;) rows.push_back(a);
    std::sort(rows.begin(),rows.end());
    std::unordered_set<Row> family(rows.begin(),rows.end());
    if (rows.empty() || family.size()!=rows.size()) return 1;
    std::vector<int> heights(rows.size());
    for (size_t j=0;j<rows.size();++j) {
        Row b=rows[j];
        for (size_t i=0;i<j;++i) {
            Row u=rows[i]|b;
            if (u==b) heights[j]=std::max(heights[j],heights[i]+1);
            else if (!family.count(u)) return 2;
        }
    }
    Row top=rows.back(), common=top;
    for (int t=0;t<=*std::max_element(heights.begin(),heights.end());++t) {
        int size=0,count[64]={};
        for (size_t j=0;j<rows.size();++j) if (heights[j]>=t) {
            ++size;
            for (Row b=rows[j];b;b&=b-1) ++count[__builtin_ctzll(b)];
        }
        Row popular=0;
        for (int j=0;j<64;++j) if (2*count[j]>=size) popular|=Row(1)<<j;
        common&=popular;
        std::cout<<"t="<<t<<" members="<<size<<" popular="<<std::hex<<popular
                 <<" common="<<common<<std::dec<<" W_min="<<*std::min_element(count,count+7)
                 <<" W_max="<<*std::max_element(count,count+7)<<"\n";
    }
    return 0;
}
