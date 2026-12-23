"""Numerical tests of the hypotheses of CONDITIONAL.md.
(1) Hypothesis W*: A_W(x) = #{(p,q): p<q, pq<x, q | (p-1)!+1}  vs  S_W(x) = sum_{p<=sqrt x} sum_{p<q<x/p} 1/q.
(2) Hypothesis W(K): incidences with p <= y < q <= y^K  vs  sum_{p<=y} sum_{y<q<=y^K} 1/q,
    and the number of p <= y having at least one such q  vs  pi(y)*(1 - prod(1-1/q)).
(3) Independence: even generic solutions n of n! = -1 (mod r), r <= 10^6 prime, 2 <= n <= r-3:
    how often is n+1 prime, against sum of 2/log(n+1)?   Also mean numbers of even/odd generic solutions."""
import math, bisect
import numpy as np
LIM = 10**8
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, int(LIM**.5) + 1):
    if sv[i]: sv[i*i::i] = False
pr = np.nonzero(sv)[0]
cum = np.concatenate([[0.0], np.cumsum(1.0 / pr)])
def S1(t):                       # sum_{q <= t} 1/q
    if t < 2: return 0.0
    if t <= LIM: return float(cum[bisect.bisect_right(pr, int(t))])
    return math.log(math.log(t)) + 0.2614972128476428
W = []
for l in open('wilson_1e12.txt'):
    p, q, n, w = map(int, l.split())
    if w: W.append((p, q))
W.sort(key=lambda t: t[0] * t[1])
prods = [p * q for p, q in W]
print("(1) Hypothesis W*: Wilson incidences with pq < x")
print(f"{'x':>8} {'A_W(x)':>8} {'S_W(x)':>10} {'ratio':>7} {'8sqrt(x)/log^2x':>16}")
P = [int(p) for p in pr[pr <= 10**6]]
for e in range(24, 49, 2):
    x = 10 ** (e / 4)
    A = bisect.bisect_left(prods, x)
    S = sum(S1((x - 1) / p) - S1(p) for p in P if p >= 5 and p * p < x)
    print(f"10^{e/4:5.2f} {A:>8} {S:>10.1f} {A/S:>7.3f} {8*math.sqrt(x)/math.log(x)**2:>16.1f}")
print("\n(2) Hypothesis W(K): p <= y < q <= y^K")
print(f"{'y':>8} {'K':>4} {'incid.':>7} {'expected':>9} {'ratio':>6} | {'#p with a q':>11} {'expected':>9} {'ratio':>6}")
for y, K in [(10**3, 2), (10**3, 3), (10**4, 1.5), (10**4, 2), (10**4.8, 1.5)]:
    Y = int(y); Q = Y ** K
    assert Y * Q <= 10**12
    inc = [(p, q) for p, q in W if p <= Y and Y < q <= Q]
    ps = set(p for p, q in inc)
    E = sum(S1(Q) - S1(Y) for p in P if 5 <= p <= Y)
    prob_none = math.exp(-(S1(Q) - S1(Y)))          # ~ prod (1 - 1/q)
    Ep = sum(1 - prob_none for p in P if 5 <= p <= Y)
    print(f"{Y:>8} {K:>4} {len(inc):>7} {E:>9.1f} {len(inc)/E:>6.3f} | {len(ps):>11} {Ep:>9.1f} {len(ps)/Ep:>6.3f}")
print("\n(3) Independence of 'n even generic solution mod r' and 'n+1 prime' (r <= 10^6, complete N_r)")
N = {}
for l in open('pairs_1e12.txt'):
    n, r, v = map(int, l.split())
    if r <= 10**6: N.setdefault(r, []).append(n)
isp = sv
rows = []
ev = od = 0; nr = 0
bins = [(10, 10**3), (10**3, 10**4), (10**4, 10**5), (10**5, 10**6)]
stat = {b: [0, 0.0, 0] for b in bins}
for r, ns in N.items():
    if r < 11: continue
    nr += 1
    for n in ns:
        if n >= r - 2 or (2 * n + 1 == r): continue          # drop Wilson (r-1) and the middle (r-1)/2
        if n % 2: od += 1; continue
        ev += 1
        for b in bins:
            if b[0] <= n < b[1]:
                stat[b][0] += 1; stat[b][1] += 2 / math.log(n + 1); stat[b][2] += int(isp[n + 1])
print(f"primes r: {nr};  mean even generic solutions per r: {ev/nr:.4f} (model 1/2);  mean odd generic: {od/nr:.4f} (model 1/2)")
print(f"{'n range':>18} {'even sol.':>9} {'n+1 prime':>9} {'expected':>9} {'ratio':>6}")
for b in bins:
    c, e, k = stat[b]
    print(f"[{b[0]:>7},{b[1]:>7}) {c:>9} {k:>9} {e:>9.1f} {k/e if e else 0:>6.3f}")
