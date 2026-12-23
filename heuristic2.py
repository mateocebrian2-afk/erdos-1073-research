"""Random model for A(x), using the true sets N_p, and its asymptotic form.
Writes a table: x, A(x), model(x), A/model, A*log^2x/sqrt x."""
import sys, math, bisect
import numpy as np
pairs, enum, Xmax = sys.argv[1], sys.argv[2], int(sys.argv[3])
S = math.isqrt(Xmax - 1)
cnt = {}
for line in open(pairs):
    n, r, v = map(int, line.split())
    if r <= S: cnt[r] = cnt.get(r, 0) + 1
LIM = 2 * 10**7
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, int(LIM**.5) + 1):
    if sv[i]: sv[i*i::i] = False
pr = np.nonzero(sv)[0]; cum = np.concatenate([[0.0], np.cumsum(1.0 / pr)])
B = 0.2614972128476428
def S1(y):
    if y < 2: return 0.0
    if y <= LIM: return float(cum[bisect.bisect_right(pr, int(y))])
    L = math.log(y); return math.log(L) + B
us = [int(l.split()[0]) for l in open(enum)]
ps = [int(p) for p in pr if p <= S]
print("x        A(x)    model    A/model  A*log^2x/sqrt(x)  model_avgN=9/4")
for e in range(12, 4 * int(round(math.log10(Xmax))) + 1):
    x = 10 ** (e / 4)
    if x > Xmax: break
    A = bisect.bisect_left(us, x)
    pred = pred2 = 0.0
    for p in ps:
        if p * p >= x: break
        w = S1((x - 1) / p) - S1(p) + 1.0 / p
        pred += cnt.get(p, 0) * w
        pred2 += 2.25 * w
    print(f"10^{e/4:5.2f} {A:7d} {pred:9.1f} {A/pred:7.3f} {A*math.log(x)**2/math.sqrt(x):8.2f} {pred2:9.1f}")
