"""(1) Decompose |N_p| = 1 (Wilson) + [n=(p-1)/2] + generic, check means 1, 1/4, 1.
   (2) Compare A(x) with the model M(x) = 9/4*I(x) + J(x) and with (16+2*sqrt2) sqrt(x)/log^2 x.
   I(x) = sum_{p<=sqrt x} sum_{p<q<x/p} 1/q ;  J(x) = (1/4) sum_{q} sum_{p in ((q-1)/2, min(q,x/q))} 1/p."""
import sys, math, bisect
import numpy as np
pairs, enum, Xmax = sys.argv[1], sys.argv[2], int(sys.argv[3])
S = math.isqrt(Xmax - 1)
N = {}
for line in open(pairs):
    n, r, v = map(int, line.split())
    if r <= S: N.setdefault(r, set()).add(n)
LIM = 2 * 10**7
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, int(LIM**.5) + 1):
    if sv[i]: sv[i*i::i] = False
pr = np.nonzero(sv)[0]; cum = np.concatenate([[0.0], np.cumsum(1.0 / pr)])
def S1(y):
    if y < 2: return 0.0
    if y <= LIM: return float(cum[bisect.bisect_right(pr, int(y))])
    return math.log(math.log(y)) + 0.2614972128476428
ps = [int(p) for p in pr if 5 <= p <= S]
# (1)
for lo, hi in [(1000, 30000), (30000, S)]:
    sel = [p for p in ps if lo <= p < hi]
    half = [p for p in sel if p % 4 == 3]
    fh = np.mean([((p - 1)//2) in N.get(p, ()) for p in half])
    gen = np.mean([len(N.get(p, set()) - {p - 1, (p - 1)//2}) for p in sel])
    w = np.mean([(p - 1) in N.get(p, ()) for p in sel])
    print(f"p in [{lo},{hi}): Wilson {w:.3f} | P(((p-1)/2)! = -1 | p=3 mod 4) = {fh:.4f} | generic mean {gen:.4f} | total {np.mean([len(N.get(p,())) for p in sel]):.4f}")
us = [int(l.split()[0]) for l in open(enum)]
c = 16 + 2 * math.sqrt(2)
print("\nx        A(x)    M(x)     A/M    c*sqrt(x)/log^2x  A/asym")
for e in range(16, 4 * int(round(math.log10(Xmax))) + 1, 2):
    x = 10 ** (e / 4)
    if x > Xmax: break
    A = bisect.bisect_left(us, x)
    I = sum(S1((x - 1) / p) - S1(p) for p in ps if p * p < x)
    J = 0.25 * sum(S1(min(q - 1, (x - 1) / q)) - S1((q - 1) / 2) for q in pr if q < math.sqrt(2 * x) and q >= 7)
    M = 2.25 * I + J
    asym = c * math.sqrt(x) / math.log(x) ** 2
    print(f"10^{e/4:5.2f} {A:7d} {M:9.1f} {A/M:6.3f} {asym:10.1f} {A/asym:7.3f}")
