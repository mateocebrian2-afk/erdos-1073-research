"""Statistics quoted in CUBE_ROOT.md that are computed from existing logs.

1. Decay exponent of the bias of r = log chi_9(M): weighted least squares of
   log(P(r=0) - 1/3) against log q over the dyadic ranges k = 22..31 of
   fast9_4e9.log (weights from the binomial standard error).
2. Homogeneity chi-square of the distribution of c over the 20 bins of arg(pi)
   in fast9e_1e9.log.
3. gauss_cube.log: 3x3 independence chi-square (4 d.f.) of (e, k) and goodness
   of fit to the uniform distribution on the 9 cells (8 d.f.).
4. Level-0 primes: the split of c on all level-0 primes and on the pairs with
   p = (9s^2+1)/2 also prime, from level0_1e9.txt (s < 12200) and from
   jf_12000.txt + jf_12000_20000_pprime.txt (s <= 20000; columns
   s q pprime fc ..., where fc agrees with c of level0.c, checked below).
"""
import math
from collections import Counter

# 1
pts = []
for l in open('fast9_4e9.log'):
    if l.startswith('#'):
        continue
    f = l.split()
    k, n, pr = int(f[0]), int(f[1]), float(f[3])
    if 22 <= k <= 31:
        pts.append((k, n, pr - 1 / 3))
X = [k * math.log(2) for k, n, e in pts]
Y = [math.log(e) for k, n, e in pts]
W = [(e / math.sqrt(2 / 9 / n)) ** 2 for k, n, e in pts]
sw = sum(W); mx = sum(w * x for w, x in zip(W, X)) / sw; my = sum(w * y for w, y in zip(W, Y)) / sw
sxx = sum(w * (x - mx) ** 2 for w, x in zip(W, X)); sxy = sum(w * (x - mx) * (y - my) for w, x, y in zip(W, X, Y))
a = sxy / sxx; b = my - a * mx
res = sum(w * (y - (a * x + b)) ** 2 for w, x, y in zip(W, X, Y))
print(f"1. bias of r: P(r=0)-1/3 ~ q^(-alpha), alpha = {-a:.3f} +- {1/math.sqrt(sxx):.3f}  (chi2 of fit {res:.1f} on {len(pts)-2} d.f.)")

# 2
rows = []
inside = False
for l in open('fast9e_1e9.log'):
    if l.startswith('# all primes: P(c=0)'):
        inside = True; continue
    if inside:
        if l.startswith('#'):
            break
        import re
        n = int(re.search(r'n=\s*(\d+)', l).group(1))
        p = [float(x) for x in re.findall(r'P\(c=\d\)=([0-9.]+)', l)]
        rows.append([n * x for x in p])
tot = [sum(r[j] for r in rows) for j in range(3)]; N = sum(tot)
x2 = sum((r[j] - sum(r) * tot[j] / N) ** 2 / (sum(r) * tot[j] / N) for r in rows for j in range(3))
print(f"2. c against arg(pi), {len(rows)} bins: homogeneity chi2 = {x2:.1f} on {2*(len(rows)-1)} d.f.")

# 3
tab = Counter(); n = 0
for l in open('gauss_cube.log'):
    if l.startswith('#'):
        continue
    s, q, k, e = map(int, l.split()); tab[(k, e)] += 1; n += 1
rs = [sum(tab[(i, j)] for j in range(3)) for i in range(3)]
cs = [sum(tab[(i, j)] for i in range(3)) for j in range(3)]
ind = sum((tab[(i, j)] - rs[i] * cs[j] / n) ** 2 / (rs[i] * cs[j] / n) for i in range(3) for j in range(3))
gof = sum((tab[(i, j)] - n / 9) ** 2 / (n / 9) for i in range(3) for j in range(3))
print(f"3. gauss_cube ({n} level-0 primes): independence chi2 = {ind:.2f} (4 d.f.); goodness of fit to uniform = {gof:.2f} (8 d.f.)")

# 4
def split(rs):
    C = Counter(rs); m = len(rs)
    chi = sum((C[i] - m / 3) ** 2 / (m / 3) for i in range(3))
    return f"{C[0]}/{C[1]}/{C[2]} (n={m}, chi2={chi:.2f}, 2 d.f., p={math.exp(-chi/2):.3f})"
l0 = [tuple(map(int, l.split())) for l in open('level0_1e9.txt')]
print("4. level0.c, s < 12200: all level-0 primes", split([r[2] for r in l0]))
print("   pairs (p also prime)", split([r[2] for r in l0 if r[3] == 1]))
print("   level-0 primes with p not prime", split([r[2] for r in l0 if r[3] == 0]))
jf = [list(map(int, l.split())) for l in open('jf_12000.txt')] + [list(map(int, l.split())) for l in open('jf_12000_20000_pprime.txt')]
d0 = {r[0]: r[2] for r in l0}
agree = sum(1 for r in jf if r[0] in d0 and d0[r[0]] == r[3]); shared = sum(1 for r in jf if r[0] in d0)
print(f"   jf files: column fc agrees with c of level0.c on {agree}/{shared} shared s")
print("   jf files, s <= 20000: pairs", split([r[3] for r in jf if r[2] == 1]))
