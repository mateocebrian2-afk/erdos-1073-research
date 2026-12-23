/* Check, for every prime p = 1 (mod 8) up to LIMIT, the congruence
       ((3(p-1)/8)!)^4 = +- b / (4 y^2)   (mod p),
   where p = a^2 + b^2 (b even) and p = x^2 + 2 y^2.  Also report the primes with
   3(p-1)/8 in N_p and which size case of 4y^2 = +-b (mod p) they fall in.
   Build: gcc -O3 -march=native -fopenmp -o octic_check octic_check.c ; Usage: ./octic_check LIMIT */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
static uint64_t mulm(uint64_t a,uint64_t b,uint64_t m){return (u128)a*b%m;}
static uint64_t powm(uint64_t a,uint64_t e,uint64_t m){uint64_t r=1;a%=m;while(e){if(e&1)r=mulm(r,a,m);a=mulm(a,a,m);e>>=1;}return r;}
static int isqrt_exact(uint64_t v,uint64_t *r){uint64_t s=(uint64_t)sqrtl((long double)v);while(s*s>v)s--;while((s+1)*(s+1)<=v)s++;*r=s;return s*s==v;}
int main(int argc,char**argv){
  uint64_t L=argc>1?strtoull(argv[1],0,10):1000000;
  char*c=calloc(L+1,1);for(uint64_t i=2;i*i<=L;i++)if(!c[i])for(uint64_t j=i*i;j<=L;j+=i)c[j]=1;
  long np=0,bad=0,hits=0;
  #pragma omp parallel for schedule(dynamic,64) reduction(+:np,bad,hits)
  for(uint64_t p=17;p<=L;p+=8){
    if(c[p])continue;
    uint64_t f=(p-1)/8,g=1;for(uint64_t i=2;i<=3*f;i++)g=g*i%p;
    uint64_t a=0,b=0,x=0,y=0,r;
    for(uint64_t t=2;t*t<p;t+=2)if(isqrt_exact(p-t*t,&r)){b=t;a=r;break;}
    for(uint64_t t=1;2*t*t<p;t++)if(isqrt_exact(p-2*t*t,&r)){y=t;x=r;break;}
    uint64_t lhs=powm(g,4,p), rhs=mulm(b%p,powm(4*y%p*y%p,p-2,p),p);
    np++; if(lhs!=rhs && lhs!=(p-rhs)%p) bad++;
    if(g==p-1){hits++;
      uint64_t y4=4*y*y; const char*cs= y4==b?"4y^2=b": y4==p-b?"4y^2=p-b": y4==p+b?"4y^2=p+b": y4==2*p-b?"4y^2=2p-b":"other";
      #pragma omp critical
      printf("hit p=%lu a=%lu b=%lu x=%lu y=%lu case %s\n",(unsigned long)p,(unsigned long)a,(unsigned long)b,(unsigned long)x,(unsigned long)y,cs);}
  }
  printf("primes p=1 mod 8 up to %lu: %ld, congruence failures: %ld, primes with 3(p-1)/8 in N_p: %ld\n",(unsigned long)L,np,bad,hits);
}
