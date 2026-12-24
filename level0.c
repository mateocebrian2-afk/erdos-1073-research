/* level0.c -- the cube class of m! = ((q-1)/3)! on level-0 primes
 * q = (27 s^2 + 1)/4 (s odd), with L = 1, M = s, pi = (1 + 3 s sqrt(-3))/2.
 * c = log chi(m!) as in cuberoot.c (chi(x) = x^{(q-1)/3} mod pi).  Here m!^3 = 1
 * and m = 2 (mod 3), so chi(m!) = m!^m = m!^{-1}; c = 0 iff m! = 1.
 * Also records whether p = (9 s^2 + 1)/2 is prime (membership in the
 * doubly forced family W x T of JACOBI_FAMILY.md).
 * Usage: ./level0 SLO SHI    (odd s with SLO <= s < SHI; q < 2^32)
 * Output: s q c pprime
 */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1; a %= m; while (e) { if (e & 1) r = r * a % m; a = a * a % m; e >>= 1; } return r; }
static int isprime(u64 n) { if (n < 2) return 0; for (u64 p = 2; p < 40; p++) { if (n % p == 0) return n == p; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    u64 B[] = {2, 3, 5, 7, 11, 13, 17}; for (int i = 0; i < 7; i++) { u64 x = powmod(B[i], d, n); if (x == 1 || x == n - 1) continue;
        int ok = 0; for (int r = 1; r < s; r++) { x = x * x % n; if (x == n - 1) { ok = 1; break; } } if (!ok) return 0; } return 1; }
int main(int argc, char **argv) {
    u64 slo = strtoull(argv[1], 0, 10), shi = strtoull(argv[2], 0, 10);
    for (u64 s = slo | 1; s < shi; s += 2) {
        u64 q = (27 * s * s + 1) / 4;
        if (q >= 4294967296ULL) break;
        if (!isprime(q)) continue;
        u64 m = (q - 1) / 3, f = 1;
        for (u64 a = 2; a <= m; a++) f = f * a % q;
        if (f * f % q * f % q != 1) { fprintf(stderr, "m!^3 != 1 at q=%llu\n", q); return 1; }
        /* sqrt(-3) = -1/(3s) mod pi, omega = (-1 + sqrt(-3))/2 */
        u64 s3 = (q - powmod(3 * s % q, q - 2, q)) % q;
        u64 w = (s3 + q - 1) % q * powmod(2, q - 2, q) % q;
        int k = (f == 1) ? 0 : (f == w) ? 1 : (f == w * w % q) ? 2 : -9;
        if (k < 0 || m % 3 != 2) { fprintf(stderr, "bad at %llu\n", q); return 2; }
        int c = (3 - k) % 3;
        printf("%llu %llu %d %d\n", s, q, c, isprime((9 * s * s + 1) / 2));
        fflush(stdout);
    }
    return 0;
}
