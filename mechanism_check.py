"""Split the two-prime terms u = pq < x (p < q) by the type of their witness n and compare each
type with its model value (CONDITIONAL.md, Hypotheses W*, A*, B*):
  W: n = p-1                 model S_W(x) = sum_p          h_x(p),        h_x(p) = sum_{p<q<x/p} 1/q
  A: n in N_p - {p-1}, q != 2n+1   model S_A(x) = sum_p (|N_p|-1) h_x(p)
  B: q = 2n+1 (Mordell prime) model S_B(x) = sum_{q in Q_M} sum_{(q-1)/2<p<min(q,x/q)} 1/p
Also the remaining terms (not a product of two distinct primes): Hypothesis T."""
import math, bisect
import numpy as np
LIM = 10**8
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, int(LIM**.5) + 1):
    if sv[i]: sv[i*i::i] = False
pr = np.nonzero(sv)[0]; cum = np.concatenate([[0.0], np.cumsum(1.0 / pr)])
def S1(t):
    if t < 2: return 0.0
    if t <= LIM: return float(cum[bisect.bisect_right(pr, int(t))])
    return math.log(math.log(t)) + 0.2614972128476428
Np = {}
for l in open('pairs_1e12.txt'):
    n, r, v = map(int, l.split())
    if r <= 10**6: Np[r] = Np.get(r, 0) + 1
QM = [int(l) for l in open('mordell_primes_1.42e6.txt')]
T = {'W': [], 'A': [], 'B': []}
for l in open('wilson_1e12.txt'):
    p, q, n, w = map(int, l.split())
    T['W' if n == p - 1 else 'B' if q == 2 * n + 1 else 'A'].append(p * q)
for k in T: T[k].sort()
allu = sorted(int(l.split()[0]) for l in open('enum_1e12.txt'))
two = sorted(T['W'] + T['A'] + T['B'])
P = [int(p) for p in pr[(pr >= 5) & (pr <= 10**6)]]
print(f"{'x':>6} | {'W obs':>6} {'model':>8} {'ratio':>6} | {'A obs':>6} {'model':>8} {'ratio':>6} | {'B obs':>5} {'model':>7} {'ratio':>6} | {'other':>5} {'share':>6}")
for e in range(8, 13):
    x = 10.0 ** e
    sw = sa = 0.0
    for p in P:
        if p * p >= x: break
        h = S1((x - 1) / p) - S1(p)
        sw += h; sa += (Np.get(p, 1) - 1) * h
    sb = 0.0
    for q in QM:
        if q * q >= 2 * x: break
        hi = min(q, (x - 1) / q)
        if hi > (q - 1) / 2: sb += S1(hi - 1e-9) - S1((q - 1) / 2)
    o = {k: bisect.bisect_left(T[k], x) for k in T}
    oth = bisect.bisect_left(allu, x) - bisect.bisect_left(two, x)
    tot = bisect.bisect_left(allu, x)
    print(f"1e{e:<4} | {o['W']:>6} {sw:>8.1f} {o['W']/sw:>6.3f} | {o['A']:>6} {sa:>8.1f} {o['A']/sa:>6.3f} | {o['B']:>5} {sb:>7.1f} {o['B']/sb:>6.3f} | {oth:>5} {oth/tot:>6.2%}")
