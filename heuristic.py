"""Compare A(x) with the random model.
Model: for each prime p and each n in N_p = {n < p : n! = -1 mod p}, every prime
q > p divides n!+1 independently with probability 1/q (and p^2 | n!+1 with prob 1/p).
Expected number of composite u < x counted ~= sum_p |N_p| * (sum_{p<q<x/p} 1/q + [p^2<x]/p).
"""
import sys, math, bisect
import numpy as np
X = int(sys.argv[1]); pairs = sys.argv[2]; enum = sys.argv[3]
S = math.isqrt(X - 1)
Np = {}
for line in open(pairs):
    n, r, v = map(int, line.split())
    if r <= S: Np.setdefault(r, []).append(n)
LIM = 10**7
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, int(LIM**.5) + 1):
    if sv[i]: sv[i*i::i] = False
pr = np.nonzero(sv)[0]; cum = np.concatenate([[0.0], np.cumsum(1.0 / pr)])
B = 0.2614972128476428
def S1(y):  # sum_{q<=y} 1/q
    if y < 2: return 0.0
    if y <= LIM: return cum[bisect.bisect_right(pr, int(y))]
    return math.log(math.log(y)) + B  # error < 1/(2 log^2 y)
us = [int(l.split()[0]) for l in open(enum)]
ps = [int(p) for p in pr if p <= S]
for e in range(3, 40):
    x = int(round(10 ** (e / 4)))
    if x > X: break
    A = bisect.bisect_left(us, x)
    pred = 0.0
    for p in ps:
        if p * p >= x: break
        k = sum(1 for n in Np.get(p, []) )
        pred += k * (S1((x - 1) / p) - S1(p) + 1.0 / p)
    asym = 16 * math.sqrt(x) / math.log(x) ** 2
    print(f"x=10^{e/4:5.2f}  A(x)={A:6d}  model={pred:9.1f}  ratio={A/pred if pred else 0:5.3f}  16sqrt(x)/log^2x={asym:8.1f}")
