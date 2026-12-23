"""Hypothesis W* (CONDITIONAL.md section 4) out of sample: Wilson-type two-prime terms
u = pq with least witness n = p-1, counted on J. Rusakiewicz's lists
(github.com/AshSparkSoftware/erdos-1073, data/list_<x>.txt), against the model
S_W(x) = sum_{5<=p<=sqrt x} sum_{p<q<x/p} 1/q. Prime reciprocal sums are exact up to 2e7
and use log log t + M (Meissel-Mertens) beyond.  Usage: python3 wilson_1e14.py DATA_DIR"""
import sys, math
import numpy as np
T = 2 * 10**7
s = np.ones(T + 1, bool); s[:2] = False
for i in range(2, int(T**.5) + 1):
    if s[i]: s[i*i::i] = False
P = np.nonzero(s)[0]
cum = np.concatenate([[0.0], np.cumsum(1.0 / P)])
M = 0.2614972128476428
def S(t):
    if t <= T: return cum[np.searchsorted(P, t, side='right')]
    return math.log(math.log(t)) + M
def SW(x):
    ps = P[(P >= 5) & (P <= math.isqrt(int(x)))]
    return sum(S((x - 1) / p) - S(p) for p in ps)
for k in (12, 13, 14):
    c = 0
    for l in open(f'{sys.argv[1]}/list_{10**k}.txt'):
        if l[0] == '#': continue
        parts = l.split(); n = int(parts[1]); fac = parts[-1]
        if fac.count('*') == 1 and '^' not in fac:
            p, q = sorted(map(int, fac.split('*')))
            if n == p - 1: c += 1
    m = SW(10.0**k)
    print(f"x=1e{k}: Wilson-type terms observed {c}, W* model {m:.1f}, ratio {c/m:.4f}")
