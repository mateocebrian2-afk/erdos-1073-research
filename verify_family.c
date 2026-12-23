/* Direct check, independent of the third-index lemma: prints n! + 1 mod u.
   Build: gcc -O2 -o verify_family verify_family.c
   Example: ./verify_family 2380 8502551   (Jacobi-Wilson member s=23; expect 0)
   Loop:    while read u s p q; do ./verify_family $((p-1)) $u; done < jacobi_members.txt */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
int main(int argc,char**argv){ /* args: n u  -> prints n! mod u and u-1 */
  uint64_t n=strtoull(argv[1],0,10), u=strtoull(argv[2],0,10), f=1;
  for(uint64_t i=2;i<=n;i++) f=(u128)f*i%u;
  printf("n=%lu u=%lu n!+1 mod u = %lu\n",(unsigned long)n,(unsigned long)u,(unsigned long)((f+1)%u));
}
