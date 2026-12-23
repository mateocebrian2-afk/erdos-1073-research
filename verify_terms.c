/* Soundness: for each line "u n": check u composite, every prime factor of u exceeds n,
   and n! == -1 (mod u). Prints count of passes and failures. */
#include <stdio.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(){ u64 u,n; long ok=0,bad=0;
  while(scanf("%llu %llu",(unsigned long long*)&u,(unsigned long long*)&n)==2){
    u64 p=0; for(u64 d=2; d*d<=u; d++) if(u%d==0){p=d;break;}
    int good = p!=0 && n<p;               /* composite; least prime factor > n */
    u64 f=1%u; for(u64 i=2;i<=n && good;i++) f=(u64)(((u128)f*i)%u);
    good = good && (f+1)%u==0;
    if(good) ok++; else { bad++; printf("FAIL %llu %llu\n",(unsigned long long)u,(unsigned long long)n); } }
  printf("ok=%ld bad=%ld\n",ok,bad); return 0; }
