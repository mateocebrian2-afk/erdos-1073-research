/* fixedM.c -- r(q) = log_omega(M^{(q-1)/9} mod pi) along the families
 * q = (L^2 + 27 M^2)/4 with M fixed, L = 1 (mod 3), |L| < LMAX,
 * q prime, q = 1 (mod 9).  pi = (L + 3M sqrt(-3))/2.
 * Prints, for each M in [1, MMAX], the counts of r = 0, 1, 2 in two halves
 * of the L-range (to see whether a bias decays).
 * Usage: ./fixedM MMAX LMAX
 */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64; typedef __uint128_t u128;
static u64 mulmod(u64 a, u64 b, u64 m) { return (u64)((u128)a * b % m); }
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1; a %= m; while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; } return r; }
static int isprime(u64 n) { if (n < 2) return 0; for (u64 p = 2; p < 40; p++) { if (n % p == 0) return n == p; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    u64 B[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37}; for (int i = 0; i < 12; i++) { u64 x = powmod(B[i], d, n); if (x == 1 || x == n - 1) continue;
        int ok = 0; for (int r = 1; r < s; r++) { x = mulmod(x, x, n); if (x == n - 1) { ok = 1; break; } } if (!ok) return 0; } return 1; }
int main(int argc, char **argv) {
    long long MMAX = atoll(argv[1]), LMAX = atoll(argv[2]);
    printf("# M  n1 r0 r1 r2 (|L| < LMAX/2) | n2 r0 r1 r2 (LMAX/2 <= |L| < LMAX)   LMAX=%lld\n", LMAX);
    for (long long M = 1; M <= MMAX; M++) {
        long long c[2][3] = {{0}};
        for (long long L = -LMAX; L < LMAX; L++) {
            if (((L % 3) + 3) % 3 != 1) continue;
            u64 N = (u64)(L * L) + 27ULL * M * M;
            if (N % 4) continue;
            u64 q = N / 4;
            if (q % 9 != 1 || !isprime(q)) continue;
            u64 Lm = (u64)(((L % (long long)q) + (long long)q) % (long long)q);
            u64 s3 = (q - mulmod(Lm, powmod(mulmod(3, (u64)M, q), q - 2, q), q)) % q;
            u64 w = mulmod((s3 + q - 1) % q, powmod(2, q - 2, q), q), w2 = mulmod(w, w, q);
            u64 z = powmod((u64)M, (q - 1) / 9, q);
            int r = z == 1 ? 0 : z == w ? 1 : z == w2 ? 2 : -9;
            if (r < 0) { fprintf(stderr, "not mu3 at q=%llu\n", q); return 1; }
            c[(L < 0 ? -L : L) >= LMAX / 2][r]++;
        }
        printf("%3lld  %7lld %6lld %6lld %6lld | %7lld %6lld %6lld %6lld\n", M, c[0][0] + c[0][1] + c[0][2], c[0][0], c[0][1], c[0][2],
               c[1][0] + c[1][1] + c[1][2], c[1][0], c[1][1], c[1][2]);
        fflush(stdout);
    }
    return 0;
}
