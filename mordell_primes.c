/* Primes q = 3 mod 4, lo < q <= hi, with ((q-1)/2)! = -1 (mod q)  (Mordell: h(-q) = 1 mod 4).
   Prints q. Usage: mordell_primes lo hi */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef uint64_t u64;
int main(int c, char **v) {
    u64 lo = strtoull(v[1], 0, 10), hi = strtoull(v[2], 0, 10);
    char *cp = calloc(hi + 1, 1);
    for (u64 i = 2; i * i <= hi; i++) if (!cp[i]) for (u64 j = i * i; j <= hi; j += i) cp[j] = 1;
    u64 *Q = malloc(8 * (hi / 2)); long nq = 0;
    for (u64 q = lo + 1; q <= hi; q++) if (q > 3 && !cp[q] && q % 4 == 3) Q[nq++] = q;
    int *ok = calloc(nq, sizeof(int));
    #pragma omp parallel for schedule(dynamic, 8)
    for (long i = 0; i < nq; i++) { u64 q = Q[i], f = 1; for (u64 k = 2; k <= (q - 1) / 2; k++) f = f * k % q; ok[i] = (f == q - 1); }
    for (long i = 0; i < nq; i++) if (ok[i]) printf("%llu\n", (unsigned long long)Q[i]);
    return 0; }
