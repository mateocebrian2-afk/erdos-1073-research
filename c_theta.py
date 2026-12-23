"""Rusakiewicz's constant c(theta) = sum_{s>=2} I_s(1/(s+theta)), where
I_2(a) = log((1-a)/a) and I_s(a) = int_{a/(1-a)}^{1/(s-1)} I_{s-1}(b) db/b  (densities of integers with
s prime factors, none below x^a).  theta = 2/3 is Stewart's exponent (Rusakiewicz's Theorem 1: 0.592551).
Each I_s is tabulated on a fine log-grid; integrals by the trapezoid rule in log b.
Usage: python3 c_theta.py"""
import math, bisect
N = 6000
def grid(lo, hi):
    return [math.exp(math.log(lo) + (math.log(hi) - math.log(lo)) * i / (N - 1)) for i in range(N)]
tables = {}
def I2(a): return math.log((1 - a) / a) if a < 0.5 else 0.0
def evalI(s, a):
    if s == 2: return I2(a)
    xs, ys = tables[s]
    if a >= xs[-1]: return 0.0
    if a <= xs[0]: return ys[0]
    j = bisect.bisect_right(xs, a) - 1
    t = (math.log(a) - math.log(xs[j])) / (math.log(xs[j + 1]) - math.log(xs[j]))
    return ys[j] * (1 - t) + ys[j + 1] * t
SMAX = 7; AMIN = 0.05
for s in range(3, SMAX + 1):
    xs = grid(AMIN, 1.0 / s); ys = []
    for a in xs:
        lo, hi = a / (1 - a), 1.0 / (s - 1)
        if lo >= hi: ys.append(0.0); continue
        M = 800; L0, L1 = math.log(lo), math.log(hi); h = (L1 - L0) / M
        vals = [evalI(s - 1, math.exp(L0 + k * h)) for k in range(M + 1)]
        ys.append(h * (sum(vals) - 0.5 * (vals[0] + vals[-1])))
    tables[s] = (xs, ys)
def c(theta):
    terms = [evalI(s, 1.0 / (s + theta)) for s in range(2, SMAX + 1)]
    return sum(terms), terms
for th, label in ((2/3, "Stewart's exponent (Rusakiewicz)"), (3/5, "Theorem T (unconditional, this note)"), (5/8, "GRH, Theorem G (superseded by T)"), (1/2, "if G(Y) << Y^(3/2)"), (1/3, "if G(Y) << Y^(4/3): Theorem T with random resultants"), (1e-9, "if G(Y) << Y^(1+o(1))")):
    tot, terms = c(th)
    print("theta=%.4f  c=%.6f  terms %s   %s" % (th, tot, ", ".join("%.6f" % t for t in terms[:4]), label))
