/* ell_test.c -- ninth-power characters of the prime factors of M (also r(q) by omega(M) and M mod 27).
 *
 * For primes q = 1 (mod 9) below HI, 4q = L^2 + 27M^2 (L = 1 mod 3, M > 0),
 * and every prime l | M, tabulate
 *   (a) whether l^{(q-1)/3} = 1 (l is a cube mod q)       -- expected always;
 *   (b) r_l = log_omega(l^{(q-1)/9} mod pi) by l mod 9 (l != 3) and,
 *       for l = 3, by (M/3 mod 3, L mod 27).
 * Also, for all primes q = 1 (mod 3), checks (a) for every prime l | M.
 * Usage: ./ell_test HI
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned long long u64; typedef __uint128_t u128;
static u64 mulmod(u64 a, u64 b, u64 m) { return (u64)((u128)a * b % m); }
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1; a %= m; while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; } return r; }
static int isprime(u64 n) { if (n < 2) return 0; for (u64 p = 2; p < 40; p++) { if (n % p == 0) return n == p; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    u64 B[] = {2, 3, 5, 7, 11, 13, 17}; for (int i = 0; i < 7; i++) { u64 x = powmod(B[i], d, n); if (x == 1 || x == n - 1) continue;
        int ok = 0; for (int r = 1; r < s; r++) { x = mulmod(x, x, n); if (x == n - 1) { ok = 1; break; } } if (!ok) return 0; } return 1; }
static u64 sqrtmod(u64 a, u64 p) { u64 q = p - 1; int s = 0; while (!(q & 1)) { q >>= 1; s++; }
    u64 z = 2; while (powmod(z, (p - 1) / 2, p) != p - 1) z++;
    u64 m = s, c = powmod(z, q, p), t = powmod(a, q, p), r = powmod(a, (q + 1) / 2, p);
    while (t != 1) { u64 i = 0, tt = t; while (tt != 1) { tt = mulmod(tt, tt, p); i++; }
        u64 b = c; for (u64 j = 0; j + 1 < m - i; j++) b = mulmod(b, b, p); m = i; c = mulmod(b, b, p); t = mulmod(t, c, p); r = mulmod(r, b, p); }
    return r; }
static u64 isqrt(u64 n) { u64 r = (u64)sqrtl((long double)n); while (r * r > n) r--; while ((r + 1) * (r + 1) <= n) r++; return r; }
static int rep(u64 q, long long *Lp, long long *Mp) {
    u64 x = sqrtmod(q - 3, q); if (x > q / 2) x = q - x;
    u64 r0 = q, r1 = x, lim = isqrt(q); while (r1 > lim) { u64 t = r0 % r1; r0 = r1; r1 = t; }
    long long a = (long long)r1; u64 rem = q - r1 * r1; if (rem % 3) return 0;
    long long b = (long long)isqrt(rem / 3); if ((u64)(b * b) * 3 != rem) return 0;
    long long cand[3][2] = {{2 * a, 2 * b}, {a + 3 * b, a - b}, {a - 3 * b, a + b}};
    for (int i = 0; i < 3; i++) if (cand[i][1] % 3 == 0) { *Lp = cand[i][0]; *Mp = llabs(cand[i][1]) / 3; }
    if (((*Lp % 3) + 3) % 3 != 1) *Lp = -*Lp; return 1; }

long long byw[12][3], byM27[27][3], bysmall[2][3], tab[9][3], cube_fail = 0, cube_checks = 0, tab3[3][27][3];
int main(int argc, char **argv) {
    u64 hi = strtoull(argv[1], 0, 10);
    for (u64 q = 7; q < hi; q += 6) {
        if (!isprime(q)) continue;
        long long L, M; if (!rep(q, &L, &M)) { fprintf(stderr, "rep fails %llu\n", q); return 1; }
        u64 Lm = (u64)(((L % (long long)q) + (long long)q) % (long long)q);
        u64 s3 = (q - mulmod(Lm, powmod(mulmod(3, (u64)M, q), q - 2, q), q)) % q;
        u64 w = mulmod((s3 + q - 1) % q, powmod(2, q - 2, q), q), w2 = mulmod(w, w, q);
        long long m = M; int nw = 0;
        if (q % 9 == 1) { u64 z = powmod((u64)M, (q - 1) / 9, q); int r = z == 1 ? 0 : z == w ? 1 : z == w2 ? 2 : -9;
            long long mm = M; for (long long l = 2; l * l <= mm; l++) if (mm % l == 0) { nw++; while (mm % l == 0) mm /= l; } if (mm > 1) nw++;
            byw[nw][r]++; byM27[M % 27][r]++; bysmall[M < 200][r]++; }
        for (long long l = 2; l * l <= m || m > 1; l++) {
            if (l * l > m) l = m;
            if (m % l) continue;
            while (m % l == 0) m /= l;
            cube_checks++; if (powmod((u64)l, (q - 1) / 3, q) != 1) cube_fail++;
            if (q % 9 == 1) {
                u64 z = powmod((u64)l, (q - 1) / 9, q);
                int r = z == 1 ? 0 : z == w ? 1 : z == w2 ? 2 : -9;
                if (r < 0) { fprintf(stderr, "not mu3 %llu %lld\n", q, l); return 2; }
                if (l == 3) tab3[(M / 3) % 3][((L % 27) + 27) % 27][r]++;
                else tab[l % 9][r]++;
            }
        }
    }
    printf("# primes q = 1 mod 3 below %llu: prime factors l of M that are NOT cubes mod q: %lld of %lld\n", hi, cube_fail, cube_checks);
    printf("# q = 1 mod 9: r_l = log(l^{(q-1)/9}) by l mod 9 (l != 3): counts of r_l = 0,1,2\n");
    for (int a = 1; a < 9; a++) if (a % 3) printf("l = %d mod 9: %lld %lld %lld\n", a, tab[a][0], tab[a][1], tab[a][2]);
    printf("# r(q) = log(M^{(q-1)/9}) by omega(M) (number of distinct prime factors):\n");
    for (int k = 0; k < 12; k++) { long long t = byw[k][0] + byw[k][1] + byw[k][2]; if (t) printf("omega=%d: n=%lld P(r=0)=%.4f  P(r=1)=%.4f P(r=2)=%.4f\n", k, t, (double)byw[k][0] / t, (double)byw[k][1] / t, (double)byw[k][2] / t); }
    printf("# r(q) by M mod 27:\n");
    for (int k = 0; k < 27; k++) { long long t = byM27[k][0] + byM27[k][1] + byM27[k][2]; if (t) printf("M=%2d: n=%lld P(r=0)=%.4f\n", k, t, (double)byM27[k][0] / t); }
    for (int k = 0; k < 2; k++) { long long t = bysmall[k][0] + bysmall[k][1] + bysmall[k][2]; printf("M %s 200: n=%lld P(r=0)=%.4f\n", k ? "<" : ">=", t, (double)bysmall[k][0] / t); }
    printf("# l = 3 (3 | M): by (M/3 mod 3, L mod 27): counts of r_3 = 0,1,2\n");
    for (int u = 0; u < 3; u++) for (int v = 0; v < 27; v++) {
        long long s = tab3[u][v][0] + tab3[u][v][1] + tab3[u][v][2];
        if (s) printf("M/3=%d L=%2d: %lld %lld %lld\n", u, v, tab3[u][v][0], tab3[u][v][1], tab3[u][v][2]); }
    return 0;
}
