/* level0_fast.c -- the cube class of ((q-1)/3)! for level-0 primes q = (27 s^2 + 1)/4
 * in time ~ sqrt(q), via LEVEL0_UNITS.md (Theorem 1, Theorem 4) and the class number formula.
 *
 * For a level-0 prime q, with chi the cubic character mod q attached to the primary prime
 * pi = (1+3s)/2 + 3s*omega (chi(n) = omega^i iff n^m = nu^i mod q, nu = image of omega mod pi,
 * so that J(chi,chi) = pi and G(chi)^3 = q*pi):
 *   1. eps = G(chi)/sqrt(q) from the theta relation  theta(chi,1) = eps * theta(conj chi, 1),
 *      theta(chi,x) = 2 sum_{n>=1} chi(n) exp(-pi n^2 x / q);  only needed to +-60 degrees;
 *      G is then the cube root of q*pi closest to sqrt(q)*eps (exact to double precision).
 *   2. periods eta_i = (-1 + 2 Re(omega^-i G))/3, aligned with the cosets C_i = chi^{-1}(omega^i).
 *   3. L(1,chi) by the theta-function approximate functional equation (chi even):
 *         L(1,chi) = sum chi(n) erfc(n sqrt(pi/q))/n + (eps/sqrt q) sum conj(chi(n)) E1(pi n^2/q).
 *   4. S = sum_a conj(chi(a)) log|1-zeta^a| = -q L(1,chi)/G(chi);
 *      log theta_i = (log q + 2 Re(omega^i S))/3,   theta_i = prod_{a in C_i} (1 - zeta^a).
 *   5. u = theta_0/(1+3 eta_0) = +- w0^a w1^b with w0 = varpi_1/varpi_0, w1 = varpi_2/varpi_1,
 *      varpi_i = 1 + 3 eta_i  (solve in the log embedding; a, b should be integers);
 *      c(q) = 0  (i.e. ((q-1)/3)! = 1 mod q)  iff  a + b = 0 mod 3   (Theorem 4).
 *   Also prints N(gamma') = N(gamma_2)/4, gamma_2 = (1-a-b) + (a-2b) omega, which is h_q / k.
 *
 * Usage: level0_fast S1 S2 [check|pairs]   -- odd s in [S1, S2] with q prime ("pairs": and p prime);
 *        with "check", also computes ((q-1)/3)! mod q directly (O(q)) and compares.
 * Output per prime: s q c pflag a b resid Ngamma' periodcheck |theta|/q^(1/4) thetas_agree [direct]
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <complex.h>

typedef unsigned __int128 u128;
typedef uint64_t u64;

static u64 mulmod(u64 a, u64 b, u64 m) { return (u64)((u128)a * b % m); }
static u64 powmod(u64 a, u64 e, u64 m) {
    u64 r = 1 % m; a %= m;
    while (e) { if (e & 1) r = mulmod(r, a, m); a = mulmod(a, a, m); e >>= 1; }
    return r;
}
static int is_prime(u64 n) {
    if (n < 2) return 0;
    static const u64 sp[] = {2,3,5,7,11,13,17,19,23,29,31,37};
    for (int i = 0; i < 12; i++) { if (n % sp[i] == 0) return n == sp[i]; }
    u64 d = n - 1; int r = 0;
    while (!(d & 1)) { d >>= 1; r++; }
    for (int i = 0; i < 12; i++) {
        u64 x = powmod(sp[i], d, n);
        if (x == 1 || x == n - 1) continue;
        int ok = 0;
        for (int j = 1; j < r; j++) { x = mulmod(x, x, n); if (x == n - 1) { ok = 1; break; } }
        if (!ok) return 0;
    }
    return 1;
}
static u64 invmod(u64 a, u64 m) { return powmod(a, m - 2, m); }

/* E1(x) for x > 0 */
static double E1(double x) {
    if (x <= 1.0) {
        const double g = 0.57721566490153286061;
        double s = 0, t = 1;
        for (int k = 1; k < 60; k++) {
            t *= -x / k;
            double term = -t / k;
            s += term;
            if (fabs(term) < 1e-18 * fabs(s) + 1e-300) break;
        }
        return -g - log(x) + s;
    }
    /* continued fraction (modified Lentz), Numerical Recipes style */
    double b = x + 1.0, c = 1.0 / 1e-300, d = 1.0 / b, h = d;
    for (int i = 1; i < 200; i++) {
        double an = -(double)i * i;
        b += 2.0;
        d = 1.0 / (an * d + b);
        c = b + an / c;
        double del = c * d;
        h *= del;
        if (fabs(del - 1.0) < 1e-16) break;
    }
    return h * exp(-x);
}

