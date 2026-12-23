/*
 * For every term "u n" of an enumeration file with u = p*q (p < q primes), decide
 * whether q | (p-1)! + 1, i.e. whether u is a "Wilson incidence" (witness n = p-1).
 * Prints "p q n w" with w = 1 for a Wilson incidence; also flags terms whose
 * least witness n differs from p-1 although w = 1 (these would have >= 2 witnesses).
 * Usage: wilson_check < enum_file > out
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <omp.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
typedef struct { u64 u, n, p, q; int w; } rec;
static u64 lpf(u64 u) { if (u % 2 == 0) return 2; for (u64 d = 3; d * d <= u; d += 2) if (u % d == 0) return d; return u; }
static int isprime(u64 m) { return m > 1 && lpf(m) == m; }
int main(void) {
    size_t cap = 1 << 16, len = 0; rec *R = malloc(cap * sizeof(rec)); u64 u, n;
    while (scanf("%llu %llu", (unsigned long long *)&u, (unsigned long long *)&n) == 2) {
        u64 p = lpf(u), q = u / p;
        if (q == p || !isprime(q)) continue;          /* keep only products of two distinct primes */
        if (len == cap) { cap *= 2; R = realloc(R, cap * sizeof(rec)); }
        R[len++] = (rec){u, n, p, q, 0};
    }
    #pragma omp parallel for schedule(dynamic, 16)
    for (size_t i = 0; i < len; i++) {
        u64 p = R[i].p, q = R[i].q, f = 1;
        for (u64 k = 2; k < p; k++) f = (u64)(((u128)f * k) % q);
        R[i].w = (f == q - 1);
    }
    long nw = 0, multi = 0;
    for (size_t i = 0; i < len; i++) {
        printf("%llu %llu %llu %d\n", (unsigned long long)R[i].p, (unsigned long long)R[i].q, (unsigned long long)R[i].n, R[i].w);
        if (R[i].w) { nw++; if (R[i].n != R[i].p - 1) multi++; }
    }
    fprintf(stderr, "two-prime terms=%zu wilson=%ld wilson_but_smaller_least_witness=%ld\n", len, nw, multi);
    return 0;
}
