"""Independent recomputation of c(theta) = sum_s I_s(1/(s+theta)) (c_theta.py) with a different
method: Gauss-Legendre quadrature (400 nodes) in log b for each level of the recursion
I_2(a) = log((1-a)/a), I_s(a) = int_{a/(1-a)}^{1/(s-1)} I_{s-1}(b) db/b, terms s = 2..5.
Usage: python3 c_theta_check.py"""
import math
import numpy as np
xg, wg = np.polynomial.legendre.leggauss(400)
def gl(f, a, b):
    t = 0.5 * (b - a) * xg + 0.5 * (b + a)
    return 0.5 * (b - a) * np.sum(wg * f(t))
def I2(a):
    a = np.asarray(a, float); return np.where(a < 0.5, np.log((1 - a) / a), 0.0)
def nxt(Iprev, s):
    def Is(a):
        a = np.atleast_1d(np.asarray(a, float)); out = np.zeros_like(a)
        for i, ai in enumerate(a):
            lo, hi = ai / (1 - ai), 1 / (s - 1)
            if lo < hi: out[i] = gl(lambda y: Iprev(np.exp(y)), math.log(lo), math.log(hi))
        return out
    return Is
I = {2: I2}
for s in range(3, 6): I[s] = nxt(I[s - 1], s)
for th, label in ((2/3, "Stewart (Rusakiewicz 0.592551)"), (5/8, "GRH, Theorem G (0.558517)"), (3/5, "Theorem T (0.537960)")):
    terms = [float(np.atleast_1d(I[s](1 / (s + th)))[0]) for s in range(2, 6)]
    print(f"theta={th:.4f}: sum over s<=5 = {sum(terms):.6f}; terms {', '.join(f'{t:.6f}' for t in terms)}   [{label}]")
