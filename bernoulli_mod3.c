/* Exact check of the Mordell-type congruence for level-0 primes q = (27 s^2 + 1)/4:
 *
 *     chi(m!)  =  the cube root of unity congruent to  -chi(3) * B_{1, chibar psi}   (mod 3),
 *
 * where m = (q-1)/3, chi is a cubic character mod q, psi = (./3), and
 * B_{1,phi} = (1/f) sum_{a=1}^{f} phi(a) a with f = 3q. Equivalently ((q-1)/3)! = 1 iff
 * B_{1,chi psi} = -chi(3) (mod 3).
 *
 * Arithmetic is exact in Z[w] (w^2 = -1 - w): the sum S = sum phi(a) a = X + Y w is accumulated
 * in 128-bit integers, divisibility by 3q is checked, and B = S/(3q) is reduced mod 3.
 * Also checked: chibar(m!) = chibar(3) B_{2,chi} (mod 3), B_{2,chi} = (1/q) sum_{a<q} chi(a) a^2, which follows from
 * B_{1,chi psi} = -B_{2,chi} (mod 3) (Kummer congruence for the 3-adic L-function of chi; psi is the Teichmuller
 * character at 3). So the condition is on L(-1,chi) = -B_{2,chi}/2 of the real cubic field of conductor q.
 * Also checked, for every prime q = 1 mod 3 below the bound (not only level 0), the elementary
 * congruence  T = sum_{0<a<q/3} chi(a)  =  (q+2)/3 - chibar(m!)  (mod 3).
 *
 * Usage: ./bernoulli_mod3 QMAX ALLMAX   (the check for all primes runs up to ALLMAX)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

typedef __int128 i128;
static int is_prime(uint64_t n) { if (n < 2) return 0; for (uint64_t d = 2; d * d <= n; d++) if (n % d == 0) return 0; return 1; }
static uint64_t pw(uint64_t b, uint64_t e, uint64_t m) { uint64_t r = 1; b %= m; while (e) { if (e & 1) r = r * b % m; b = b * b % m; e >>= 1; } return r; }
static uint64_t primroot(uint64_t p) {
    uint64_t f[64]; int nf = 0; uint64_t n = p - 1;
    for (uint64_t d = 2; d * d <= n; d++) if (n % d == 0) { f[nf++] = d; while (n % d == 0) n /= d; }
    if (n > 1) f[nf++] = n;
    for (uint64_t g = 2;; g++) { int ok = 1; for (int i = 0; i < nf; i++) if (pw(g, (p - 1) / f[i], p) == 1) { ok = 0; break; } if (ok) return g; }
}
/* element x + y w of Z[w] reduced mod 3: pair (x mod 3, y mod 3) */
static int m3(i128 v) { int r = (int)(v % 3); return r < 0 ? r + 3 : r; }
/* w^j as (x,y): w^0=(1,0), w^1=(0,1), w^2=(-1,-1) */
static const int WX[3] = {1, 0, -1}, WY[3] = {0, 1, -1};

