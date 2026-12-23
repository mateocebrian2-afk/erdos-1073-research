"""Scan the complete sets N_p (p <= 1e7) for solutions at fractional indices n = a(p-1)/M,
gcd(a,M)=1, M <= MMAX, and compare with the random expectation sum_{p = 1 mod M} 1/p.
Known structured fractions: 1/1 (Wilson), 1/2 (Mordell), 2/3 (third index), 1/6, 5/6.
Usage: zcat Np_1e7.txt.gz | python3 fraction_scan.py [MMAX] [PMIN]"""
import sys, math
from math import gcd
from collections import defaultdict
MMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 60
PMIN = int(sys.argv[2]) if len(sys.argv) > 2 else 1000
hits = defaultdict(list); exp = defaultdict(float)
for line in sys.stdin:
    a = line.split()
    if not a or a[0] != 'F': continue
    p = int(a[1])
    if p < PMIN: continue
    Ns = list(map(int, a[3:]))
    for M in range(2, MMAX + 1):
        if (p - 1) % M: continue
        exp[M] += 1.0 / p
        step = (p - 1) // M
        for n in Ns:
            if n % step == 0:
                k = n // step
                if 0 < k < M and gcd(k, M) == 1:
                    hits[(k, M)].append(p)
def logtail(c, lam):
    # log10 P(Poisson(lam) >= c), computed by summing terms
    s, term = 0.0, math.exp(-lam) * lam**c / math.factorial(min(c, 170)) if c <= 170 else 0.0
    for j in range(c, c + 60):
        s += term; term *= lam / (j + 1)
    return math.log10(s) if s > 0 else -999
nfrac = sum(1 for M in range(2, MMAX + 1) for k in range(1, M) if gcd(k, M) == 1)
rows = []
for (k, M), ps in hits.items():
    c = len(ps)
    rows.append((logtail(c, exp[M]) if c <= 170 else -999, c, k, M, exp[M], ps[:6]))
rows.sort()
print("fractions tested: %d; Bonferroni threshold log10 p < %.1f" % (nfrac, math.log10(0.01 / nfrac)))
print("fraction    hits  expected  log10 P(>=hits)  first primes")
for lp, c, k, M, e, ps in rows[:25]:
    print("%3d/%-3d %7d %9.2f %10.1f      %s" % (k, M, c, e, lp, ps))
