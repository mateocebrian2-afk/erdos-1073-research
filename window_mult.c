/* For primes p in (Q,2Q]: does some window of M consecutive n in [0,p) contain three n with equal n! mod p?
   Equivalent: a triple n<n+h<n+h+h' with h+h' <= M-1.  Reports, for each M, the number of such primes
   and the proved bound on their number, sum_{h+h'<=M-1} log|R_{h,h'}| / log Q (Lemma T).
   Usage: ./window_mult Q                                                                 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
static int isprime(long n){ if(n<2) return 0; for(long d=2; d*d<=n; d++) if(n%d==0) return 0; return 1; }
int main(int argc,char**argv){
  long Q=atol(argv[1]); int Ms[]={8,12,16,24,32,48,64}; int nm=7; int MMAX=64;
  long bad[7]={0}; long np=0;
  uint32_t *f=malloc(sizeof(uint32_t)*(2*Q+2));
  for(long p=Q+1;p<=2*Q;p++){ if(!isprime(p)) continue; np++;
    uint64_t v=1; f[0]=1; for(long n=1;n<p;n++){v=v*n%p; f[n]=(uint32_t)v;}
    int minspan=1<<30;
    for(long n=0;n<p;n++){ int c=0;
      for(int s=1;s<MMAX && n+s<p;s++) if(f[n+s]==f[n]){ c++; if(c==2){ if(s<minspan) minspan=s; break; } } }
    for(int i=0;i<nm;i++) if(minspan<=Ms[i]-1) bad[i]++;
  }
  printf("Q=%ld primes=%ld\n",Q,np);
  for(int i=0;i<nm;i++){ int M=Ms[i]; double B=0;
    for(int h=1;h<M;h++) for(int h2=1;h+h2<=M-1;h2++) B+=h*(h2*log(2.0*h+h2+2)+1);
    printf("  M=%2d: primes with a value taken 3 times in some window of length M: %5ld  (%.2f%%)   proved bound %.0f\n",
           M,bad[i],100.0*bad[i]/np,B/log((double)Q)); }
  return 0; }
