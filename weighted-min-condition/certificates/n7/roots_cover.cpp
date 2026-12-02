// Independent completeness check: for EVERY tuple (R1..R6), |Rj|=j, subsets of [7], and every
// anchor size k in 3..6, some root in the certificate is an image of (R1..R6, R_k) under a point permutation.
// Canonical form: minimum over all 5040 permutations of the 6-tuple (lexicographic), computed for roots,
// and checked for all 26,471,025 tuples via a hash set of root canonical forms (per k).
#include <vector>
#include <array>
#include <set>
#include <string>
#include <iostream>
#include <algorithm>
#include <cstdio>
using namespace std;
typedef array<unsigned char,6> T;
vector<array<int,128>> perms;
T canon(const T& r){ T best={255,255,255,255,255,255};
  for(auto&m:perms){ T x; for(int j=0;j<6;j++) x[j]=m[r[j]]; if(x<best) best=x; } return best; }
int main(){
  array<int,7> p={0,1,2,3,4,5,6};
  do{ array<int,128> m{}; for(int s=0;s<128;s++) for(int i=0;i<7;i++) if(s>>i&1) m[s]|=1<<p[i]; perms.push_back(m);}while(next_permutation(p.begin(),p.end()));
  set<T> rootset[7]; string tag; long long nroots=0;
  // read root lines only
  while(cin>>tag){ if(tag!="p"){ string rest; getline(cin,rest); continue; }
    unsigned long long H,L; int a; T r; cin>>H>>L>>a; for(int j=0;j<6;j++){int v;cin>>v;r[j]=v;}
    int k=__builtin_popcount(a); if(r[k-1]!=a){puts("BAD anchor");return 1;}
    if(!rootset[k].insert(canon(r)).second){printf("dup root k=%d\n",k);}
    nroots++; }
  printf("roots read %lld, distinct canon per k: %zu %zu %zu %zu\n",nroots,rootset[3].size(),rootset[4].size(),rootset[5].size(),rootset[6].size());
  // enumerate tuples by their canonical forms: canonical tuples are those equal to their own canon; count orbits
  vector<int> bysize[8]; for(int s=1;s<128;s++) bysize[__builtin_popcount(s)].push_back(s);
  long long missing=0; set<T> orbits; T r;
  vector<array<int,128>> stab; for(auto&m:perms) if(m[1]==1) stab.push_back(m);
  auto canon0=[&](const T& r){ T best={255,255,255,255,255,255}; for(auto&m:stab){ T x; for(int j=0;j<6;j++) x[j]=m[r[j]]; if(x<best) best=x; } return best; };
  // Orbit check: every orbit has a representative with R1={0} (point 0) etc.; instead check all tuples with
  // R1=1 (point 0) -- every orbit meets this slice since S7 is transitive on R1. 26,471,025/7 tuples.
  for(int a2:bysize[2]) for(int a3:bysize[3]) for(int a4:bysize[4]) for(int a5:bysize[5]) for(int a6:bysize[6]){
    r={1,(unsigned char)a2,(unsigned char)a3,(unsigned char)a4,(unsigned char)a5,(unsigned char)a6};
    orbits.insert(canon0(r)); }
  printf("orbits %zu\n",orbits.size());
  for(int k=3;k<=6;k++) for(auto&o:orbits) if(!rootset[k].count(o)){ missing++; }
  for(int k=3;k<=6;k++) for(auto&o:rootset[k]) if(!orbits.count(o)) { puts("root not a valid orbit"); return 1; }
  printf("missing %lld\n",missing);
}
