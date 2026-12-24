"""Extended checks of SPIN9.md, written by the adversarial referee of round 6 (REVIEW.md) and kept here.
T1: the counterexample to the first version of Proposition 2 (nu divisible by sigma_8(mu)); T2: kappa constant on classes mod 81;
T3/T4: Proposition 4 for general beta, with primes of degree 1, 2, 6 in c_2, c_8 (including P = sigma_8 P); T5 (added): the corrected Proposition 2,
Phi = kappa * 1[(nu, sigma_8 mu) = 1] * (sigma_5 mu sigma_2 mu^2 / nu)_3, on pairs with common prime factors in their norms."""
import random, sys
sys.path.insert(0, ".")
from spin9_z9 import *
from sympy import isprime

random.seed(12345)

def rnd(sz, base=None, mod=1):
    v = [mod * random.randint(-sz, sz) for _ in range(6)]
    if base is not None:
        v = add(v, base)
    return v

def coprime3(a):
    return sum(a) % 3 != 0

# ---------- sanity: equivariance and reciprocity of the 9th power symbol ----------
ok = n = 0
while n < 40:
    x, y = rnd(3, const(1), 27), rnd(3, const(1), 27)
    if abs(norm(x)) < 2 or abs(norm(y)) < 2: continue
    fx, fy = factor_ideal(x), factor_ideal(y)
    a, b = sym9_ideal(x, fy), sym9_ideal(y, fx)
    if a is None or b is None: continue
    n += 1; ok += (a == b)
print("sanity reciprocity (x,y = 1 mod 27): %d/%d" % (ok, n))

ok = n = 0
while n < 40:
    x, y = rnd(3), rnd(3)
    if not (coprime3(x) and coprime3(y)) or abs(norm(y)) < 2: continue
    c = random.choice([2, 4, 5, 7, 8])
    fy = factor_ideal(y); fcy = factor_ideal(sig(y, c))
    a, b = sym9_ideal(x, fy), sym9_ideal(sig(x, c), fcy)
    if a is None: continue
    n += 1; ok += ((c * a - b) % 9 == 0)
print("sanity equivariance: %d/%d" % (ok, n))

# degrees of primes seen
degs = {}
for p in [2, 5, 7, 11, 13, 17, 19, 37, 53, 71, 73]:
    degs[p] = [P[2] for P in primes_above(p)]
print("prime degrees:", degs)

# ---------- T1: counterexample to Prop 2 when (nu, sigma_8 mu) != 1 ----------
print("\nT1: Prop 2 with nu divisible by sigma_8(mu)")
cnt = 0
tries = 0
while cnt < 5 and tries < 20000:
    tries += 1
    mu = rnd(1, const(1), 27)
    nmu = abs(norm(mu))
    if not isprime(nmu): continue
    nu1 = rnd(1, const(1), 27)
    if abs(norm(nu1)) < 2: continue
    nu = mul(sig(mu, 8), nu1)            # nu = 1 mod 27, coprime to mu (mu has prime norm, split)
    fmu, fnu = factor_ideal(mu), factor_ideal(nu)
    if set(P[1].__repr__() + str(P[0]) for P, _ in fmu) & set(P[1].__repr__() + str(P[0]) for P, _ in fnu):
        continue
    if any(P[0] in [Q[0] for Q, _ in factor_ideal(nu1)] for P, _ in fmu):
        continue
    smn = spin(mul(mu, nu), fmu + fnu)
    sm, sn = spin(mu, fmu), spin(nu, fnu)
    g = mul(sig(mu, 5), mul(sig(mu, 2), sig(mu, 2)))
    k = sym9_ideal(g, fnu)
    print("  N(mu)=%d N(nu)=%d : [mu nu]=%s  [mu]=%s [nu]=%s  (s5mu s2mu^2/nu)_9^3 exponent=%s" %
          (nmu, abs(norm(nu)), smn, sm, sn, None if k is None else (3 * k) % 9))
    cnt += 1

# ---------- T2: kappa depends only on mu, nu mod 81 (general classes) ----------
print("\nT2: Prop 2, kappa constant on classes mod 81 (gcd(N mu, N nu)=1)")
def kappa_exp(mu, nu):
    fmu, fnu = factor_ideal(mu), factor_ideal(nu)
    smn = spin(mul(mu, nu), fmu + fnu)
    sm, sn = spin(mu, fmu), spin(nu, fnu)
    g = mul(sig(mu, 5), mul(sig(mu, 2), sig(mu, 2)))
    k = sym9_ideal(g, fnu)
    if None in (smn, sm, sn, k): return None
    return (smn - sm - sn - 3 * k) % 9

from math import gcd
allok = True
for trial in range(6):
    while True:
        mu0, nu0 = rnd(40), rnd(40)
        if coprime3(mu0) and coprime3(nu0): break
    for mod in (81, 27):
        vals = set(); m = 0; t = 0
        while m < 12 and t < 500:
            t += 1
            mu, nu = rnd(1, mu0, mod), rnd(1, nu0, mod)
            a, b = abs(norm(mu)), abs(norm(nu))
            if a < 2 or b < 2 or gcd(a, b) != 1: continue
            e = kappa_exp(mu, nu)
            if e is None: continue
            vals.add(e); m += 1
        print("  class %d, perturb mod %d: %d pairs, kappa exponents %s" % (trial, mod, m, sorted(vals)))
        if mod == 81 and len(vals) > 1: allok = False
print("  T2 mod-81 constancy:", allok)

# ---------- T3: Prop 4 with general beta, all prime degrees ----------
print("\nT3: Prop 4, [g]/(g/c2)_3^2 constant for a in a fixed class mod 81; general beta")
def c_ideal(beta, c):
    x = sub(sig(beta, c), beta)
    return factor_ideal(x, skip3=True)

