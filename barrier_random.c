/* Proposition B (barrier for size arguments): the random construction of the proof.
 *
 * H = ceil((100 Q^2 / log Q)^{1/5}), alphabet A = (H/2, H], a = |A|, X = ceil(Q^{0.7}), t = floor((Q-X-H)/H).
 * For each prime p in (Q, 2Q]: an offset o_p uniform in [X, X+H-1], and
 * S_p = {o_p, o_p+g1, o_p+g1+g2, ..., o_p+g1+...+gt} with gaps i.i.d. uniform on A
 * (pseudo-random, seeded by p). S_p lies in [Q^{0.7}, Q). Checks:
 *   (T)  for every pattern (h,h') with h, h' <= LT:  C(h,h') = sum_p log p * #{x : x, x+h, x+h+h' in S_p}
 *        (all triples, consecutive or not) is at most B(h,h') = h (h' log(2h+h'+2) + 1), the bound of Lemma T(1);
 *   (S)  Stewart's per-prime bound: #{x : x, x+d in S_p} <= d for every d >= 1 (all d: for d > t it is trivial);
 *   (D)  per prime, #triples with pattern (h,h') <= min(h,h') (implied by (S); checked for h,h' <= LT);
 *   (A)  Lemma A's constraint: for every x and h <= LA, #{p : x, x+h in S_p} <= log|F_h(x)| / log Q,
 *        where log|F_h(x)| >= log((x+h)!/x!) - log 2 is used as the (smaller, hence safe) budget;
 *   (A') counting from n (lambda = -1): for every x, #{p : x in S_p} <= log(x!+1)/log Q >= lgamma(x+1)/log Q.
 *   (W)  witnesses near p (lambda = -1): for every j >= 1, #{p : p-1-j in S_p} <= log|j! - (-1)^j|/log Q,
 *        with budget (lgamma(j+1) - log 2)/log Q for j >= 2; also reports max(S_p)/Q.
 * Prints the worst ratio for each constraint and sum |S_p| / (Q^{8/5} (log Q)^{-4/5}).
 *
 * Usage: ./barrier_random Q LTMULT LAMULT [MAXBLOCKS]   (LT = LTMULT*H, LA = LAMULT*H; (A) is checked on
 *        x-blocks starting at Q^{0.7}, all of them unless MAXBLOCKS is given)
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
#include <string.h>

static uint64_t sm(uint64_t *s) { uint64_t z = (*s += 0x9E3779B97F4A7C15ULL); z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL; return z ^ (z >> 31); }
static long Q, H, lo, a, t, omin, omax;
static void gen(long p, long *s) {
    uint64_t st = (uint64_t)p * 0x2545F4914F6CDD1DULL;
    s[0] = omin + (long)(((unsigned __int128)sm(&st) * (uint64_t)(omax - omin + 1)) >> 64);
    for (long i = 1; i <= t; i++) s[i] = s[i - 1] + lo + (long)(((unsigned __int128)sm(&st) * (uint64_t)a) >> 64);
}

int main(int argc, char **argv) {
    Q = argc > 1 ? atol(argv[1]) : 100000;
    int LTM = argc > 2 ? atoi(argv[2]) : 4, LAM = argc > 3 ? atoi(argv[3]) : 2;
    long maxblocks = argc > 4 ? atol(argv[4]) : -1;
    double lq = log((double)Q);
    H = (long)ceil(pow(100.0 * Q * (double)Q / lq, 0.2));
    lo = H / 2 + 1; a = H - H / 2;
    omin = (long)ceil(pow((double)Q, 0.7)); omax = omin + H - 1;
    t = (Q - omin - H) / H;
    long LT = LTM * H, LA = LAM * H;
    char *comp = calloc(2 * Q + 1, 1);
    for (long i = 2; i * i <= 2 * Q; i++) if (!comp[i]) for (long j = i * i; j <= 2 * Q; j += i) comp[j] = 1;
    double *C = calloc((size_t)(LT + 1) * (LT + 1), sizeof(double));
    int *tp = calloc((size_t)(LT + 1) * (LT + 1), sizeof(int));
    long *touched = malloc(sizeof(long) * (size_t)(t + 1) * (4 * LTM + 2) * (4 * LTM + 2) + 16);
    long *pc = calloc(t + 2, sizeof(long));
    int *cx = calloc(Q, sizeof(int));                 /* (A'): #{p : x in S_p} */
    int *cw = calloc(2 * Q, sizeof(int));             /* (W): #{p : p-1-j in S_p} by j */
    double maxel = 0;
    long *s = malloc(sizeof(long) * (t + 1));
    long nprimes = 0; double sumS = 0, maxpair = 0, maxtrip = 0;
    for (long p = Q + 1; p <= 2 * Q; p++) {
        if (comp[p]) continue;
        nprimes++;
        gen(p, s);
        sumS += t + 1;
        double lp = log((double)p);
        for (long i = 0; i <= t; i++) { cx[s[i]]++; cw[p - 1 - s[i]]++; }
        if ((double)s[t] / Q > maxel) maxel = (double)s[t] / Q;
        for (long i = 0; i <= t; i++)
            for (long j = i + 1; j <= t && s[j] - s[i] <= t + 1; j++) pc[s[j] - s[i]]++;
        for (long d = 1; d <= t + 1; d++) if (pc[d]) { double r = (double)pc[d] / d; if (r > maxpair) maxpair = r; pc[d] = 0; }
        long nt = 0;
        for (long i = 0; i <= t; i++)
            for (long j = i + 1; j <= t && s[j] - s[i] <= LT; j++) {
                long h = s[j] - s[i];
                for (long k = j + 1; k <= t && s[k] - s[j] <= LT; k++) {
                    long idx = h * (LT + 1) + (s[k] - s[j]);
                    C[idx] += lp;
                    if (tp[idx]++ == 0) touched[nt++] = idx;
                }
            }
        for (long u = 0; u < nt; u++) {
            long idx = touched[u], h = idx / (LT + 1), hh = idx % (LT + 1);
            double r = (double)tp[idx] / (h < hh ? h : hh);
            if (r > maxtrip) maxtrip = r;
            tp[idx] = 0;
        }
    }
    double maxratio = 0; long bh = 0, bhh = 0;
    for (long h = 1; h <= LT; h++) for (long hh = 1; hh <= LT; hh++) {
        double c = C[h * (LT + 1) + hh];
        if (c == 0) continue;
        double B = h * (hh * log(2.0 * h + hh + 2) + 1);
        if (c / B > maxratio) { maxratio = c / B; bh = h; bhh = hh; }
    }
    /* (A') */
    double maxAp = 0; long xAp = 0;
    for (long x = 1; x < Q; x++) if (cx[x]) { double r = cx[x] / (lgamma((double)x + 1) / lq); if (r > maxAp) { maxAp = r; xAp = x; } }
    /* (W) */
    double maxW = 0; long jW = -1, bad01 = cw[0] + cw[1];
    for (long j = 2; j < 2 * Q; j++) if (cw[j]) { double r = cw[j] / ((lgamma((double)j + 1) - log(2.0)) / lq); if (r > maxW) { maxW = r; jW = j; } }
    /* (A): x-blocks starting at omin, regenerating the sets for each block */
    long X0 = 30000000L / (LA + 1); if (X0 > 100000) X0 = 100000;
    uint16_t *cA = malloc(sizeof(uint16_t) * (size_t)X0 * (LA + 1));
    double maxA = 0; long xA = 0, hA = 0, nb = 0, xmax = omax + t * H;
    for (long b0 = omin; b0 <= xmax && (maxblocks < 0 || nb < maxblocks); b0 += X0, nb++) {
        memset(cA, 0, sizeof(uint16_t) * (size_t)X0 * (LA + 1));
        for (long p = Q + 1; p <= 2 * Q; p++) {
            if (comp[p]) continue;
            gen(p, s);
            if (s[t] < b0 || s[0] >= b0 + X0) continue;
            for (long i = 0; i <= t; i++) {
                if (s[i] < b0 || s[i] >= b0 + X0) continue;
                for (long j = i + 1; j <= t && s[j] - s[i] <= LA; j++) cA[(s[i] - b0) * (LA + 1) + (s[j] - s[i])]++;
            }
        }
        for (long xi = 0; xi < X0; xi++) for (long h = 1; h <= LA; h++) {
            uint16_t c = cA[xi * (LA + 1) + h];
            if (!c) continue;
            double x = (double)(b0 + xi);
            double budget = (lgamma(x + h + 1) - lgamma(x + 1) - log(2.0)) / lq;
            if (c / budget > maxA) { maxA = c / budget; xA = b0 + xi; hA = h; }
        }
    }
    printf("Q=%ld H=%ld a=%ld t=%ld offsets in [%ld,%ld] primes=%ld\n", Q, H, a, t, omin, omax, nprimes);
    printf("(T)  all triples with h,h' <= %d*H: max C/B = %.3f at (h,h')=(%ld,%ld)\n", LTM, maxratio, bh, bhh);
    printf("(S)  Stewart per prime, all d: max #pairs/d = %.3f\n", maxpair);
    printf("(D)  per prime, h,h' <= %d*H: max #triples/min(h,h') = %.3f\n", LTM, maxtrip);
    printf("(A)  #{p: x, x+h in S_p} / (log|F_h(x)|/log Q), h <= %d*H, %ld x-blocks of %ld from Q^0.7%s: max = %.3f (x=%ld, h=%ld)\n",
           LAM, nb, X0, (maxblocks < 0 ? " (all x)" : ""), maxA, xA, hA);
    printf("(A') #{p: x in S_p} / (log(x!+1)/log Q), all x: max = %.4f (x=%ld)\n", maxAp, xAp);
    printf("(W)  #{p: p-1-j in S_p} / (log|j!-(-1)^j|/log Q), all j >= 2: max = %.2e (j=%ld); elements with j<=1: %ld; max(S_p)/Q = %.3f\n", maxW, jW, bad01, maxel);
    printf("sum|S_p| = %.0f = %.3f Q^{8/5}(log Q)^{-4/5}\n", sumS, sumS / (pow((double)Q, 1.6) / pow(lq, 0.8)));
    return 0;
}
