"""Random-model expectation of the squarefree terms with exactly three prime factors, compared
with the enumeration; and the size of the deviations of the two-prime mechanisms in units of
sqrt(model) (the model variance is O(mean), RANDOM_MODEL.md).
E3 = E3a + E3b1 + E3b2:
  E3a  = sum_p |N_p| sum_{p<q<r, pqr<x} 1/(qr)                       (witness n in N_p, q and r random)
  E3b1 = sum_{q in Q_M} sum_{(q-1)/2<p<q} 1/p sum_{q<r<x/(pq)} 1/r    (q = 2n+1 a Mordell prime)
  E3b2 = sum_{r in Q_M} sum_{(r-1)/2<p<r} 1/p sum_{p<q<r, pqr<x} 1/q  (r = 2n+1 a Mordell prime)"""
import math, bisect
import numpy as np
LIM = 2 * 10**7
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, int(LIM**.5) + 1):
    if sv[i]: sv[i*i::i] = False
pr = np.nonzero(sv)[0]; cum = np.concatenate([[0.0], np.cumsum(1.0 / pr)])
def S1v(t):
    t = np.asarray(t, float); out = np.empty_like(t)
    small = t <= LIM
    out[small] = cum[np.searchsorted(pr, np.floor(t[small]), side='right')]
    big = ~small
    out[big] = np.log(np.log(t[big])) + 0.2614972128476428
    out[t < 2] = 0.0
    return out
def S1(t): return float(S1v([t])[0])
Np = {}
for l in open('pairs_1e12.txt'):
    n, r, v = map(int, l.split())
    if r <= 10**6: Np[r] = Np.get(r, 0) + 1
QM = [int(l) for l in open('mordell_primes_1.42e6.txt')]
def fac(n):
    f = []; d = 2
    while d * d <= n:
        while n % d == 0: f.append(d); n //= d
        d += 1 if d == 2 else 2
    if n > 1: f.append(n)
    return f
obs3 = sorted(u for u, n in (map(int, l.split()) for l in open('enum_1e12.txt'))
              if len(fac(u)) == 3 and len(set(fac(u))) == 3)
print(f"{'x':>6} {'obs 3-prime':>11} {'E3a':>8} {'E3b':>7} {'model':>8} {'ratio':>6}")
for e in [9, 10, 11, 12]:
    x = 10.0 ** e
    E3a = 0.0
    for p in pr[pr < x ** (1/3)]:
        p = int(p)
        qs = pr[(pr > p) & (pr < math.sqrt(x / p))].astype(float)
        if len(qs) == 0: continue
        E3a += Np.get(p, 1) * float(np.sum((S1v(x / (p * qs)) - S1v(qs)) / qs))
    E3b = 0.0
    for q in QM:
        if q ** 3 > 2 * x: break
        for p in pr[(pr > (q - 1) / 2) & (pr < q)]:
            p = int(p)
            if p * q * q < x: E3b += (S1(x / (p * q)) - S1(q)) / p
    for r in QM:
        if r ** 3 > 4 * x: break
        for p in pr[(pr > (r - 1) / 2) & (pr < r)]:
            p = int(p)
            hi = min(r - 1, x / (p * r))
            if hi > p: E3b += (S1(hi) - S1(p)) / p
    o = bisect.bisect_left(obs3, x)
    print(f"1e{e:<4} {o:>11} {E3a:>8.1f} {E3b:>7.1f} {E3a+E3b:>8.1f} {o/(E3a+E3b):>6.3f}")
print("\nDeviation of the two-prime mechanisms at x = 1e12 in units of sqrt(model):")
for name, ob, mo in [('W', 12565, 12610.9), ('A', 15901, 15765.1), ('B', 1292, 1289.6), ('all two-prime', 29758, 12610.9 + 15765.1 + 1289.6)]:
    print(f"  {name:>14}: obs {ob}, model {mo:.1f}, (obs-model)/sqrt(model) = {(ob-mo)/math.sqrt(mo):+.2f}")