def prop4_ratio(a, beta, fc2, fc5, fc8):
    g = add(const(a), beta)
    if not coprime3(g) or abs(norm(g)) < 2: return 'skip'
    fg = factor_ideal(g)
    s = spin(g, fg)
    t = sym9_ideal(g, fc2)
    t5 = sym9_ideal(g, fc5); t8 = sym9_ideal(g, fc8)
    if t is None or t5 is None or t8 is None:
        return ('vanish', s)     # Prop 4 predicts s is None
    if s is None:
        return ('BAD', None)
    return ('ok', (s - 6 * t) % 9)

degs_seen = set()
for trial in range(8):
    while True:
        beta = [0] + [random.randint(-6, 6) for _ in range(5)]
        if sub(sig(beta, 8), beta) != [0]*6 and any(beta): break
    fc2, fc5, fc8 = c_ideal(beta, 2), c_ideal(beta, 5), c_ideal(beta, 8)
    for P, v in fc2 + fc8: degs_seen.add(P[2])
    info = "deg(c2)=%s deg(c8)=%s" % (sorted(P[2] for P, _ in fc2), sorted(P[2] for P, _ in fc8))
    a0 = random.choice([x for x in range(81) if (x + sum(beta)) % 3 != 0])
    vals = set(); m = 0; van = 0; bad = 0
    for k in range(-25, 25):
        r = prop4_ratio(a0 + 81 * k, beta, fc2, fc5, fc8)
        if r == 'skip': continue
        if r[0] == 'ok': vals.add(r[1]); m += 1
        elif r[0] == 'vanish': van += 1; bad += (r[1] is not None)
        else: bad += 1
    # also: classes mod 27 only
    vals27 = set()
    for k in range(-25, 25):
        r = prop4_ratio(a0 + 27 * k, beta, fc2, fc5, fc8)
        if r != 'skip' and r[0] == 'ok': vals27.add(r[1])
    print("  beta=%s %s: a=%d mod 81: %d values, ratios %s; vanishing %d (violations %d); mod 27 ratios %s"
          % (beta, info, a0, m, sorted(vals), van, bad, sorted(vals27)))
print("  prime degrees occurring in c2/c8:", sorted(degs_seen))

# ---------- T4: kappa' = 1 whenever g = 1 mod 27, for arbitrary beta = 0 mod 27? and beta general with a chosen so g=1 mod 27 ----------
print("\nT4: Prop 4 with gamma = 1 mod 27 (beta = 0 mod 27 required for that)")
for trial in range(4):
    while True:
        beta = [0] + [27 * random.randint(-2, 2) for _ in range(5)]
        if sub(sig(beta, 8), beta) != [0]*6 and any(beta): break
    fc2, fc5, fc8 = c_ideal(beta, 2), c_ideal(beta, 5), c_ideal(beta, 8)
    vals = set(); m = 0
    for k in range(-15, 15):
        r = prop4_ratio(1 + 27 * k, beta, fc2, fc5, fc8)
        if r != 'skip' and r[0] == 'ok': vals.add(r[1]); m += 1
    print("  beta=%s: %d values, ratios %s, deg(c2)=%s" % (beta, m, sorted(vals), sorted(P[2] for P, _ in fc2)))

# ---------- T5 (added after round 6): the corrected Proposition 2 ----------
# Phi(mu, nu) = kappa * 1[(nu, sigma_8 mu) = 1] * (sigma_5 mu sigma_2 mu^2 / nu)_3, with kappa = 1 for mu, nu = 1 mod 27.
print("\nT5: corrected Prop 2 (indicator of (nu, sigma_8 mu) = 1), mu, nu = 1 mod 27, norms allowed to share primes")
def ideal_set(f):
    return set((P[0], repr(P[1])) for P, _ in f)
ok = n = n_shared = n_s8 = 0
tries = 0
while n < 80 and tries < 20000:
    tries += 1
    mu = rnd(1, const(1), 27)
    if abs(norm(mu)) < 2: continue
    if random.random() < 0.5:
        nu = mul(sig(mu, random.choice([2, 5, 8])), rnd(1, const(1), 27))   # force a common prime with a conjugate of mu
    else:
        nu = rnd(1, const(1), 27)
    if abs(norm(nu)) < 2: continue
    try:
        fmu, fnu = factor_ideal(mu), factor_ideal(nu)
    except ValueError:
        continue
    if ideal_set(fmu) & ideal_set(fnu):
        continue                                     # Prop 2 is stated for any mu, nu; we keep (mu, nu) = 1 so [mu nu] factors cleanly
    smn = spin(mul(mu, nu), fmu + fnu)
    sm, sn = spin(mu, fmu), spin(nu, fnu)
    f8 = factor_ideal(sig(mu, 8))
    coprime8 = not (ideal_set(f8) & ideal_set(fnu))
    g = mul(sig(mu, 5), mul(sig(mu, 2), sig(mu, 2)))
    k = sym9_ideal(g, fnu)
    pred_zero = (not coprime8) or (k is None) or sm is None or sn is None
    if pred_zero:
        good = (smn is None)
    else:
        good = (smn is not None) and ((smn - sm - sn - 3 * k) % 9 == 0)
    n += 1; ok += good
    n_shared += (gcd(abs(norm(mu)), abs(norm(nu))) > 1); n_s8 += (not coprime8)
print("  T5: %d/%d pairs agree (%d with gcd(N mu, N nu) > 1, %d with (nu, sigma_8 mu) != 1)" % (ok, n, n_shared, n_s8))