static int *spf = NULL; static int spf_n = 0;
static void build_spf(int n) {
    spf = calloc(n + 1, sizeof(int)); spf_n = n;
    for (int i = 2; i <= n; i++) if (!spf[i]) for (long j = i; j <= n; j += i) if (!spf[j]) spf[j] = i;
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: %s S1 S2 [check]\n", argv[0]); return 1; }
    u64 S1 = strtoull(argv[1], 0, 10), S2 = strtoull(argv[2], 0, 10);
    int check = (argc > 3 && !strcmp(argv[3], "check"));
    int pairs_only = (argc > 3 && !strcmp(argv[3], "pairs"));   /* only s with p = (9s^2+1)/2 prime too */
    if (!(S1 & 1)) S1++;
    double qmax = (27.0 * (double)S2 * S2 + 1) / 4;
    int NMAX = (int)(sqrt(40.0 * qmax / M_PI)) + 10;
    build_spf(NMAX);
    unsigned char *e = malloc(NMAX + 1);
    const double complex w = -0.5 + 0.8660254037844386 * I;   /* omega */
    const double complex wp[3] = {1.0, -0.5 + 0.8660254037844386 * I, -0.5 - 0.8660254037844386 * I};
    for (u64 s = S1; s <= S2; s += 2) {
        u64 q = (27 * s * s + 1) / 4;
        if (!is_prime(q)) continue;
        u64 p = (9 * s * s + 1) / 2;
        int pflag = is_prime(p);
        if (pairs_only && !pflag) continue;
        u64 m = (q - 1) / 3;
        u64 A = (1 + 3 * s) / 2, B = 3 * s;            /* pi = A + B omega, primary, N(pi) = q */
        u64 nu = mulmod(q - A % q, invmod(B % q, q), q); /* omega = -A/B mod pi */
        u64 nu2 = mulmod(nu, nu, q);
        if (mulmod(nu2, nu, q) != 1 || nu == 1) { fprintf(stderr, "bad nu at s=%llu\n", (unsigned long long)s); return 2; }
        int N = (int)(sqrt(40.0 * (double)q / M_PI)) + 5;
        if (N > NMAX) N = NMAX;
        /* cubic character exponents e[n] in {0,1,2}, chi(n) = omega^e[n] */
        e[1] = 0;
        for (int n = 2; n <= N; n++) {
            if (spf[n] == n) {
                u64 t = powmod((u64)n, m, q);
                e[n] = (t == 1) ? 0 : (t == nu) ? 1 : (t == nu2) ? 2 : 255;
                if (e[n] == 255) { fprintf(stderr, "chi undefined at n=%d q=%llu\n", n, (unsigned long long)q); return 3; }
            } else {
                int r = spf[n];
                e[n] = (e[r] + e[n / r]) % 3;
            }
        }
        double dq = (double)q, sq = sqrt(dq);
        /* theta(chi,1) and the two L-sums */
        double complex th = 0, thA = 0, thB = 0, T1 = 0, T2 = 0;
        double c1 = M_PI / dq, c2 = sqrt(M_PI / dq);
        for (int n = 1; n <= N; n++) {
            double x = c1 * (double)n * n;
            double complex ch = wp[e[n]];
            double ex = exp(-x);
            th += ch * ex;
            thA += ch * exp(-0.8 * x);               /* theta(chi, 0.8)  */
            thB += ch * exp(-1.25 * x);              /* theta(chi, 1.25) */
            T1 += ch * (erfc(c2 * n) / n);
            T2 += conj(ch) * E1(x);
        }
        double complex eps = th / conj(th);          /* |eps| = 1 */
        double complex epsB = thA / (sqrt(1.25) * conj(thB));   /* theta(chi,1/x) = eps sqrt(x) theta(conj chi, x) */
        /* exact G: cube root of q*pi closest to sqrt(q)*eps */
        double complex qpi = dq * ((double)A + (double)B * w);
        double complex g0 = cpow(qpi, 1.0 / 3.0), G = g0;
        double best = 1e300;
        for (int k = 0; k < 3; k++) {
            double complex cand = g0 * wp[k];
            double d = cabs(cand - sq * eps);
            if (d < best) { best = d; G = cand; }
        }
        double complex epsG = G / sq;
        /* the second theta identity must select the same cube root */
        int agree = 1;
        { double bestB = 1e300; double complex GB = g0;
          for (int k = 0; k < 3; k++) { double complex cand = g0 * wp[k]; double d = cabs(cand - sq * epsB); if (d < bestB) { bestB = d; GB = cand; } }
          if (cabs(GB - G) > 1e-6 * cabs(G)) agree = 0; }
        double eta[3], vp[3], lvp[3], lth[3];
        for (int i = 0; i < 3; i++) {
            eta[i] = (-1.0 + 2.0 * creal(conj(wp[i]) * G)) / 3.0;
            vp[i] = 1.0 + 3.0 * eta[i];
            lvp[i] = log(fabs(vp[i]));
        }
        /* sanity: varpi_i roots of z^3 - 3 q z - q (relative) */
        double worst = 0;
        for (int i = 0; i < 3; i++) {
            double z = vp[i], val = z * z * z - 3 * dq * z - dq;
            double sc = fabs(z * z * z) + 3 * dq * fabs(z) + dq;
            if (fabs(val) / sc > worst) worst = fabs(val) / sc;
        }
        double complex L1 = T1 + epsG * T2 / sq;
        double complex S = -dq * L1 / G;
        for (int i = 0; i < 3; i++) lth[i] = (log(dq) + 2.0 * creal(wp[i] * S)) / 3.0;
        /* u = theta0/varpi0 ; log vectors at embeddings 0,1 */
        double Lu0 = lth[0] - lvp[0], Lu1 = lth[1] - lvp[1];
        double W00 = lvp[1] - lvp[0], W01 = lvp[2] - lvp[1];   /* w0 at emb 0,1 */
        double W10 = lvp[2] - lvp[1], W11 = lvp[0] - lvp[2];   /* w1 at emb 0,1 */
        double det = W00 * W11 - W01 * W10;
        double a = (Lu0 * W11 - Lu1 * W10) / det;
        double b = (W00 * Lu1 - W01 * Lu0) / det;
        long ai = lround(a), bi = lround(b);
        double resid = fmax(fabs(a - ai), fabs(b - bi));
        int c = (((ai + bi) % 3) + 3) % 3 == 0 ? 0 : 1;
        long x2 = 1 - ai - bi, y2 = ai - 2 * bi;
        long double Ng2 = (long double)x2 * x2 - (long double)x2 * y2 + (long double)y2 * y2;
        printf("%llu %llu %d %d %ld %ld %.2e %.0Lf %.1e %.2f %d",
               (unsigned long long)s, (unsigned long long)q, c, pflag, ai, bi, resid, Ng2 / 4, worst,
               cabs(th) / pow(dq, 0.25), agree);
        if (check) {
            u64 f = 1;
            for (u64 i = 2; i <= m; i++) f = mulmod(f, i, q);
            int cd = (f == 1) ? 0 : 1;
            printf(" direct=%d %s", cd, cd == c ? "OK" : "MISMATCH");
        }
        printf("\n");
        fflush(stdout);
    }
    return 0;
}
