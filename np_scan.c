/* Complete sets N_p = {1 <= n < p : n! = -1 (mod p)} for all primes 5 <= p <= PF,
   and the Mordell bit [((q-1)/2)! = -1 (mod q)] for all primes PF < q <= PH.

   Only n <= (p-1)/2 is computed. The reflection n!(p-1-n)! = (-1)^{n+1} (mod p) gives
   the upper half: for odd n, p-1-n is in N_p iff n! = -1; for even n, iff n! = 1.
   n = 0 (0! = 1, even) gives the Wilson element p-1.

   Arithmetic: p < 2^24, so products are < 2^48 and are reduced exactly with a double
   quotient estimate. Eight primes are advanced together to hide multiplication latency.

   Work is split into chunks of CH consecutive primes; each chunk is written to
   DIR/chunk_<k>.txt (via a temporary file and rename), and existing chunks are skipped,
   so the run can be stopped and resumed.  Output lines:
     full range:  F p |N_p| n_1 n_2 ... (sorted, includes p-1)
     half range:  H q bit
   Build: gcc -O3 -march=native -fopenmp -o np_scan np_scan.c -lm
   Usage: ./np_scan PF PH DIR [CH]                                                    */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sys/stat.h>

static inline uint64_t mulm(uint64_t a, uint64_t b, uint64_t p, double inv) {
    uint64_t x = a * b;
    uint64_t q = (uint64_t)((double)x * inv);
    int64_t r = (int64_t)(x - q * p);
    if (r < 0) r += p; else if (r >= (int64_t)p) r -= p;
    if (r < 0) r += p; else if (r >= (int64_t)p) r -= p;
    return (uint64_t)r;
}

static int cmpu(const void *a, const void *b) {
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b; return (x > y) - (x < y);
}

/* full scan of up to 8 primes; writes lines to out */
static void scan_full(const uint64_t *ps, int k, FILE *out) {
    uint64_t f[8], m[8], cap[8]; double inv[8]; uint64_t *sol[8]; int ns[8];
    uint64_t mmin = ~0ULL, mmax = 0;
    for (int j = 0; j < k; j++) {
        m[j] = (ps[j] - 1) / 2; f[j] = 1; inv[j] = 1.0 / (double)ps[j];
        cap[j] = 64; sol[j] = malloc(cap[j] * sizeof(uint64_t)); ns[j] = 0;
        sol[j][ns[j]++] = ps[j] - 1;                       /* Wilson */
        if (m[j] < mmin) mmin = m[j]; if (m[j] > mmax) mmax = m[j];
    }
    #define RECORD(j, n) do { uint64_t p_ = ps[j], v_ = f[j];                         \
        if (v_ == p_ - 1) { if (ns[j] + 2 > (int)cap[j]) { cap[j] *= 2; sol[j] = realloc(sol[j], cap[j]*8); } \
            sol[j][ns[j]++] = (n);                                                    \
            if (((n) & 1) && (n) != m[j]) sol[j][ns[j]++] = p_ - 1 - (n); }          \
        else if (v_ == 1 && !((n) & 1) && (n) != m[j]) {                               \
            if (ns[j] + 1 > (int)cap[j]) { cap[j] *= 2; sol[j] = realloc(sol[j], cap[j]*8); } \
            sol[j][ns[j]++] = p_ - 1 - (n); } } while (0)
    uint64_t n;
    for (n = 1; n <= mmin; n++) {
        for (int j = 0; j < k; j++) f[j] = mulm(f[j], n, ps[j], inv[j]);
        for (int j = 0; j < k; j++) if (f[j] == 1 || f[j] == ps[j] - 1) RECORD(j, n);
    }
    for (int j = 0; j < k; j++)
        for (uint64_t t = mmin + 1; t <= m[j]; t++) { f[j] = mulm(f[j], t, ps[j], inv[j]); if (f[j] == 1 || f[j] == ps[j] - 1) RECORD(j, t); }
    for (int j = 0; j < k; j++) {
        qsort(sol[j], ns[j], sizeof(uint64_t), cmpu);
        fprintf(out, "F %lu %d", (unsigned long)ps[j], ns[j]);
        for (int i = 0; i < ns[j]; i++) fprintf(out, " %lu", (unsigned long)sol[j][i]);
        fputc('\n', out); free(sol[j]);
    }
}

static void scan_half(const uint64_t *ps, int k, FILE *out) {
    uint64_t f[8], m[8]; double inv[8]; uint64_t mmin = ~0ULL;
    for (int j = 0; j < k; j++) { m[j] = (ps[j] - 1) / 2; f[j] = 1; inv[j] = 1.0 / (double)ps[j]; if (m[j] < mmin) mmin = m[j]; }
    for (uint64_t n = 2; n <= mmin; n++) for (int j = 0; j < k; j++) f[j] = mulm(f[j], n, ps[j], inv[j]);
    for (int j = 0; j < k; j++) {
        for (uint64_t t = (mmin < 2 ? 2 : mmin + 1); t <= m[j]; t++) f[j] = mulm(f[j], t, ps[j], inv[j]);
        fprintf(out, "H %lu %d\n", (unsigned long)ps[j], f[j] == ps[j] - 1);
    }
}

int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "usage: %s PF PH DIR [CH]\n", argv[0]); return 1; }
    long PF = atol(argv[1]), PH = atol(argv[2]); const char *dir = argv[3];
    long CH = argc > 4 ? atol(argv[4]) : 4000;
    if (PH >= (1L << 24)) { fprintf(stderr, "PH must be < 2^24\n"); return 1; }
    mkdir(dir, 0755);
    char *comp = calloc(PH + 1, 1);
    for (long i = 2; i * i <= PH; i++) if (!comp[i]) for (long j = i * i; j <= PH; j += i) comp[j] = 1;
    long np = 0; uint64_t *pr = malloc(sizeof(uint64_t) * (PH / 2 + 16));
    for (long p = 5; p <= PH; p++) if (!comp[p]) pr[np++] = p;
    long nch = (np + CH - 1) / CH;
    fprintf(stderr, "primes %ld, chunks %ld\n", np, nch);
    #pragma omp parallel for schedule(dynamic, 1)
    for (long c = nch - 1; c >= 0; c--) {           /* largest (slowest) chunks first */
        char fn[512], tmp[512];
        snprintf(fn, sizeof fn, "%s/chunk_%05ld.txt", dir, c);
        struct stat st; if (stat(fn, &st) == 0) continue;
        snprintf(tmp, sizeof tmp, "%s/.tmp_%05ld", dir, c);
        FILE *out = fopen(tmp, "w");
        long a = c * CH, b = a + CH < np ? a + CH : np;
        for (long i = a; i < b; i += 8) {
            int k = (b - i) < 8 ? (int)(b - i) : 8;
            /* a block of 8 never mixes the two ranges */
            int kf = 0; while (kf < k && (long)pr[i + kf] <= PF) kf++;
            if (kf) scan_full(pr + i, kf, out);
            if (k - kf) scan_half(pr + i + kf, k - kf, out);
        }
        fclose(out); rename(tmp, fn);
        #pragma omp critical
        { fprintf(stderr, "chunk %ld done (p up to %lu)\n", c, (unsigned long)pr[b - 1]); fflush(stderr); }
    }
    return 0;
}
