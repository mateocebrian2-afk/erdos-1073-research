/* fixedM_classes.c -- for fixed M, is r(q) = log chi_9(M) a function of L mod N?  Usage: ./fixedM_classes M N LMAX */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64; typedef __uint128_t u128;
static u64 mulmod(u64 a, u64 b, u64 m) { return (u64)((u128)a * b % m); }
static u64 powmod(u64 a, u64 e, u64 m) { u64 r = 1; a %= m; while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; } return r; }
static int isprime(u64 n) { if (n < 2) return 0; for (u64 p = 2; p < 40; p++) { if (n % p == 0) return n == p; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    u64 B[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37}; for (int i = 0; i < 12; i++) { u64 x = powmod(B[i], d, n); if (x == 1 || x == n - 1) continue;
        int ok = 0; for (int r = 1; r < s; r++) { x = mulmod(x, x, n); if (x == n - 1) { ok = 1; break; } } if (!ok) return 0; } return 1; }
/* For fixed M and modulus N: is r a function of L mod N?  Counts classes with >= 5 primes and how many are non-constant. */
static long long cnt[200000][3];
int main(int argc, char **argv) {
    long long M = atoll(argv[1]), N = atoll(argv[2]), LMAX = atoll(argv[3]);
    for (long long L = -LMAX; L < LMAX; L++) {
        if (((L % 3) + 3) % 3 != 1) continue;
        u64 Q = (u64)(L * L) + 27ULL * M * M; if (Q % 4) continue; u64 q = Q / 4;
        if (q % 9 != 1 || !isprime(q)) continue;
        u64 Lm = (u64)(((L % (long long)q) + (long long)q) % (long long)q);
        u64 s3 = (q - mulmod(Lm, powmod(mulmod(3, (u64)M, q), q - 2, q), q)) % q;
        u64 w = mulmod((s3 + q - 1) % q, powmod(2, q - 2, q), q), w2 = mulmod(w, w, q);
        u64 z = powmod((u64)M, (q - 1) / 9, q); int r = z == 1 ? 0 : z == w ? 1 : z == w2 ? 2 : -9;
        cnt[((L % N) + N) % N][r]++;
    }
    long long big = 0, mixed = 0;
    for (long long k = 0; k < N; k++) { long long s = cnt[k][0] + cnt[k][1] + cnt[k][2]; if (s >= 5) { big++; if ((cnt[k][0] > 0) + (cnt[k][1] > 0) + (cnt[k][2] > 0) > 1) mixed++; } }
    printf("M=%lld N=%lld LMAX=%lld: classes with >=5 primes: %lld, non-constant: %lld\n", M, N, LMAX, big, mixed);
    return 0;
}
