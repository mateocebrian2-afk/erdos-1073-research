/* brute force: for each composite c < X, run c's test (Greathouse): m = k! mod c for k=1..,
   stop when gcd(m,c)>1; report if m == c-1 at some point. O(X * P^-(c)) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int c_, char**v){ u64 X=strtoull(v[1],0,10);
  unsigned char *comp=calloc(X,1); u64 *lpf=calloc(X,8);
  for(u64 i=2;i<X;i++) if(!lpf[i]) for(u64 j=i;j<X;j+=i){ if(!lpf[j]) lpf[j]=i; if(j>i) comp[j]=1; }
  for(u64 c=4;c<X;c++){ if(!comp[c]) continue; u64 p=lpf[c]; u64 m=1;
    for(u64 k=1;k<p;k++){ m=(u64)(((u128)m*k)%c); if(m==c-1){ printf("%llu %llu\n",(unsigned long long)c,(unsigned long long)k); break; } } }
  return 0; }
