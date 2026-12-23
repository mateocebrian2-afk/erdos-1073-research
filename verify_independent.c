/*
 * Independent check of enumerate.c, organised by the LEAST prime factor.
 * For every odd prime p with p*p <= X-1:
 *   N_p = { n < p : n! = -1 (mod p) }            (direct loop, modulus p^k for powers)
 *   for each n in N_p: Q = { primes q in (p, (X-1)/p] : q | n!+1 }   (direct loop per q)
 *   then every composite u <= X-1 with least prime p and witness n is
 *   p^a * (product of distinct... or repeated q's), a >= 1, built from p and Q.
 * Only plain 128-bit % arithmetic, no Montgomery, no (n,r)-pair inversion.
 * Usage: verify_independent X   -> prints sorted unique u
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 XM1;
static u64 *out; static size_t no, cap;
static void add(u64 u){ if(no==cap){cap=cap?2*cap:1024; out=realloc(out,cap*8);} out[no++]=u; }
static u64 factmod(u64 n, u64 m){ u64 f=1%m; for(u64 i=2;i<=n;i++) f=(u64)(((u128)f*i)%m); return f; }
static int val_ok(u64 n, u64 r, int e){ /* r^e | n!+1 ? */
  u64 m=1; for(int i=0;i<e;i++){ if(m > XM1 / r) return 0; m*=r; }
  return (factmod(n,m)+1)%m==0; }
static void rec(u64 n, u64 *Q, int k, int i, u64 prod, int cnt){
  if(i==k){ if(cnt>=2) add(prod); return; }
  rec(n,Q,k,i+1,prod,cnt);
  u64 pp=prod;
  for(int e=1;;e++){ if(pp > XM1/Q[i]) break; pp*=Q[i]; if(e>=2 && !val_ok(n,Q[i],e)) break; rec(n,Q,k,i+1,pp,cnt+e); }
}
static int cmp(const void*a,const void*b){ u64 x=*(u64*)a,y=*(u64*)b; return x<y?-1:x>y; }
int main(int c,char**v){
  u64 X=strtoull(v[1],0,10); XM1=X-1;
  u64 lim=XM1/3+1; unsigned char *cp=calloc(lim+1,1);
  for(u64 i=2;i*i<=lim;i++) if(!cp[i]) for(u64 j=i*i;j<=lim;j+=i) cp[j]=1;
  for(u64 p=3;p*p<=XM1;p+=2){ if(cp[p]) continue;
    u64 f=1;
    for(u64 n=1;n<p;n++){ f=(u64)(((u128)f*n)%p); if(f!=p-1) continue;
      /* witness n for least prime p: collect q in (p, XM1/p] dividing n!+1 */
      u64 *Q=malloc(sizeof(u64)*64); int k=0, capq=64;
      Q[k++]=p;                                  /* p itself (exponent >=1 forced below) */
      for(u64 q=p+2;q<=XM1/p;q+=2){ if(cp[q]) continue;
        if((factmod(n,q)+1)%q==0){ if(k==capq){capq*=2;Q=realloc(Q,capq*8);} Q[k++]=q; } }
      /* force exponent of p >= 1: recurse on remaining with prod=p, then allow p^e, e>=2 */
      u64 pp=p; int e=1;
      for(;;){ rec(n,Q,k,1,pp,e); if(pp > XM1/p) break; pp*=p; e++; if(!val_ok(n,p,e)) break; }
      free(Q);
    }
  }
  qsort(out,no,8,cmp);
  u64 last=0; for(size_t i=0;i<no;i++) if(out[i]!=last){ printf("%llu\n",(unsigned long long)out[i]); last=out[i]; }
  return 0;
}
