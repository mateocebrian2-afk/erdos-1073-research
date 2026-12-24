/* cuberoot.c -- the cube class of m! = ((q-1)/3)! modulo primes q = 1 (mod 3).
 *
 * Usage: ./cuberoot LO HI   (primes q with LO <= q < HI)
 * Output, one line per prime q >= 7, q = 1 (mod 3):
 *     q L M c t
 * where 4q = L^2 + 27 M^2, L = 1 (mod 3), M > 0 (this fixes the prime
 * pi = (L + 3M sqrt(-3))/2 above q), c in {0,1,2} is defined by
 *     (m!)^{(q-1)/3} = omega^c  (mod pi),   omega = (-1 + sqrt(-3))/2,
 * so c = 0 exactly when m! is a cubic residue mod q, and
 *     t = -1 if q != 1 (mod 9), otherwise t in {0,1,2} with
 *     L^{(q-1)/9} = omega^t (mod pi).
 * The program aborts if (m!)^3 * L != 1 (mod q) (Jacobi's congruence), if
 * chi(3) != omega^{2M} (Lemma 2 of CUBE_ROOT.md), or, for q = 1 (mod 9), if
 * c + t != 0 (mod 3) or c != 2M - log chi_9(M) (mod 3) (Theorem A), all
 * checked against m! computed directly.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>

typedef unsigned long long u64;
static u64 mulmod(u64 a, u64 b, u64 m) { return (a * b) % m; } /* m < 2^32 */
static u64 powmod(u64 a, u64 e, u64 m) {
    u64 r = 1 % m; a %= m;
    while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; }
    return r;
}
static u64 inv(u64 a, u64 m) { return powmod(a, m - 2, m); }

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: %s LO HI\n", argv[0]); return 1; }
    u64 lo = strtoull(argv[1], 0, 10), hi = strtoull(argv[2], 0, 10);
    char *comp = calloc(hi + 1, 1);
    for (u64 i = 2; i * i <= hi; i++) if (!comp[i]) for (u64 j = i * i; j <= hi; j += i) comp[j] = 1;
    for (u64 q = (lo < 7 ? 7 : lo); q < hi; q++) {
        if (comp[q] || q % 3 != 1) continue;
        /* 4q = L^2 + 27 M^2 */
        long long L = 0, M = 0;
        for (long long mm = 1; 27 * mm * mm < 4 * (long long)q; mm++) {
            long long r = 4 * (long long)q - 27 * mm * mm;
            long long s = (long long)llround(sqrt((double)r));
            while (s * s > r) s--;
            while ((s + 1) * (s + 1) <= r) s++;
            if (s * s == r) { M = mm; L = (s % 3 == 1) ? s : -s; break; }
        }
        if (M == 0) { fprintf(stderr, "no rep for %llu\n", q); return 2; }
        u64 m = (q - 1) / 3, f = 1;
        for (u64 a = 2; a <= m; a++) f = mulmod(f, a, q);
        u64 Lm = (u64)(((L % (long long)q) + (long long)q) % (long long)q);
        if (mulmod(mulmod(mulmod(f, f, q), f, q), Lm, q) != 1) { fprintf(stderr, "Jacobi fails at %llu\n", q); return 3; }
        /* sqrt(-3) = -L/(3M) mod pi, omega = (-1 + sqrt(-3))/2 */
        u64 s3 = (q - mulmod(Lm, inv(mulmod(3, (u64)M, q), q), q)) % q;
        u64 w = mulmod((s3 + q - 1) % q, inv(2, q), q);
        if ((mulmod(w, w, q) + w + 1) % q != 0) { fprintf(stderr, "omega fails at %llu\n", q); return 4; }
        u64 w2 = mulmod(w, w, q);
        u64 z = powmod(f, m, q);
        int c = (z == 1) ? 0 : (z == w) ? 1 : (z == w2) ? 2 : -9;
        if (c < 0) { fprintf(stderr, "not a cube root of unity at %llu\n", q); return 5; }
        u64 z3 = powmod(3, m, q);
        int x3 = (z3 == 1) ? 0 : (z3 == w) ? 1 : (z3 == w2) ? 2 : -9;
        if (x3 != (int)((2 * M) % 3)) { fprintf(stderr, "Lemma 2 fails at %llu\n", q); return 7; }
        int t = -1;
        if (q % 9 == 1) {
            u64 zr = powmod((u64)M, (q - 1) / 9, q);
            int r = (zr == 1) ? 0 : (zr == w) ? 1 : (zr == w2) ? 2 : -9;
            if (r < 0 || ((c - 2 * M + r) % 3 + 3) % 3 != 0) { fprintf(stderr, "M-form of Theorem A fails at %llu\n", q); return 8; }
            u64 y = powmod(Lm, (q - 1) / 9, q);
            t = (y == 1) ? 0 : (y == w) ? 1 : (y == w2) ? 2 : -9;
            if (t < 0 || (c + t) % 3 != 0) { fprintf(stderr, "Theorem A fails at %llu\n", q); return 6; }
        }
        printf("%llu %lld %lld %d %d\n", q, L, M, c, t);
    }
    return 0;
}
