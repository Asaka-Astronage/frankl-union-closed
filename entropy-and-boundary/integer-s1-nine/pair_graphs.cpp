// Cover all labelled graph isomorphism types. Vertices are first ordered by degree.
// Within equal-degree, equal-prefix cells, neighbours of the next vertex form a prefix.
#include <array>
#include <iostream>
#include <algorithm>
constexpr int n=9;
int degree[n],remaining[n],adj[n];
unsigned long long count=0;
void row(int i);
void groups(int i,int j,int need){
    if(j==n){if(!need)row(i+1);return;}
    int end=j+1;
    while(end<n&&degree[j]==degree[end]&&((adj[j]^adj[end])&((1<<i)-1))==0)end++;
    int capacity=remaining[j]>0?end-j:0;
    for(int take=0;take<=std::min(capacity,need);take++){
        for(int h=j;h<j+take;h++){adj[i]|=1<<h;adj[h]|=1<<i;remaining[h]--;}
        groups(i,end,need-take);
        for(int h=j;h<j+take;h++){adj[i]^=1<<h;adj[h]^=1<<i;remaining[h]++;}
    }
}
void row(int i){
    if(i==n){
        for(int a:adj)std::cout<<a<<" ";
        std::cout<<"\n";++count;return;
    }
    for(int j=i;j<n;j++)if(remaining[j]>n-i-1||remaining[j]<0)return;
    groups(i,i+1,remaining[i]);
}
void sequences(int i,int ceiling,int sum){
    if(i==n){
        if(sum%2)return;
        std::copy(degree,degree+n,remaining);
        row(0);return;
    }
    for(int k=0;k<=ceiling;k++){degree[i]=k;sequences(i+1,k,sum+k);}
}
int main(){sequences(0,n-1,0);std::cerr<<count<<" graph templates\n";}