int main(int argc, char **argv) {
    uint64_t QMAX = argc > 1 ? strtoull(argv[1], 0, 10) : 3000000;
    uint64_t ALLMAX = argc > 2 ? strtoull(argv[2], 0, 10) : 100000;
    long lvl0 = 0, lvl0_ok = 0, lvl0_ok2 = 0, all = 0, all_ok = 0, cr = 0;
    for (uint64_t q = 7; q <= QMAX; q += 6) {
        uint64_t t0 = 4 * q - 1, r0 = 0, level0 = 0;
        if (t0 % 27 == 0) { uint64_t u = t0 / 27; while ((r0 + 1) * (r0 + 1) <= u) r0++; level0 = (r0 * r0 == u); }
        if (!level0 && q > ALLMAX) continue;
        if (!is_prime(q)) continue;
        uint64_t g = primroot(q), m = (q - 1) / 3;
        unsigned char *ind = malloc(q);
        uint64_t x = 1;
        for (uint64_t k = 0; k < q - 1; k++) { ind[x] = k % 3; x = x * g % q; }
        /* chi(g) = w; chi(a) = w^{ind(a)} */
        uint64_t f = 1; for (uint64_t a = 2; a <= m; a++) f = f * a % q;
        int k = ind[f];                         /* chi(m!) = w^k */
        /* elementary congruence for all q = 1 mod 3: T = (q+2)/3 - chibar(m!) mod 3 */
        long N[3] = {0, 0, 0};
        for (uint64_t a = 1; a <= m; a++) N[ind[a]]++;
        int Tx = m3(N[0] - N[2]), Ty = m3(N[1] - N[2]);
        int c = (int)(((q + 2) / 3) % 3), kb = (3 - k) % 3;
        int Ex = m3(c - WX[kb]), Ey = m3(-WY[kb]);
        all++; if (Tx == Ex && Ty == Ey) all_ok++;
        /* level 0 only: exact Bernoulli number */
        uint64_t t = 4 * q - 1;
        if (t % 27 == 0) {
            uint64_t s2 = t / 27, s = 0; while ((s + 1) * (s + 1) <= s2) s++;
            if (s * s == s2) {
                lvl0++;
                /* phi = chibar * psi: phi(a) = w^{-ind(a mod q)} * psi(a) for gcd(a,3q)=1 */
                i128 X = 0, Y = 0;
                for (uint64_t a = 1; a < 3 * q; a++) {
                    if (a % 3 == 0 || a % q == 0) continue;
                    int ps = (a % 3 == 1) ? 1 : -1;
                    int j = (3 - ind[a % q]) % 3;
                    X += (i128)ps * WX[j] * (i128)a; Y += (i128)ps * WY[j] * (i128)a;
                }
                i128 F = 3 * (i128)q;
                if (X % F != 0 || Y % F != 0) { printf("q=%llu: B not integral\n", (unsigned long long)q); }
                i128 bx = X / F, by = Y / F;      /* B_{1, chibar psi} = bx + by w */
                /* -chi(3) * B: chi(3) = w^{ind(3)} */
                int j3 = ind[3 % q];
                /* multiply (bx + by w) by w^{j3}, then negate */
                i128 rx = bx, ry = by;
                for (int r = 0; r < j3; r++) { i128 nx = -ry, ny = rx - ry; rx = nx; ry = ny; } /* (x+yw)w = -y + (x-y)w */
                int Rx = m3(-rx), Ry = m3(-ry);
                int match = (Rx == m3(WX[k]) && Ry == m3(WY[k]));
                /* B_{2,chi} = (1/q) sum_{a<q} chi(a) a^2; check chibar(m!) = chibar(3) B_{2,chi} mod 3,
                   i.e. B_{2,chi} = chi(3) chibar(m!) mod 3 (Kummer congruence B_{1,chi psi} = -B_{2,chi} mod 3) */
                i128 X2 = 0, Y2 = 0;
                for (uint64_t a = 1; a < q; a++) { int j = ind[a]; X2 += (i128)WX[j] * (i128)a * a; Y2 += (i128)WY[j] * (i128)a * a; }
                /* B_{2,chi} is 3-integral; since q = 1 mod 3, B_{2,chi} = S2/q = S2 (mod 3). (For q = 7, S2 is not
                   divisible by 7, so B_{2,chi} has denominator 7, which is harmless 3-adically.) */
                i128 cx = (X2 % (i128)q == 0) ? X2 / (i128)q : X2, cy = (Y2 % (i128)q == 0) ? Y2 / (i128)q : Y2;
                if (X2 % (i128)q != 0 || Y2 % (i128)q != 0) printf("    (q=%llu: B_{2,chi} = S2/q with S2 not divisible by q; reduced 3-adically)\n", (unsigned long long)q);
                int e2 = (j3 + (3 - k)) % 3;        /* chi(3) chibar(m!) = w^{j3 - k} */
                int match2 = (m3(cx) == m3(WX[e2]) && m3(cy) == m3(WY[e2]));
                if (match2) lvl0_ok2++;
                if (match) lvl0_ok++;
                if (k == 0) cr++;
                printf("s=%llu q=%llu k=%d B_{1,chibar psi}=%lld+%lldw  -chi(3)B mod 3=(%d,%d)  %s\n",
                       (unsigned long long)s, (unsigned long long)q, k, (long long)bx, (long long)by, Rx, Ry, match ? "ok" : "FAIL");
                printf("    B_{2,chi}=%lld+%lldw  %s\n", (long long)cx, (long long)cy, match2 ? "ok" : "FAIL");
            }
        }
        free(ind);
    }
    printf("# level-0 primes: %ld, B_1 congruence holds for %ld, B_2 congruence holds for %ld; m! = 1 for %ld\n", lvl0, lvl0_ok, lvl0_ok2, cr);
    printf("# all primes q = 1 mod 3 up to %llu (and level-0 primes above): %ld, elementary congruence holds for %ld\n", (unsigned long long)ALLMAX, all, all_ok);
    return 0;
}
