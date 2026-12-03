#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>

int main() {
    constexpr int n = 4, rows = 1 << n, unit = 12;
    std::array<int, rows + 1> worst{}, counts{}, sharp{};
    for (int set = 1; set < (1 << rows); ++set) {
        int size = __builtin_popcount((unsigned)set);
        int total = 0;
        for (int i = 0; i < n; ++i) {
            std::vector<int> left, right;
            for (int x = 0; x < rows; ++x) if (set & (1 << x))
                ((x & (1 << i)) ? right : left).push_back(x);
            if (right.size() > left.size()) right.swap(left);
            int states = 1 << right.size();
            std::vector<int> dp(states, -1000);
            dp[0] = 0;
            for (int x : left)
                for (int mask = states - 1; mask >= 0; --mask) {
                    if (dp[mask] < 0) continue;
                    for (size_t j = 0; j < right.size(); ++j)
                        if (!(mask & (1 << j))) {
                            int next = mask | (1 << j);
                            int weight = unit / __builtin_popcount((unsigned)(x ^ right[j]));
                            dp[next] = std::max(dp[next], dp[mask] + weight);
                        }
                }
            total += *std::max_element(dp.begin(), dp.end());
        }
        if (total > worst[size]) { worst[size] = total; sharp[size] = set; }
        ++counts[size];
    }
    for (int size = 1; size <= rows; ++size)
        std::printf("%d %d %d %d\n", size, counts[size], worst[size], sharp[size]);
}
