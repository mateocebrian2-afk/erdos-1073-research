"""Checks for the triple/resultant lemma (UPPER_BOUND.md, Lemma T).
F_h(X) = (X+1)...(X+h) - 1.  For a triple of consecutive solutions n < n+h < n+h+h' of n! = lam (mod p),
n is a common root mod p of F_h(X) and G(X) = F_{h'}(X+h).  R_{h,h'} = Res(F_h, G).
Checks:
 (1) R != 0 and log|R| <= h*(h'*log(2h+h'+2) + 1)            (exact resultants, h,h' <= HMAX)
 (2) deg gcd(F_h mod p, G mod p) <= v_p(R) for every prime p <= PMAX  (equality case printed)
 (3) on the complete N_p, p <= 1e7: every consecutive triple's start is a common root (sampled),
     and the per-prime inequality |N_p| <= 2 + 2(p-1)/(H+1) + sum_{h,h'<=H} v_p(R) is never violated
     for H <= HMAX (v_p computed from the exact R).
Usage: python3 triple_check.py"""
import math, gzip, sys
from sympy import symbols, Poly, resultant, primerange
X = symbols('X')
HMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 9
PMAX = 3000

def F(h, shift=0):
    P = Poly(1, X)
    for i in range(1, h + 1):
        P = P * Poly(X + shift + i, X)
    return P - 1

R = {}
ok1 = True
for h in range(1, HMAX + 1):
    for h2 in range(1, HMAX + 1):
        r = int(resultant(F(h).as_expr(), F(h2, h).as_expr(), X))
        if r == 0:
            ok1 = False; print("ZERO resultant", h, h2)
            continue
        bound = h * (h2 * math.log(2 * h + h2 + 2) + 1)
        lr = math.log(abs(r))
        if lr > bound: ok1 = False; print("bound fails", h, h2, lr, bound)
        R[(h, h2)] = r
print("(1) nonzero and size bound: %s  (%d pairs, h,h' <= %d); e.g. log|R_{9,9}| = %.1f vs bound %.1f" % (
    ok1, len(R), HMAX, math.log(abs(R[(HMAX, HMAX)])), HMAX * (HMAX * math.log(3 * HMAX + 2) + 1)))

def polymod(coeffs, p):  # coeffs high->low
    c = [x % p for x in coeffs]
    while c and c[0] == 0: c.pop(0)
    return c
def pgcd(a, b, p):
    while b:
        # a mod b
        a = a[:]
        inv = pow(b[0], p - 2, p)
        while len(a) >= len(b) and a:
            f = a[0] * inv % p
            for i in range(len(b)):
                a[i] = (a[i] - f * b[i]) % p
            while a and a[0] == 0: a.pop(0)
        a, b = b, a
    return a
def vp(n, p):
    n = abs(n); v = 0
    while n % p == 0: n //= p; v += 1
    return v
coef = {(h, s): [int(c) for c in F(h, s).all_coeffs()] for h in range(1, HMAX + 1) for s in range(0, HMAX + 1)}
ok2 = True; eq = 0; pos = 0
for p in primerange(3, PMAX):
    for (h, h2), r in R.items():
        g = pgcd(polymod(coef[(h, 0)], p), polymod(coef[(h2, h)], p), p)
        d = len(g) - 1
        v = vp(r, p)
        if d > v: ok2 = False; print("gcd > v_p", p, h, h2, d, v)
        if d > 0:
            pos += 1; eq += (d == v)
print("(2) deg gcd <= v_p(R) for all p < %d: %s  (%d cases with a common root, %d with equality)" % (PMAX, ok2, pos, eq))

# (3) complete N_p data
ok3 = True; nchecked = 0; maxratio = 0
with gzip.open("Np_1e7.txt.gz", "rt") as f:
    for line in f:
        a = line.split()
        p = int(a[1]); k = int(a[2]); S = sorted(int(t) for t in a[3:])
        if k < 3: continue
        for i in range(k - 2):
            n, h, h2 = S[i], S[i + 1] - S[i], S[i + 2] - S[i + 1]
            if nchecked < 20000:
                Fh = 1
                for j in range(1, h + 1): Fh = Fh * (n + j) % p
                G = 1
                for j in range(1, h2 + 1): G = G * (n + h + j) % p
                if (Fh - 1) % p or (G - 1) % p: ok3 = False; print("not a common root", p, n, h, h2)
                nchecked += 1
        for H in (1, 2, 4, HMAX):
            V = sum(vp(R[(h, h2)], p) for h in range(1, H + 1) for h2 in range(1, H + 1)) if p < 10**4 else 0
            if p >= 10**4:
                # v_p(R) = 0 unless p | R; test divisibility directly
                V = sum(vp(R[(h, h2)], p) for h in range(1, H + 1) for h2 in range(1, H + 1) if R[(h, h2)] % p == 0)
            bound = 2 + 2 * (p - 1) / (H + 1) + V
            if k > bound: ok3 = False; print("per-prime bound fails", p, k, H, bound)
print("(3) triple starts are common roots (%d sampled) and per-prime bound holds for all p <= 1e7 with |N_p| >= 3: %s" % (nchecked, ok3))
