/*
 * Erdős problem #1073: enumerate every composite u <= X-1 such that
 * u | n! + 1 for some n >= 0.
 *
 * Facts used (all elementary):
 *  (a) If u | n!+1 then every prime factor of u exceeds n.
 *  (b) If u is composite with least prime factor p and r is any prime factor
 *      of u, then p <= u/r, hence n+1 <= p <= u/r < X/r.
 *  (c) r | n!+1 with r prime forces n <= r-1.
 *  (d) If u | n!+1 and r | u then r*(n+1) <= u <= n!+1.
 * So every prime factor r of every counted u satisfies r | n!+1 for some n with
 *     n <= L(r) = min(r-1, floor((X-1)/r) - 1)   and   r*(n+1) <= n!+1.
 * We find all such pairs (n, r) by running n! mod r for n = 1..L(r).
 * For r*r <= X-1 we work modulo r^2 to detect square factors; higher powers
 * are settled exactly afterwards (they need r^3 <= X-1).
 *
 * Output (stdout): one line "u n" per (u, n) found, unsorted; the driver
 * deduplicates.  Pairs (n,r) with r <= sqrt(X) go to a side file for N_p data.
 *
 * Usage: enumerate X pairs_file
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <omp.h>

typedef unsigned __int128 u128;
typedef uint64_t u64;

/* Montgomery arithmetic modulo odd m < 2^63 */
typedef struct { u64 m, minv, r2; } mont;
static inline u64 mont_redc(const mont *M, u128 t) {
    u64 lo = (u64)t, q = lo * M->minv;
    u128 s = t + (u128)q * M->m;           /* may need 128 bits: fine, m < 2^63 */
    u64 r = (u64)(s >> 64);
    return r >= M->m ? r - M->m : r;
}
static inline void mont_init(mont *M, u64 m) {
    M->m = m;
    u64 inv = m;                           /* Newton: inv = m^{-1} mod 2^64 */
    for (int i = 0; i < 6; i++) inv *= 2 - m * inv;
    M->minv = (u64)0 - inv;                /* -m^{-1} */
    u128 R = ((u128)1 << 64) % m;          /* R mod m */
    M->r2 = (u64)((R * R) % m);            /* R^2 mod m */
}
static inline u64 mont_mul(const mont *M, u64 a, u64 b) { return mont_redc(M, (u128)a * b); }
static inline u64 to_mont(const mont *M, u64 a) { return mont_mul(M, a % M->m, M->r2); }

/* exact test: does r^k divide n!+1 ?  (r^k < 2^63) */
static int divides_fact_plus1(u64 n, u64 mod) {
    u64 f = 1 % mod;
    for (u64 i = 2; i <= n; i++) f = (u64)(((u128)f * i) % mod);
    return (f + 1) % mod == 0;
}

typedef struct { u64 n, r; int v; } pair_t;
typedef struct { pair_t *a; size_t len, cap; } pvec;
static void push(pvec *P, u64 n, u64 r, int v) {
    if (P->len == P->cap) { P->cap = P->cap ? 2 * P->cap : 1024; P->a = realloc(P->a, P->cap * sizeof(pair_t)); }
    P->a[P->len++] = (pair_t){n, r, v};
}
static int cmp_pair(const void *x, const void *y) {
    const pair_t *a = x, *b = y;
    if (a->n != b->n) return a->n < b->n ? -1 : 1;
    return a->r < b->r ? -1 : a->r > b->r;
}

/* smallest n with n!+1 >= r*(n+1); returns big value if beyond 60 */
static u64 nmin_for(u64 r) {
    long double f = 1; /* n! */
    for (u64 n = 1; n < 60; n++) { f *= n; if (f + 1 >= (long double)r * (n + 1)) return n; }
    return 1000;
}

