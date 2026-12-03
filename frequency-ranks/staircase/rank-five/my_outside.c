// 主任 12/03 11:1x: Codex fk_b5_exact §2 の「打集合の外側の圧縮」評価を、Codex のコードを読まずに再実装。
// k=5（頭4）、b 低点、S=打集合（s 点）、外側 m=4+(b-s) 座標。列 J_j ⊆ S（j=外側座標、j∈P_i ⇔ i∈J_j）の重複組合せを全部。
// 強制セル: (T,∅) 全非空 T⊆S、(T,{j}) 全非空 T⊆J_j。R0=セル数、a_i=i を含むセル数。T=S のセル数が b-s+1 未満なら差を加算。
// c_i=2^{|P_i|}-1-|P_i|。M<=16+R0+floor(sum_i[(d-a_i)+min(d-a_i,c_i)]/2)。反例の余地: d>=max(b,max a_i)、d<=DMAX で
// floor(24d/7)+1 <= bound（一般 b: floor((17+b)d/b)+1 <= bound）。
#include <stdio.h>
#include <stdlib.h>
int s,m,b,DMAX; long cnt=0,bad=0; int col[32];
void check(){
  cnt++;
  long R0=(1L<<s)-1; long a[8]; int P[8]={0};
  for(int i=0;i<s;i++){a[i]=1L<<(s-1);}
  long fullS=1;
  for(int j=0;j<m;j++){int J=col[j]; int k=__builtin_popcount(J); if(!k) continue; R0+=(1L<<k)-1;
    for(int i=0;i<s;i++) if(J>>i&1){a[i]+=1L<<(k-1); P[i]++;}
    if(J==(1<<s)-1) fullS++; }
  long need=b-s+1; if(fullS<need){long df=need-fullS; R0+=df; for(int i=0;i<s;i++) a[i]+=df;}
  long amax=0; for(int i=0;i<s;i++) if(a[i]>amax) amax=a[i];
  long d0 = amax>b?amax:b;
  for(long d=d0; d<=DMAX; d++){
    long sum=0; for(int i=0;i<s;i++){long x=d-a[i]; long c=(1L<<P[i])-1-P[i]; sum+= x + (x<c?x:c);}
    long bound=16+R0+sum/2;
    long Mmin=((17+b)*d)/b+1;
    if(Mmin<=bound){ bad++; if(bad<=5){printf("open: s=%d d=%ld bound=%ld Mmin=%ld cols=",s,d,bound,Mmin); for(int j=0;j<m;j++) printf("%x ",col[j]); printf("\n");} break; }
  }
}
void rec(int j,int lo){ if(j==m){check();return;} for(int c=lo;c<(1<<s);c++){col[j]=c; rec(j+1,c);} }
int main(int argc,char**argv){ b=atoi(argv[1]); s=atoi(argv[2]); DMAX=atoi(argv[3]); m=4+b-s; rec(0,0); printf("b=%d s=%d m=%d DMAX=%d configs=%ld open=%ld\n",b,s,m,DMAX,cnt,bad); }
