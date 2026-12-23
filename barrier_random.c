/* Proposition B (barrier for the triple-resultant method): the random construction of the proof.
 *
 * H = ceil((100 Q^2 / log Q)^{1/5}), alphabet A = (H/2, H], a = |A|, t = floor(Q/H) - 1.
 * For each prime p in (Q, 2Q]: S_p = {0, g1, g1+g2, ..., g1+...+gt} with gaps i.i.d. uniform on A
 * (pseudo-random, seeded by p). Checks:
 *   (T) for every pattern (h,h') with h, h' <= L:  C(h,h') = sum_p log p * #{x : x, x+h, x+h+h' in S_p}
 *       (all triples, consecutive or not) is at most B(h,h') = h (h' log(2h+h'+2) + 1), the bound of Lemma T(1);
 *   (S) Stewart's per-prime bound: #{x : x, x+d in S_p} <= d for every d >= 1 (all d are checked: for d > t
 *       it holds trivially since |S_p| = t+1);
 *   (D) per prime, the number of triples with pattern (h,h') is <= min(h,h') (implied by (S); checked for h,h' <= L).
 * Prints max C/B, max pairs/d, max triples/min(h,h'), and sum |S_p| / (Q^{8/5} (log Q)^{-4/5}).
 *
 * Usage: ./barrier_random Q LMULT      (L = LMULT * H)
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
#include <string.h>

static uint64_t sm(uint64_t *s) { uint64_t z = (*s += 0x9E3779B97F4A7C15ULL); z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL; return z ^ (z >> 31); }

int main(int argc, char **argv) {
    long Q = argc > 1 ? atol(argv[1]) : 100000;
    int LM = argc > 2 ? atoi(argv[2]) : 4;
    double lq = log((double)Q);
    long H = (long)ceil(pow(100.0 * Q * (double)Q / lq, 0.2));
    long lo = H / 2 + 1, a = H - H / 2;           /* A = {H/2+1, ..., H} */
    long t = Q / H - 1, L = LM * H;
    /* sieve primes in (Q, 2Q] */
    char *comp = calloc(2 * Q + 1, 1);
    for (long i = 2; i * i <= 2 * Q; i++) if (!comp[i]) for (long j = i * i; j <= 2 * Q; j += i) comp[j] = 1;
    double *C = calloc((size_t)(L + 1) * (L + 1), sizeof(double));
    int *tp = calloc((size_t)(L + 1) * (L + 1), sizeof(int));   /* per-prime triple counts */
    long *touched = malloc(sizeof(long) * 64 * (t + 1) * 64 + 16); /* indices touched in tp for reset */
    long *pc = calloc(t + 2, sizeof(long));                      /* per-prime pair counts by difference d <= t+1 */
    long *s = malloc(sizeof(long) * (t + 1));
    long nprimes = 0; double sumS = 0, maxpair = 0, maxtrip = 0;
    long maxpair_p = 0, maxpair_d = 0;
    for (long p = Q + 1; p <= 2 * Q; p++) {
        if (comp[p]) continue;
        nprimes++;
        uint64_t st = (uint64_t)p * 0x2545F4914F6CDD1DULL;
        s[0] = 0;
        for (long i = 1; i <= t; i++) s[i] = s[i - 1] + lo + (long)(((unsigned __int128)sm(&st) * (uint64_t)a) >> 64);
        sumS += t + 1;
        double lp = log((double)p);
        /* pairs with difference <= t+1 */
        for (long i = 0; i <= t; i++)
            for (long j = i + 1; j <= t && s[j] - s[i] <= t + 1; j++) pc[s[j] - s[i]]++;
        for (long d = 1; d <= t + 1; d++) if (pc[d]) { double r = (double)pc[d] / d; if (r > maxpair) { maxpair = r; maxpair_p = p; maxpair_d = d; } pc[d] = 0; }
        /* triples with h, h' <= L */
        long nt = 0;
        for (long i = 0; i <= t; i++)
            for (long j = i + 1; j <= t && s[j] - s[i] <= L; j++) {
                long h = s[j] - s[i];
                for (long k = j + 1; k <= t && s[k] - s[j] <= L; k++) {
                    long hh = s[k] - s[j], idx = h * (L + 1) + hh;
                    C[idx] += lp;
                    if (tp[idx]++ == 0) touched[nt++] = idx;
                }
            }
        for (long u = 0; u < nt; u++) {
            long idx = touched[u], h = idx / (L + 1), hh = idx % (L + 1);
            double r = (double)tp[idx] / (h < hh ? h : hh);
            if (r > maxtrip) maxtrip = r;
            tp[idx] = 0;
        }
    }
    double maxratio = 0; long bh = 0, bhh = 0;
    for (long h = 1; h <= L; h++) for (long hh = 1; hh <= L; hh++) {
        double c = C[h * (L + 1) + hh];
        if (c == 0) continue;
        double B = h * (hh * log(2.0 * h + hh + 2) + 1);
        if (c / B > maxratio) { maxratio = c / B; bh = h; bhh = hh; }
    }
    printf("Q=%ld H=%ld a=%ld t=%ld L=%ld primes=%ld\n", Q, H, a, t, L, nprimes);
    printf("(T) all triples with h,h' <= %ld*H: max C/B = %.3f at (h,h')=(%ld,%ld)\n", (long)LM, maxratio, bh, bhh);
    printf("(S) Stewart per prime, all d: max #pairs/d = %.3f (p=%ld, d=%ld)\n", maxpair, maxpair_p, maxpair_d);
    printf("(D) per prime, h,h' <= %ld*H: max #triples/min(h,h') = %.3f\n", (long)LM, maxtrip);
    printf("sum|S_p| = %.0f = %.3f Q^{8/5}(log Q)^{-4/5}\n", sumS, sumS / (pow((double)Q, 1.6) / pow(lq, 0.8)));
    return 0;
}
