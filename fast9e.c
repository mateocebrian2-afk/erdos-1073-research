/* fast9e.c (extends fast9.c: perfect-cube check, tables by cube-free part of M, by size of M, by arg pi) -- the case q = 1 (mod 9) without factorials.
 *
 * By Theorem A (CUBE_ROOT.md), for primes q = 1 (mod 9), 4q = L^2 + 27M^2,
 * L = 1 (mod 3), M > 0, pi = (L + 3M sqrt(-3))/2:
 *     c(q) = -log_omega (L^{(q-1)/9} mod pi),
 * and L = M (sqrt(-3))^3 (mod pi) gives c(q) = log chi(3) - r(q) with
 *     r(q) = log_omega (M^{(q-1)/9} mod pi),  chi(3) = 3^{(q-1)/3} mod pi.
 * The program checks the last identity for every prime and tabulates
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
long long thin_cnt[NB], thin_bad, n9_bad, idp_bad, idm_bad, rem_cnt[NB][3], rem_ang[10][3], byangc[20][3], byMb[20][3], byang[10][3], byk[200][3], bigk[3], bykmod[2][3], cube_cnt[NB], cnt_rnc[NB][3], cnt_c[NB][3], cnt_r[NB][3], cnt_cx[NB][3][3], cnt_r2[NB][2][3], cnt_r3[NB][2][3], tot[NB];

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
        tot[bin]++; cnt_c[bin][c]++; cnt_r[bin][r]++; cnt_cx[bin][c][x3]++;
        { long long cr = llround(cbrt((double)M)); int iscube = 0; for (long long d = cr - 1; d <= cr + 1; d++) if (d > 0 && d * d * d == M) iscube = 1;
          if (iscube) { cube_cnt[bin]++; if (r != 0) { fprintf(stderr, "cube M with r != 0 at %llu\n", q); return 4; } } else cnt_rnc[bin][r]++; }
        { long long k = 1, mm = M; for (long long p = 2; p * p <= mm; p++) { int e = 0; while (mm % p == 0) { mm /= p; e++; } for (int j = 0; j < e % 3; j++) k *= p; } k *= mm;
          if (k < 200) byk[k][r]++; else { bigk[r]++; byMb[63 - __builtin_clzll((u64)M)][r]++;
            double ang = atan2(3.0 * sqrt(3.0) * (double)M, (double)L) / M_PI; int ab = (int)(ang * 10); if (ab > 9) ab = 9; byang[ab][r]++; } }
        { double ang = atan2(3.0 * sqrt(3.0) * (double)M, (double)L) / M_PI; int ab = (int)(ang * 20); if (ab > 19) ab = 19; byangc[ab][c]++; }
        { long long np = (L - 9 * M) / 2, nm = (L + 9 * M) / 2;
          if (((np % 9) + 9) % 9 != 8 || ((nm % 9) + 9) % 9 != 8) n9_bad++;
          u64 npm = (u64)(((np % (long long)q) + (long long)q) % (long long)q), nmm = (u64)(((nm % (long long)q) + (long long)q) % (long long)q);
          int lp = LOG(powmod(npm, (q - 1) / 9, q)), lm = LOG(powmod(nmm, (q - 1) / 9, q));
          long long jp = (np + 1) / 9, jm = (nm + 1) / 9;
          if (lp < 0 || ((lp - jp - r) % 3 + 3) % 3 != 0) idp_bad++;
          if (lm < 0 || ((lm + jm - r) % 3 + 3) % 3 != 0) idm_bad++;
          int thin = 0; long long vals[3] = {M, np, nm};
          for (int u = 0; u < 3; u++) { long long v = vals[u], cr = llround(cbrt((double)v)); for (long long d = cr - 1; d <= cr + 1; d++) if (d * d * d == v) thin = 1; }
          if (thin) { thin_cnt[bin]++; if (r != 0) thin_bad++; }
          else { rem_cnt[bin][r]++; double ang = atan2(3.0 * sqrt(3.0) * (double)M, (double)L) / M_PI; int ab = (int)(ang * 10); if (ab > 9) ab = 9; rem_ang[ab][r]++; } }
        cnt_r2[bin][M % 2 == 0][r]++; cnt_r3[bin][M % 3 == 0][r]++;
    }
    printf("# r by cube-free kernel k of M (k < 200 listed when n >= 2000):\n");
    for (int k = 1; k < 200; k++) { long long t = byk[k][0] + byk[k][1] + byk[k][2]; if (t >= 2000) printf("k=%3d n=%8lld P(r=0)=%.4f P(r=1)=%.4f P(r=2)=%.4f\n", k, t, (double)byk[k][0]/t, (double)byk[k][1]/t, (double)byk[k][2]/t); }
    { long long t = bigk[0] + bigk[1] + bigk[2]; printf("k>=200 n=%lld P(r=0)=%.4f P(r=1)=%.4f P(r=2)=%.4f\n", t, (double)bigk[0]/t, (double)bigk[1]/t, (double)bigk[2]/t); }
    printf("# kernel >= 200: P(r=0) by M in [2^j, 2^(j+1)):\n");
    for (int j = 0; j < 20; j++) { long long t = byMb[j][0] + byMb[j][1] + byMb[j][2]; if (t) printf("j=%2d n=%8lld P(r=0)=%.4f  excess*M=%.3f\n", j, t, (double)byMb[j][0]/t, ((double)byMb[j][0]/t - 1.0/3) * (1 << j) * 1.5); }
    printf("# kernel >= 200: P(r=0) by arg(pi)/pi in tenths (0 = pi near positive real axis):\n");
    for (int j = 0; j < 10; j++) { long long t = byang[j][0] + byang[j][1] + byang[j][2]; if (t) printf("arg in [%.1f,%.1f) n=%8lld P(r=0)=%.4f P(r=1)=%.4f P(r=2)=%.4f\n", j/10.0, (j+1)/10.0, t, (double)byang[j][0]/t, (double)byang[j][1]/t, (double)byang[j][2]/t); }
    printf("# n_pm = (L -/+ 9M)/2: violations of n_pm = -1 (mod 9): %lld; of r = log chi9(n+) - (n+ +1)/9: %lld; of r = log chi9(n-) + (n- +1)/9: %lld\n", n9_bad, idp_bad, idm_bad);
    printf("# thin sets (M, n+ or n- a perfect cube): primes with r != 0: %lld\n", thin_bad);
    printf("# k  n  #thin  P(r=0) outside the thin sets\n");
    for (int k = 0; k < NB; k++) if (tot[k]) { long long t = rem_cnt[k][0] + rem_cnt[k][1] + rem_cnt[k][2]; printf("%2d %9lld %7lld  %.4f\n", k, tot[k], thin_cnt[k], t ? (double)rem_cnt[k][0] / t : 0); }
    { long long a = 0, b = 0, th = 0; for (int k = 0; k < NB; k++) { a += rem_cnt[k][0]; b += rem_cnt[k][0] + rem_cnt[k][1] + rem_cnt[k][2]; th += thin_cnt[k]; } printf("# total thin: %lld; outside thin sets: n=%lld P(r=0)=%.5f (SE %.5f)\n", th, b, (double)a / b, sqrt(1.0/3*2.0/3/b)); }
    printf("# outside the thin sets: P(r=0) by arg(pi)/pi in tenths:\n");
    for (int j = 0; j < 10; j++) { long long t = rem_ang[j][0] + rem_ang[j][1] + rem_ang[j][2]; if (t) printf("arg in [%.1f,%.1f) n=%8lld P(r=0)=%.4f\n", j/10.0, (j+1)/10.0, t, (double)rem_ang[j][0]/t); }
    printf("# all primes: P(c=0) and P(r=0) by arg(pi)/pi in twentieths:\n");
    for (int j = 0; j < 20; j++) { long long t = byangc[j][0] + byangc[j][1] + byangc[j][2]; if (t) printf("arg in [%.2f,%.2f) n=%8lld P(c=0)=%.4f P(c=1)=%.4f P(c=2)=%.4f\n", j/20.0, (j+1)/20.0, t, (double)byangc[j][0]/t, (double)byangc[j][1]/t, (double)byangc[j][2]/t); }
    printf("# q = 1 mod 9 primes below %llu, by dyadic range [2^k, 2^(k+1))\n", hi);
    printf("# k  n  P(c=0)  P(r=0)=P(c=2M)  P(M cube)  1/3+(2/3)P(M cube)  P(r=0|M not a cube)\n");
    for (int k = 0; k < NB; k++) if (tot[k]) {
        double n = tot[k];
        long long od = cnt_r2[k][0][0] + cnt_r2[k][0][1] + cnt_r2[k][0][2], ev = cnt_r2[k][1][0] + cnt_r2[k][1][1] + cnt_r2[k][1][2];
        long long n3 = cnt_r3[k][0][0] + cnt_r3[k][0][1] + cnt_r3[k][0][2], y3 = cnt_r3[k][1][0] + cnt_r3[k][1][1] + cnt_r3[k][1][2];
        long long nc = cnt_rnc[k][0] + cnt_rnc[k][1] + cnt_rnc[k][2];
        printf("%2d %9lld  %.4f  %.4f   %.5f  %.4f   %.4f\n", k, tot[k], cnt_c[k][0] / n, cnt_r[k][0] / n, cube_cnt[k] / n, 1.0/3 + 2.0/3 * cube_cnt[k] / n, nc ? (double)cnt_rnc[k][0] / nc : 0);
    }
    return 0;
}
