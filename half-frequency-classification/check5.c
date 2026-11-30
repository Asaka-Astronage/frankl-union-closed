/* n=5 audit: enumerate all nonempty union-closed families on [5] (bitmask over 32 subsets),
   check T (freq<=1/2 => power set mod twins) and inequality (1) of PROOF_fair_dependence
   with d_+ maximised over ALL 168 up-sets of 2^[4]. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
static uint32_t *fam4; static int nf4=0;
static int ups[200]; static uint16_t upm[200]; static int nup=0;
static int isuc(uint32_t F,int n){ for(int x=0;x<(1<<n);x++) if(F>>x&1) for(int y=x+1;y<(1<<n);y++) if(F>>y&1) if(!(F>>(x|y)&1)) return 0; return 1;}
static double h2(double p){return (p<=0||p>=1)?0:-p*log2(p)-(1-p)*log2(1-p);}
static double kl(double r,double s){ if(r<=s) return 0; if(s<=0) return INFINITY; double t=0; if(r>0)t+=r*log2(r/s); if(r<1)t+=(1-r)*log2((1-r)/(1-s)); return t;}
static int rem(int x,int i){return (x&((1<<i)-1))|((x>>(i+1))<<i);}
int main(){
  /* union-closed families on 4 points incl. empty family */
  fam4=malloc(sizeof(uint32_t)*70000);
  for(uint32_t F=0;F<65536;F++) if(isuc(F,4)) fam4[nf4++]=F;
  /* upsets on 4 points */
  for(int bits=0;bits<65536;bits++){ int ok=1; for(int s=0;s<16&&ok;s++) if(bits>>s&1) for(int j=0;j<4;j++) if(!(bits>>(s|(1<<j))&1)){ok=0;break;} if(ok) upm[nup++]=bits; }
  fprintf(stderr,"uc4=%d upsets4=%d\n",nf4,nup);
  long nfam=0,nT=0,nTbad=0,n1=0; double worst=1e9; uint32_t worstF=0; int worsti=-1;
  for(int a=0;a<nf4;a++){ uint32_t F1=fam4[a]; uint32_t stab=0;
    if(F1){ for(int x=0;x<16;x++){int ok=1; for(int y=0;y<16;y++) if(F1>>y&1) if(!(F1>>(x|y)&1)){ok=0;break;} if(ok) stab|=1u<<x;} }
    for(int b=0;b<nf4;b++){ uint32_t F0=fam4[b]; if(!F0&&!F1) continue; if(F1 && (F0&~stab)) continue;
      uint32_t F = F0 | (F1<<16); nfam++;
      int M=__builtin_popcount(F); int freq[5]={0};
      for(int x=0;x<32;x++) if(F>>x&1) for(int j=0;j<5;j++) if(x>>j&1) freq[j]++;
      int allhalf=1; for(int j=0;j<5;j++) if(2*freq[j]>M) allhalf=0;
      if(allhalf){ nT++;
        /* twin classes among active points */
        uint32_t cols[5]; int k=0; for(int j=0;j<5;j++){ uint32_t c=0; for(int x=0;x<32;x++) if((F>>x&1)&&(x>>j&1)) c|=1u<<x; if(!c) continue; int dup=0; for(int t=0;t<k;t++) if(cols[t]==c) dup=1; if(!dup) cols[k++]=c; }
        if(M!=(1<<k)){ nTbad++; printf("T VIOLATION %08x\n",F);} }
      for(int i=0;i<5;i++){
        int A[32],B[32],na=0,nb=0;
        for(int x=0;x<32;x++) if(F>>x&1){ if(x>>i&1) B[nb++]=rem(x,i); else A[na++]=rem(x,i);} 
        if(!na||!nb) continue;
        double w=(double)nb/M; int pm=0; for(int j=0;j<5;j++) if(j!=i&&freq[j]>pm) pm=freq[j];
        double delta=fmax((double)pm/M-0.5,0.0); double L=log2((double)M);
        double lhs=delta*(L-h2(w)); double best=0;
        for(int u=0;u<nup;u++){ int ra=0,sb=0; for(int t=0;t<na;t++) if(upm[u]>>A[t]&1) ra++; for(int t=0;t<nb;t++) if(upm[u]>>B[t]&1) sb++; double d=kl((double)ra/na,(double)sb/nb); if(d>best) best=d; }
        double rhs=w*(1-w)*(0.5*log2((double)na/nb)+best); n1++;
        if(lhs-rhs<worst){worst=lhs-rhs;worstF=F;worsti=i;}
        if(lhs-rhs< -1e-9) printf("(1) VIOLATION F=%08x i=%d lhs=%g rhs=%g\n",F,i,lhs,rhs);
      }
    }
  }
  printf("n=5: families=%ld freq<=1/2=%ld T-violations=%ld (1)-instances=%ld min slack=%g at F=%08x i=%d\n",nfam,nT,nTbad,n1,worst,worstF,worsti);
  return 0;
}
