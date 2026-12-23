/* Third indices n = (p-1)/3, 2(p-1)/3 for primes p = 1 (mod 3).
   For each such prime p <= P: m = (p-1)/3, F = m! mod p, and the representation
   4p = r^2 + 27 s^2 with r = 1 (mod 3).  Checks:
     (i)   Gauss: F^3 * r = 1 (mod p)                       [THIRDS.md, Lemma]
     (ii)  F = -1 never happens                             [(p-1)/3 never in N_p]
     (iii) F = 1  only when r = 1                           [2(p-1)/3 in N_p => r = 1]
     (iv)  for r = 1, which cube root of unity F is
   Build: gcc -O3 -march=native -fopenmp -o third_indices third_indices.c -lm
   Usage: ./third_indices P                                                    */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
static uint64_t mulm(uint64_t a, uint64_t b, uint64_t p) { return (u128)a * b % p; }

int main(int argc, char **argv) {
    long P = argc > 1 ? atol(argv[1]) : 1000000;
    char *comp = calloc(P + 1, 1);
    for (long i = 2; i * i <= P; i++) if (!comp[i]) for (long j = i * i; j <= P; j += i) comp[j] = 1;
    long np = 0; long *pr = malloc(sizeof(long) * (P / 2 + 10));
    for (long p = 13; p <= P; p++) if (!comp[p] && p % 3 == 1) pr[np++] = p;
    long bad_gauss = 0, minus1 = 0, one = 0, one_r_not1 = 0, r1 = 0, r1_F1 = 0, r1_Fw = 0, r1_other = 0;
    FILE *out = fopen("third_indices_r1.txt", "w");
    #pragma omp parallel for schedule(dynamic, 64) reduction(+:bad_gauss,minus1,one,one_r_not1,r1,r1_F1,r1_Fw,r1_other)
    for (long k = 0; k < np; k++) {
        uint64_t p = pr[k], m = (p - 1) / 3, F = 1;
        for (uint64_t i = 2; i <= m; i++) F = mulm(F, i, p);
        long r = 0, s;
        for (s = 1; 27 * s * s < 4 * (long)p; s++) {
            long t = 4 * (long)p - 27 * s * s, q = (long)llround(sqrt((double)t));
            while (q * q > t) q--; while ((q + 1) * (q + 1) <= t) q++;
            if (q * q == t) { r = (q % 3 == 1) ? q : -q; break; }
        }
        uint64_t rm = (uint64_t)(((r % (long)p) + (long)p) % (long)p);
        uint64_t F3 = mulm(mulm(F, F, p), F, p);
        if (mulm(F3, rm, p) != 1) bad_gauss++;
        if (F == p - 1) minus1++;
        if (F == 1) { one++; if (r != 1) one_r_not1++; }
        if (r == 1) {
            r1++;
            if (F == 1) r1_F1++; else if (F3 == 1) r1_Fw++; else r1_other++;
            #pragma omp critical
            fprintf(out, "%lu %ld %d\n", (unsigned long)p, s, F == 1 ? 1 : (F3 == 1 ? 3 : 0));
        }
    }
    fclose(out);
    printf("P=%ld primes_p=1mod3_(13..P)=%ld\n", P, np);
    printf("Gauss check F^3*r=1 failures: %ld\n", bad_gauss);
    printf("F=-1 ((p-1)/3 in N_p): %ld\n", minus1);
    printf("F=1 (2(p-1)/3 in N_p): %ld, of which r!=1: %ld\n", one, one_r_not1);
    printf("primes with r=1: %ld; F=1: %ld, F nontrivial cube root: %ld, other: %ld\n", r1, r1_F1, r1_Fw, r1_other);
    return 0;
}
