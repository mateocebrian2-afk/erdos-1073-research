"""Statistics for the cube class c(q) of ((q-1)/3)! (output of cuberoot.c).

Usage: python3 cuberoot_analysis.py FILE [FILE ...]   (plain or .gz)
Lines: q L M c t   (see cuberoot.c).  c = 0 iff ((q-1)/3)! is a cube mod q.

Tests:
 1. distribution of c overall and by q mod 9, q mod 27;
 2. is c a function of (L mod N, M mod N)?  (N = 9, 27, 81): number of
    classes with at least 10 primes in which c is not constant, and the
    conditional entropy H(c | class) against H(c);
 3. independence of c from the cubic character of small integers a
    (chi_pi(a) = a^{(q-1)/3} mod pi, read as a power of omega): chi-square
    of the 3x3 table, 4 degrees of freedom (5% point 9.49, 1% point 13.28);
 4. level-0 primes (L = 1) against s = M modulo 3, 9, 27;
 5. permutation test for the dependence of c on (L mod N, M mod N): the drop of
    H(c | class) against 1000 random permutations of c (seed 1), as a z-score;
    and P(c = 2M mod 3) on q = 1 mod 9.
"""
import sys, math
from collections import Counter, defaultdict

rows = []
for fn in sys.argv[1:]:
    opener = __import__('gzip').open if fn.endswith('.gz') else open
    for line in opener(fn, 'rt'):
        q, L, M, c, t = map(int, line.split())
        rows.append((q, L, M, c, t))
rows.sort()
print(f"primes q = 1 mod 3, 7 <= q < {rows[-1][0]+1}: {len(rows)}")

def dist(sel):
    cnt = Counter(r[3] for r in sel)
    n = len(sel)
    return n, [cnt[i] / n for i in range(3)]

def chi2_uniform(sel):
    n = len(sel); cnt = Counter(r[3] for r in sel)
    return sum((cnt[i] - n / 3) ** 2 / (n / 3) for i in range(3))

print("\n1. Distribution of c  (c = 0: ((q-1)/3)! is a cubic residue)")
n, d = dist(rows)
print(f"   all          n={n:7d}  c=0: {d[0]:.4f}  c=1: {d[1]:.4f}  c=2: {d[2]:.4f}  chi2(2 df)={chi2_uniform(rows):.2f}")
for r9 in (1, 4, 7):
    sel = [r for r in rows if r[0] % 9 == r9]
    n, d = dist(sel)
    print(f"   q = {r9} mod 9  n={n:7d}  c=0: {d[0]:.4f}  c=1: {d[1]:.4f}  c=2: {d[2]:.4f}  chi2={chi2_uniform(sel):.2f}")
worst = 0
for r27 in range(1, 27, 3):
    sel = [r for r in rows if r[0] % 27 == r27]
    if sel:
        worst = max(worst, chi2_uniform(sel))
print(f"   largest chi2 over the 9 classes q mod 27: {worst:.2f}")

def H(counter):
    n = sum(counter.values())
    return -sum(v / n * math.log2(v / n) for v in counter.values() if v)

print("\n2. Is c determined by (L mod N, M mod N)?")
for name, sel in (("q = 1 mod 9", [r for r in rows if r[0] % 9 == 1]),
                  ("q = 4,7 mod 9", [r for r in rows if r[0] % 9 != 1])):
    for N in (9, 27, 81):
        cls = defaultdict(Counter)
        for q, L, M, c, t in sel:
            cls[(L % N, M % N)][c] += 1
        big = [k for k, v in cls.items() if sum(v.values()) >= 10]
        mixed = sum(1 for k in big if len(cls[k]) > 1)
        n = len(sel)
        Hcond = sum(sum(v.values()) / n * H(v) for v in cls.values())
        print(f"   {name:14s} N={N:3d}: classes={len(cls):5d}, with >=10 primes: {len(big):5d}, "
              f"non-constant among those: {mixed:5d};  H(c)={H(Counter(r[3] for r in sel)):.4f}  H(c|class)={Hcond:.4f}")

def inv(a, m): return pow(a, m - 2, m)

