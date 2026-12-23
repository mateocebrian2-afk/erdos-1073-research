/* Is the cube root chi(((q-1)/3)!) tied to the argument of the cubic Gauss sum?
 *
 * For level-0 primes q = (27 s^2 + 1)/4 (s odd), fix the cubic character chi
 * by the normalization J(chi,chi) = (1+3s)/2 + 3s*w (w = e^{2 pi i/3}, s > 0).
 * Compute
 *   k = exponent of chi(m!), m = (q-1)/3        (m! = 1 iff k = 0)
 *   e = exponent of eps = G(chi) / (sqrt(q) exp(i Arg(J)/3)),  G(chi) = sum chi(a) e(a/q)
 * and print the joint distribution of (e, k).
 *
 * Usage: ./gauss_cube QMAX [QMIN]
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <stdint.h>

static int is_prime(uint64_t n) {
    if (n < 2) return 0;
    for (uint64_t d = 2; d * d <= n; d++) if (n % d == 0) return 0;
    return 1;
}
static uint64_t pw(uint64_t b, uint64_t e, uint64_t m) {
    uint64_t r = 1; b %= m;
    while (e) { if (e & 1) r = r * b % m; b = b * b % m; e >>= 1; }
    return r;
}
static uint64_t primroot(uint64_t p) {
    uint64_t f[64]; int nf = 0; uint64_t n = p - 1;
    for (uint64_t d = 2; d * d <= n; d++) if (n % d == 0) { f[nf++] = d; while (n % d == 0) n /= d; }
    if (n > 1) f[nf++] = n;
    for (uint64_t g = 2;; g++) {
        int ok = 1;
        for (int i = 0; i < nf; i++) if (pw(g, (p - 1) / f[i], p) == 1) { ok = 0; break; }
        if (ok) return g;
    }
}

int main(int argc, char **argv) {
    uint64_t QMAX = argc > 1 ? strtoull(argv[1], 0, 10) : 3000000;
    uint64_t QMIN = argc > 2 ? strtoull(argv[2], 0, 10) : 0;
    const long double PI = 3.141592653589793238462643383279502884L;
    long double complex w = cexpl(2 * PI * I / 3);
    int joint[3][3] = {{0}};
    int count = 0, bad = 0;
    printf("# s q k e   (k: chi(m!) = w^k;  e: G/(sqrt q * exp(i Arg J/3)) = w^e)\n");
    for (uint64_t s = 1;; s += 2) {
        uint64_t q = (27 * s * s + 1) / 4;
        if (q > QMAX) break;
        if (q < QMIN || !is_prime(q)) continue;
        uint64_t g = primroot(q), m = (q - 1) / 3;
        unsigned char *ind = malloc(q);
        uint64_t x = 1;
        for (uint64_t k = 0; k < q - 1; k++) { ind[x] = k % 3; x = x * g % q; }
        /* sums S_j = sum_{ind(a)=j} e(a/q), by rotation with periodic reset */
        long double complex S[3] = {0, 0, 0};
        long double complex step = cexpl(2 * PI * I / q), z = 1;
        for (uint64_t a = 1; a < q; a++) {
            if ((a & 1023) == 0) z = cexpl(2 * PI * I * (long double)a / q); else z *= step;
            S[ind[a]] += z;
        }
        /* two characters: chi_t(g) = w^t, t = 1, 2. Pick the one with the normalized J. */
        int chosen = -1; long double complex Gc = 0, Jc = 0;
        for (int t = 1; t <= 2; t++) {
            long double complex G = S[0] + cpowl(w, t) * S[1] + cpowl(w, 2 * t) * S[2];
            long double complex J = G * G * G / q;          /* J = x + y w */
            long double y = cimagl(J) / cimagl(w);
            long double xr = creall(J) - y * creall(w);
            long double xi = roundl(xr), yi = roundl(y);
            if (fabsl(xr - xi) > 1e-3 || fabsl(y - yi) > 1e-3) bad++;
            if ((long long)yi == (long long)(3 * s) && (long long)xi == (long long)((1 + 3 * s) / 2)) {
                chosen = t; Gc = G; Jc = J;
            }
        }
        if (chosen < 0) { printf("# no character with the normalized J at q=%llu\n", (unsigned long long)q); bad++; free(ind); continue; }
        /* k: chi_t(m!) = w^{t * ind(m!)} */
        uint64_t f = 1;
        for (uint64_t a = 2; a <= m; a++) f = f * a % q;
        int k = (int)((chosen * ind[f]) % 3);
        long double complex eps = Gc / (sqrtl((long double)q) * cexpl(I * cargl(Jc) / 3));
        int e = -1;
        for (int j = 0; j < 3; j++) if (cabsl(eps - cpowl(w, j)) < 1e-3) e = j;
        if (e < 0) { bad++; free(ind); continue; }
        joint[e][k]++; count++;
        printf("%llu %llu %d %d\n", (unsigned long long)s, (unsigned long long)q, k, e);
        free(ind);
    }
    printf("# %d primes, %d numerical failures\n# joint counts rows e=0,1,2, columns k=0,1,2:\n", count, bad);
    for (int e = 0; e < 3; e++) printf("# e=%d: %4d %4d %4d\n", e, joint[e][0], joint[e][1], joint[e][2]);
    return 0;
}
