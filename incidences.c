/*
 * Incidences (n, q): q prime <= Q, 1 <= n <= min(N, q-1), q | n! + 1.
 * Prints every incidence "n q" (unsorted).  Cost ~ pi(Q) * N multiplications.
 * Used to test the pigeonhole criterion of PIGEONHOLE.md:
 *     I(N,Q) = #incidences with n <= N, q <= Q   versus   N.
 * Usage: incidences N Q > file
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <omp.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 N = strtoull(argv[1], 0, 10), Q = strtoull(argv[2], 0, 10);
    u64 B = (u64)sqrtl((long double)Q) + 2;
    char *cs = calloc(B + 1, 1); u64 *bp = malloc(8 * (B + 1)); size_t nb = 0;
    for (u64 i = 2; i <= B; i++) if (!cs[i]) { bp[nb++] = i; for (u64 j = i * i; j <= B; j += i) cs[j] = 1; }
    const u64 SEG = 1u << 21; u64 nseg = Q / (2 * SEG) + 1;
    #pragma omp parallel for schedule(dynamic, 1)
    for (u64 s = 0; s < nseg; s++) {
        u64 lo = 2 * s * SEG + 1, hi = lo + 2 * SEG; if (hi > Q + 1) hi = Q + 1; if (lo >= hi) continue;
        unsigned char *sv = calloc(SEG, 1);
        for (size_t k = 1; k < nb; k++) { u64 p = bp[k]; if (p * p >= hi) break;
            u64 st = p * p; if (st < lo) st = ((lo + p - 1) / p) * p; if (!(st & 1)) st += p;
            for (u64 j = st; j < hi; j += 2 * p) sv[(j - lo) >> 1] = 1; }
        char buf[1 << 16]; size_t bl = 0;
        for (u64 j = 0; lo + 2 * j < hi; j++) {
            if (sv[j]) continue; u64 q = lo + 2 * j; if (q < 3) continue;
            u64 L = N < q - 1 ? N : q - 1, f = 1;
            for (u64 n = 1; n <= L; n++) {
                f = (f * n) % q;   /* q < 2^32, n < 2^32: no overflow */
                if (f == q - 1) { bl += snprintf(buf + bl, sizeof buf - bl, "%llu %llu\n", (unsigned long long)n, (unsigned long long)q);
                    if (bl > sizeof buf - 64) {
                        #pragma omp critical
                        fwrite(buf, 1, bl, stdout);
                        bl = 0; } }
            }
        }
        #pragma omp critical
        fwrite(buf, 1, bl, stdout);
        free(sv);
    }
    return 0;
}