def chi_log(a, q, L, M):
    """chi_pi(a) as exponent of omega, pi = (L + 3M sqrt(-3))/2."""
    s3 = (-L * inv(3 * M % q, q)) % q
    w = ((s3 - 1) * inv(2, q)) % q
    z = pow(a % q, (q - 1) // 3, q)
    return 0 if z == 1 else 1 if z == w else 2

print("\n3. Independence of c from chi_pi(a) (3x3 table, chi2 with 4 df)")
sample = rows
for a in (2, 3, 5, 7, 6, 10, 12, 18, 'M', 'L+M', 'L-M', '2*L+M'):
    tab = Counter()
    for q, L, M, c, t in sample:
        if isinstance(a, int):
            val = a
        else:
            val = eval(a, {}, {'L': L, 'M': M})
        if val % q == 0:
            continue
        tab[(c, chi_log(val, q, L, M))] += 1
    n = sum(tab.values())
    rs = [sum(tab[(i, j)] for j in range(3)) for i in range(3)]
    cs = [sum(tab[(i, j)] for i in range(3)) for j in range(3)]
    x2 = sum((tab[(i, j)] - rs[i] * cs[j] / n) ** 2 / (rs[i] * cs[j] / n) for i in range(3) for j in range(3) if rs[i] * cs[j])
    print(f"   a = {str(a):5s}: n={n:7d}  chi2={x2:7.2f}" + ("   (chi_pi(a) is constant)" if sum(1 for j in range(3) if cs[j]) == 1 else ""))
    if a == 3:
        for r9 in (1, 4, 7):
            sub = Counter()
            for q, L, M, c, t in sample:
                if q % 9 == r9:
                    sub[(c, chi_log(3, q, L, M))] += 1
            m = sum(sub.values())
            rs2 = [sum(sub[(i, j)] for j in range(3)) for i in range(3)]
            cs2 = [sum(sub[(i, j)] for i in range(3)) for j in range(3)]
            y2 = sum((sub[(i, j)] - rs2[i] * cs2[j] / m) ** 2 / (rs2[i] * cs2[j] / m) for i in range(3) for j in range(3) if rs2[i] * cs2[j])
            print(f"        q = {r9} mod 9: n={m}, chi2={y2:.2f}, table={[[sub[(i,j)] for j in range(3)] for i in range(3)]}")

print("\n4. Level-0 primes (L = 1): c against s = M")
lev0 = [r for r in rows if r[1] == 1]
n, d = dist(lev0)
print(f"   n={n}, c=0: {d[0]:.3f}, c=1: {d[1]:.3f}, c=2: {d[2]:.3f}")
for N in (3, 9, 27):
    cls = defaultdict(Counter)
    for q, L, M, c, t in lev0:
        cls[M % N][c] += 1
    print(f"   s mod {N}: " + "; ".join(f"{k}:{dict(v)}" for k, v in sorted(cls.items())))

print("\n5. Permutation test: z = (mean shuffled H(c|class) - observed) / sd, 1000 shuffles, seed 1")
import numpy as np
rng = np.random.default_rng(1)
for name, sel in (("q = 1 mod 9", [r for r in rows if r[0] % 9 == 1]),
                  ("q = 4,7 mod 9", [r for r in rows if r[0] % 9 != 1])):
    c = np.array([r[3] for r in sel])
    for N in (9, 27, 81):
        keys = np.array([(r[1] % N) * N + (r[2] % N) for r in sel])
        _, cls = np.unique(keys, return_inverse=True)
        K = cls.max() + 1
        def hcond(cc):
            t = np.bincount(cls * 3 + cc, minlength=3 * K).reshape(K, 3).astype(float)
            nk = t.sum(1)
            with np.errstate(divide="ignore", invalid="ignore"):
                pk = np.where(t > 0, t / nk[:, None], 1.0)
                return float(-(t * np.log2(pk)).sum() / len(cc))
        h0 = hcond(c)
        sims = np.array([hcond(rng.permutation(c)) for _ in range(1000)])
        print(f"   {name:14s} N={N:3d}: H(c|class) = {h0:.4f}, shuffled {sims.mean():.4f} +- {sims.std(ddof=1):.4f}, z = {(sims.mean()-h0)/sims.std(ddof=1):.1f}")
sel = [r for r in rows if r[0] % 9 == 1]
print(f"   q = 1 mod 9: P(c = 2M mod 3) = {sum(1 for r in sel if r[3] == (2*r[2]) % 3)/len(sel):.4f}  (n = {len(sel)})")
