/* fast9.c -- the case q = 1 (mod 9) without factorials.
 *
 * By Theorem A (CUBE_ROOT.md), for primes q = 1 (mod 9), 4q = L^2 + 27M^2,
 * L = 1 (mod 3), M > 0, pi = (L + 3M sqrt(-3))/2:
 *     c(q) = -log_omega (L^{(q-1)/9} mod pi),
 * and L = M (sqrt(-3))^3 (mod pi) gives c(q) = log chi(3) - r(q) with
 *     r(q) = log_omega (M^{(q-1)/9} mod pi),  chi(3) = 3^{(q-1)/3} mod pi.
 * The program checks the last identity for every prime (given the definitions
 * used, this amounts to checking that M is a cube mod q, Corollary 3) and tabulates
 * c, r, the pair (c, log chi(3)), and r split by 2 | M, 3 | M, in dyadic
 * ranges of q.
 *
 * Usage: ./fast9 HI       (all primes q = 1 mod 9, 19 <= q < HI <= 4e9)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned long long u64;
typedef __uint128_t u128;
static u64 mulmod(u64 a, u64 b, u64 m) { return (u64)((u128)a * b % m); }
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1; a %= m; while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; } return r; }
static int isprime(u64 n) {
    if (n < 2) return 0;
    static const u64 sp[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};
    for (int i = 0; i < 12; i++) { if (n % sp[i] == 0) return n == sp[i]; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    static const u64 bases[] = {2, 3, 5, 7, 11, 13, 17};
    for (int i = 0; i < 7; i++) {
        u64 x = powmod(bases[i], d, n);
        if (x == 1 || x == n - 1) continue;
        int ok = 0; for (int r = 1; r < s; r++) { x = mulmod(x, x, n); if (x == n - 1) { ok = 1; break; } }
        if (!ok) return 0;
    }
    return 1;
}
static u64 sqrtmod(u64 a, u64 p) { /* Tonelli-Shanks */
    u64 q = p - 1; int s = 0; while (!(q & 1)) { q >>= 1; s++; }
    u64 z = 2; while (powmod(z, (p - 1) / 2, p) != p - 1) z++;
    u64 m = s, c = powmod(z, q, p), t = powmod(a, q, p), r = powmod(a, (q + 1) / 2, p);
    while (t != 1) { u64 i = 0, tt = t; while (tt != 1) { tt = mulmod(tt, tt, p); i++; }
        u64 b = c; for (u64 j = 0; j + 1 < m - i; j++) b = mulmod(b, b, p);
        m = i; c = mulmod(b, b, p); t = mulmod(t, c, p); r = mulmod(r, b, p); }
    return r;
}
static u64 isqrt(u64 n) { u64 r = (u64)sqrtl((long double)n); while (r * r > n) r--; while ((r + 1) * (r + 1) <= n) r++; return r; }

#define NB 40
long long T_c0, T_r0, T_n, cnt_c[NB][3], cnt_r[NB][3], cnt_cx[NB][3][3], cnt_r2[NB][2][3], cnt_r3[NB][2][3], tot[NB];

int main(int argc, char **argv) {
    u64 hi = strtoull(argv[1], 0, 10);
    for (u64 q = 19; q < hi; q += 18) {   /* q = 1 mod 18 */
        if (!isprime(q)) continue;
        /* Cornacchia: q = a^2 + 3 b^2 */
        u64 x = sqrtmod(q - 3, q); if (x > q / 2) x = q - x;
        u64 r0 = q, r1 = x, lim = isqrt(q);
        while (r1 > lim) { u64 t = r0 % r1; r0 = r1; r1 = t; }
        long long a = (long long)r1; u64 rem = q - r1 * r1;
        if (rem % 3) { fprintf(stderr, "cornacchia fails %llu\n", q); return 1; }
        long long b = (long long)isqrt(rem / 3);
        if ((u64)(b * b) * 3 != rem) { fprintf(stderr, "cornacchia fails2 %llu\n", q); return 1; }
        long long cand[3][2] = {{2 * a, 2 * b}, {a + 3 * b, a - b}, {a - 3 * b, a + b}};
        long long L = 0, M = 0;
        for (int i = 0; i < 3; i++) if (cand[i][1] % 3 == 0) { L = cand[i][0]; M = llabs(cand[i][1]) / 3; }
        if (M == 0) { fprintf(stderr, "no M %llu\n", q); return 1; }
        if (((L % 3) + 3) % 3 != 1) L = -L;
        if ((u64)(L * L + 27 * M * M) != 4 * q) { fprintf(stderr, "bad rep %llu\n", q); return 1; }
        u64 Lm = (u64)(((L % (long long)q) + (long long)q) % (long long)q);
        u64 s3 = (q - mulmod(Lm, powmod(mulmod(3, (u64)M, q), q - 2, q), q)) % q;
        u64 w = mulmod((s3 + q - 1) % q, powmod(2, q - 2, q), q), w2 = mulmod(w, w, q);
        #define LOG(z) ((z) == 1 ? 0 : (z) == w ? 1 : (z) == w2 ? 2 : -9)
        int t = LOG(powmod(Lm, (q - 1) / 9, q));
        int r = LOG(powmod((u64)M, (q - 1) / 9, q));
        int x3 = LOG(powmod(3, (q - 1) / 3, q));
        if (t < 0 || r < 0 || x3 < 0) { fprintf(stderr, "not in mu_3 at %llu\n", q); return 2; }
        int c = (3 - t) % 3;
        if ((x3 - r - c + 9) % 3 != 0) { fprintf(stderr, "identity fails at %llu\n", q); return 3; }
        int bin = 63 - __builtin_clzll(q);
        T_n++; T_c0 += (c == 0); T_r0 += (r == 0);
        tot[bin]++; cnt_c[bin][c]++; cnt_r[bin][r]++; cnt_cx[bin][c][x3]++;
        cnt_r2[bin][M % 2 == 0][r]++; cnt_r3[bin][M % 3 == 0][r]++;
    }
    printf("# q = 1 mod 9 primes below %llu, by dyadic range [2^k, 2^(k+1))\n", hi);
    printf("# k  n  P(c=0)  P(r=0)=P(c=log chi(3))  P(r=0|M odd) P(r=0|M even)  P(r=0|3!|M) P(r=0|3|M)\n");
    for (int k = 0; k < NB; k++) if (tot[k]) {
        double n = tot[k];
        long long od = cnt_r2[k][0][0] + cnt_r2[k][0][1] + cnt_r2[k][0][2], ev = cnt_r2[k][1][0] + cnt_r2[k][1][1] + cnt_r2[k][1][2];
        long long n3 = cnt_r3[k][0][0] + cnt_r3[k][0][1] + cnt_r3[k][0][2], y3 = cnt_r3[k][1][0] + cnt_r3[k][1][1] + cnt_r3[k][1][2];
        printf("%2d %9lld  %.4f  %.4f   %.4f %.4f   %.4f %.4f\n", k, tot[k], cnt_c[k][0] / n, cnt_r[k][0] / n,
               od ? (double)cnt_r2[k][0][0] / od : 0, ev ? (double)cnt_r2[k][1][0] / ev : 0,
               n3 ? (double)cnt_r3[k][0][0] / n3 : 0, y3 ? (double)cnt_r3[k][1][0] / y3 : 0);
    }
    printf("# total: n=%lld  P(c=0)=%.5f  P(r=0)=%.5f  (SE %.5f); the last range is truncated at HI\n", T_n, (double)T_c0 / T_n, (double)T_r0 / T_n, sqrt(2.0 / 9 / T_n));
    return 0;
}
