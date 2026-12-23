/* Jacobi-Wilson family for Erdos #1073.
   For odd s: q = (27 s^2 + 1)/4, p = (9 s^2 + 1)/2, so 3p - 1 = 2q and p - 1 = 2(q-1)/3.
   If p, q are prime and ((q-1)/3)! = 1 (mod q), then pq | (p-1)! + 1  (Wilson at p,
   third-index lemma at q).  For every prime q of this shape (whether or not p is prime)
   we record F = ((q-1)/3)! mod q, which is a cube root of unity (third-index lemma (4)),
   and several candidate cubic characters, to look for a rule deciding which root F is.
   Cube roots of unity mod q: w+ = (-1 + 1/(3s))/2, w- = (-1 - 1/(3s))/2 (since 27 s^2 = -1).
   Output per prime q: s q pprime Fclass c2 c3 cs c3s  where class in {0:1, 1:w+, 2:w-}.
   Build: gcc -O3 -march=native -fopenmp -o jacobi_family jacobi_family.c
   Usage: ./jacobi_family SMAX [SMIN [ONLY_P_PRIME]]  (needs q < 2^32, i.e. SMAX <= 25000)                 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static uint64_t mulm(uint64_t a, uint64_t b, uint64_t m) { return (u128)a * b % m; }
static uint64_t powm(uint64_t a, uint64_t e, uint64_t m) {
    uint64_t r = 1; a %= m;
    while (e) { if (e & 1) r = mulm(r, a, m); a = mulm(a, a, m); e >>= 1; }
    return r;
}
static int is_prime(uint64_t n) {
    if (n < 2) return 0;
    static const uint64_t sp[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};
    for (int i = 0; i < 12; i++) { if (n % sp[i] == 0) return n == sp[i]; }
    uint64_t d = n - 1; int r = 0; while (!(d & 1)) { d >>= 1; r++; }
    for (int i = 0; i < 12; i++) {
        uint64_t x = powm(sp[i], d, n);
        if (x == 1 || x == n - 1) continue;
        int ok = 0;
        for (int k = 1; k < r; k++) { x = mulm(x, x, n); if (x == n - 1) { ok = 1; break; } }
        if (!ok) return 0;
    }
    return 1;
}
static uint64_t inv(uint64_t a, uint64_t m) { return powm(a, m - 2, m); }

int main(int argc, char **argv) {
    long smax = argc > 1 ? atol(argv[1]) : 2000;
    long smin = argc > 2 ? atol(argv[2]) : 1;      /* optional: start of the s range */
    int only_pprime = argc > 3 ? atoi(argv[3]) : 0; /* optional: keep only q with p = (9s^2+1)/2 prime */
    long ns = 0; long *S = malloc(sizeof(long) * (smax + 1));
    for (long s = (smin | 1); s <= smax; s += 2) {
        uint64_t q = (27ULL * s * s + 1) / 4;
        if (is_prime(q) && (!only_pprime || is_prime((9ULL * s * s + 1) / 2))) S[ns++] = s;
    }
    char (*line)[160] = malloc(160 * (size_t)ns);
    #pragma omp parallel for schedule(dynamic, 1)
    for (long k = ns - 1; k >= 0; k--) {
        long s = S[k];
        uint64_t q = (27ULL * s * s + 1) / 4, p = (9ULL * s * s + 1) / 2, m = (q - 1) / 3;
        uint64_t F = 1;
        for (uint64_t i = 2; i <= m; i++) F = F * i % q;      /* q < 2^32 */
        uint64_t i2 = inv(2, q), t = inv(3 * (uint64_t)s % q, q);
        uint64_t wp = mulm((q - 1 + t) % q, i2, q), wm = mulm((q - 1 + q - t) % q, i2, q);
        #define CLS(v) ((v) == 1 ? 0 : (v) == wp ? 1 : (v) == wm ? 2 : 9)
        int fc = CLS(F);
        int c2 = CLS(powm(2, m, q)), c3 = CLS(powm(3, m, q)), cs = CLS(powm(s, m, q)),
            c3s = CLS(powm(3 * (uint64_t)s, m, q));
        snprintf(line[k], 160, "%ld %lu %d %d %d %d %d %d", s, (unsigned long)q, is_prime(p),
                 fc, c2, c3, cs, c3s);
    }
    for (long k = 0; k < ns; k++) puts(line[k]);
    return 0;
}
