/* For each prime p in (Q,2Q], compute n! mod p for 0<=n<p and count
   C2(H) = #{(n,h): h<=H, n+h<p, n! = (n+h)!}          (pairs = sum_h rho_h(p) restricted to n+h<p)
   C3(H) = #{(n,h,h'): h,h'<=H, n! = (n+h)! = (n+h+h')!} (= sum_{h,h'} common roots of F_h, F_h'(X+h))
   Usage: ./window_triples Q H                                                         */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static int isprime(long n){ if(n<2) return 0; for(long d=2; d*d<=n; d++) if(n%d==0) return 0; return 1; }
int main(int argc, char **argv){
  long Q = atol(argv[1]); int H = atoi(argv[2]);
  uint32_t *f = malloc(sizeof(uint32_t)*(2*Q+2));
  long np = 0; double c2 = 0, c3 = 0; long c3h[8] = {0};
  for (long p = Q+1; p <= 2*Q; p++) {
    if (!isprime(p)) continue; np++;
    uint64_t v = 1; f[0] = 1;
    for (long n = 1; n < p; n++) { v = v * n % p; f[n] = (uint32_t)v; }
    for (long n = 0; n < p; n++) {
      for (int h = 1; h <= H && n + h < p; h++) {
        if (f[n+h] != f[n]) continue;
        c2++;
        for (int h2 = 1; h2 <= H && n + h + h2 < p; h2++)
          if (f[n+h+h2] == f[n]) { c3++; int m = h > h2 ? h : h2; for (int t = 0; t < 8; t++) if (m <= (H >> t)) c3h[t]++; }
      }
    }
  }
  printf("Q=%ld H=%d primes=%ld  pairs C2=%.0f (per prime %.3f, H*pi/..: %.3f)  triples C3=%.0f",
         Q, H, np, c2, c2/np, (double)H, c3);
  printf("  | C3 with max gap <= H/2^t:");
  for (int t = 0; t < 8 && (H>>t) >= 1; t++) printf(" [%d]%ld", H>>t, c3h[t]);
  printf("\n");
  return 0;
}