static u64 X, XM1;
static u64 *gen_u; static u64 *gen_n; static size_t gen_len, gen_cap;
static void emit(u64 u, u64 n) {
    if (gen_len == gen_cap) { gen_cap = gen_cap ? 2 * gen_cap : 4096; gen_u = realloc(gen_u, gen_cap * 8); gen_n = realloc(gen_n, gen_cap * 8); }
    gen_u[gen_len] = u; gen_n[gen_len] = n; gen_len++;
}
/* enumerate products of primes R[i]^e (0<=e<=V[i]) with >=2 prime factors, <= XM1 */
static void rec(const u64 *R, const int *V, int k, int i, u64 prod, int cnt, u64 n) {
    if (i == k) { if (cnt >= 2) emit(prod, n); return; }
    rec(R, V, k, i + 1, prod, cnt, n);
    u64 p = prod;
    for (int e = 1; e <= V[i]; e++) {
        if (p > XM1 / R[i]) break;
        p *= R[i];
        rec(R, V, k, i + 1, p, cnt + e, n);
    }
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: %s X pairs_file\n", argv[0]); return 1; }
    X = strtoull(argv[1], 0, 10); XM1 = X - 1;
    u64 S = (u64)sqrtl((long double)XM1); while (S * S > XM1) S--; while ((S + 1) * (S + 1) <= XM1) S++;
    /* largest prime we ever need: r*(nmin(r)+1) <= XM1 */
    /* largest prime we ever need: r*(nmin(r)+1) <= X-1; this is increasing in r */
    u64 lo_ = 2, hi_ = XM1 / 2 + 1;           /* invariant: lo_ ok (or trivial), hi_ not ok */
    while (hi_ - lo_ > 1) { u64 mid = lo_ + (hi_ - lo_) / 2;
        if ((long double)mid * (nmin_for(mid) + 1) <= (long double)XM1) lo_ = mid; else hi_ = mid; }
    u64 Rmax = lo_;
    fprintf(stderr, "X=%llu S=%llu Rmax=%llu\n", (unsigned long long)X, (unsigned long long)S, (unsigned long long)Rmax);

    /* base primes up to sqrt(Rmax) */
    u64 B = (u64)sqrtl((long double)Rmax) + 2;
    char *cs = calloc(B + 1, 1); u64 *bp = malloc(sizeof(u64) * (B / 2 + 10)); size_t nb = 0;
    for (u64 i = 2; i <= B; i++) if (!cs[i]) { bp[nb++] = i; for (u64 j = i * i; j <= B; j += i) cs[j] = 1; }
    free(cs);

    const u64 SEG = 1u << 22;              /* odd numbers per segment => 2^23 range */
    u64 nseg = (Rmax / 2) / SEG + 1;
    int nth = omp_get_max_threads();
    pvec *TP = calloc(nth, sizeof(pvec));
    u64 work_done = 0;

    #pragma omp parallel for schedule(dynamic, 1) reduction(+:work_done)
    for (u64 s = 0; s < nseg; s++) {
        int tid = omp_get_thread_num();
        u64 lo = 2 * s * SEG + 1, hi = lo + 2 * SEG; /* odd numbers lo, lo+2, ..., < hi */
        if (hi > Rmax + 1) hi = Rmax + 1;
        if (lo >= hi) continue;
        unsigned char *sv = calloc(SEG, 1);
        for (size_t k = 1; k < nb; k++) {        /* skip 2 */
            u64 p = bp[k]; if (p * p >= hi) break;
            u64 st = p * p; if (st < lo) { st = ((lo + p - 1) / p) * p; }
            if (!(st & 1)) st += p;
            for (u64 j = st; j < hi; j += 2 * p) sv[(j - lo) >> 1] = 1;
        }
        for (u64 j = 0; lo + 2 * j < hi; j++) {
            if (sv[j]) continue;
            u64 r = lo + 2 * j;
            if (r < 3) continue;                /* 1 is not prime */
            u64 L = r - 1, L2 = XM1 / r; if (L2 < 1) continue; L2 -= 1; if (L2 < L) L = L2;
            u64 n0 = nmin_for(r); if (n0 > L) continue;
            int sq = (r <= S);                  /* r*r <= X-1 : track mod r^2 */
            u64 m = sq ? r * r : r;
            mont M; mont_init(&M, m);
            u64 one = to_mont(&M, 1), f = one, minus1 = to_mont(&M, m - 1);
            u64 minus1r = to_mont(&M, r - 1);   /* only meaningful pattern check below */
            (void)minus1r;
            u64 cur = one;                       /* Montgomery form of current multiplier n */
            for (u64 n = 1; n <= L; n++) {
                cur = (n == 1) ? one : (cur + one >= m ? cur + one - m : cur + one); /* mont(n) */
                f = mont_mul(&M, f, cur);
                if (n < n0) continue;
                if (sq) {
                    u64 fv = mont_redc(&M, f);  /* plain value mod r^2 */
                    if ((fv + 1) % r == 0) push(&TP[tid], n, r, (fv + 1) % m == 0 ? 2 : 1);
                } else if (f == minus1) push(&TP[tid], n, r, 1);
            }
            work_done += L;
        }
        free(sv);
    }
    /* merge */
    pvec P = {0};
    for (int t = 0; t < nth; t++) for (size_t i = 0; i < TP[t].len; i++) push(&P, TP[t].a[i].n, TP[t].a[i].r, TP[t].a[i].v);
    qsort(P.a, P.len, sizeof(pair_t), cmp_pair);
    /* exact valuations for squares: raise v while r^(v+1) <= X-1 and r^(v+1) | n!+1 */
    for (size_t i = 0; i < P.len; i++) if (P.a[i].v >= 2) {
        u64 r = P.a[i].r, pw = r * r;
        while (pw <= XM1 / r && divides_fact_plus1(P.a[i].n, pw * r)) { pw *= r; P.a[i].v++; }
    }
    FILE *pf = fopen(argv[2], "w");
    for (size_t i = 0; i < P.len; i++) if (P.a[i].r <= S || P.a[i].v >= 2)
        fprintf(pf, "%llu %llu %d\n", (unsigned long long)P.a[i].n, (unsigned long long)P.a[i].r, P.a[i].v);
    fclose(pf);
    /* generate u for each n */
    for (size_t i = 0; i < P.len;) {
        size_t j = i; while (j < P.len && P.a[j].n == P.a[i].n) j++;
        int k = (int)(j - i);
        u64 *R = malloc(k * 8); int *V = malloc(k * sizeof(int));
        for (int t = 0; t < k; t++) { R[t] = P.a[i + t].r; V[t] = P.a[i + t].v; }
        rec(R, V, k, 0, 1, 0, P.a[i].n);
        free(R); free(V); i = j;
    }
    for (size_t i = 0; i < gen_len; i++) printf("%llu %llu\n", (unsigned long long)gen_u[i], (unsigned long long)gen_n[i]);
    fprintf(stderr, "pairs=%zu emitted=%zu work=%llu\n", P.len, gen_len, (unsigned long long)work_done);
    return 0;
}
