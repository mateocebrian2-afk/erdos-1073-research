"""Numerical checks of the algebra in SPIN9.md (the spin over M = Q(zeta_9)).

Elements of Z[zeta_9] are integer vectors of length 6 in the basis
1, z, ..., z^5 (z = zeta_9, z^6 = -z^3 - 1).  sigma_c : z -> z^c.
K = Q(omega), omega = z^3; H = Gal(M/K) = {1, s4, s7}; s8 = complex conjugation.

For an ideal a = (g) coprime to 3 whose norm is squarefree (so every prime
factor is a degree-1 prime P = (p, z - r), p = 1 mod 9), we compute
    [a] = (s8(alpha) / a)_9,   alpha = primary generator of N_{M/K}(a) in Z[omega],
as an exponent of z in Z/9, and check:

 (A) for degree-1 primes P above q: [P] = omega^{-c(q)}, where c(q) is the cube
     class of ((q-1)/3)! computed from the factorial (normalised by pi primary);
 (B) twisted multiplicativity and reciprocity: for mu, nu = 1 (mod 27),
     [mu nu] = [mu] [nu] (s5(mu) s2(mu)^2 / nu)_3;
 (C) the type I reduction: for g = a + beta (a in Z, beta in the span of
     z, ..., z^5), with beta = 0 and a = 1 (mod 27),
     [g] = ((g) / c2)_3^2 * const(beta), where c2 is the part of
     s2(beta) - beta prime to 3, and const(beta) does not depend on a.
"""
import random
from sympy import factorint, isprime

def mul(a, b):
    c = [0] * 11
    for i in range(6):
        if a[i]:
            for j in range(6):
                c[i + j] += a[i] * b[j]
    for k in range(10, 5, -1):          # z^6 = -z^3 - 1
        c[k - 3] -= c[k]; c[k - 6] -= c[k]; c[k] = 0
    return c[:6]

def sig(a, c):
    out = [0] * 6
    for i in range(6):
        if a[i]:
            e = (i * c) % 9
            if e < 6:
                out[e] += a[i]
            else:                        # z^e = -z^{e-3} - z^{e-6} ... use z^6 = -z^3-1, z^7 = -z^4-z, z^8 = -z^5-z^2
                out[e - 3] -= a[i]; out[e - 6] -= a[i]
    return out

def norm_MK(a):
    return mul(mul(a, sig(a, 4)), sig(a, 7))

def norm(a):
    n = a
    for c in (2, 4, 5, 7, 8):
        n = mul(n, sig(a, c))
    assert all(x == 0 for x in n[1:]), n
    return n[0]

def ev(a, r, p):
    return sum(a[i] * pow(r, i, p) for i in range(6)) % p

_roots = {}
def roots9(p):
    if p not in _roots:
        g = 2
        while True:                      # find an element of order 9
            x = pow(g, (p - 1) // 9, p)
            if pow(x, 3, p) != 1:
                break
            g += 1
        _roots[p] = (x, [pow(x, k, p) for k in (1, 2, 4, 5, 7, 8)])
    return _roots[p]

def sym9(x, p, r):
    """exponent k with (x / (p, z - r))_9 = z^k, z = r mod p; None if P | x."""
    v = ev(x, r, p)
    if v == 0:
        return None
    t = pow(v, (p - 1) // 9, p)
    rk = 1
    for k in range(9):
        if rk == t:
            return k
        rk = rk * r % p
    raise ValueError

def prime_ideals(g, skip3=False):
    """list of (p, r) for the prime ideals dividing (g); requires the norm to be squarefree
    and prime to 3 (with skip3=True: the prime above 3 is ignored, and the rest must be squarefree)."""
    n = abs(norm(g))
    f = factorint(n)
    out = []
    for p, e in f.items():
        if p == 3 and skip3:
            continue
        if e != 1 or p == 3:
            return None
        assert p % 9 == 1
        _, rs = roots9(p)
        hits = [r for r in rs if ev(g, r, p) == 0]
        assert len(hits) == 1, (p, hits)
        out.append((p, hits[0]))
    return out

def primary(alpha):
    """alpha in Z[omega] as vector with only z^0, z^3 parts; return the associate = 2 mod 3."""
    x, y = alpha[0], alpha[3]              # x + y*omega
    units = [(1, 0), (0, 1), (-1, -1)]     # 1, omega, omega^2 = -1 - omega
    for s in (1, -1):
        for (u0, u1) in units:
            # (x + y w)(u0 + u1 w) = x u0 + (x u1 + y u0) w + y u1 w^2 ; w^2 = -1 - w
            a0 = x * u0 - y * u1
            a1 = x * u1 + y * u0 - y * u1
            a0, a1 = s * a0, s * a1
            if a0 % 3 == 2 and a1 % 3 == 0:
                v = [0] * 6; v[0] = a0; v[3] = a1
                return v
    raise ValueError(alpha)

def spin(g, primes=None):
    if primes is None:
        primes = prime_ideals(g)
    alpha = primary(norm_MK(g))
    sa = sig(alpha, 8)
    tot = 0
    for p, r in primes:
        k = sym9(sa, p, r)
        if k is None:
            return None
        tot += k
    return tot % 9

def sym3_ideal(x, primes):
    tot = 0
    for p, r in primes:
        k = sym9(x, p, r)
        if k is None:
            return None
        tot += 3 * k
    return tot % 9                          # exponent of z, a multiple of 3

random.seed(7)

# (A) degree-1 primes: [P] = omega^{-c(q)}  (omega = z^3, so exponent -3c mod 9)
def cube_class(q):
    M = 1
    while True:
        r2 = 4 * q - 27 * M * M
        s = int(round(r2 ** 0.5))
        if s * s == r2:
            L = s if s % 3 == 1 else -s
            break
        M += 1
    m = (q - 1) // 3
    f = 1
    for i in range(2, m + 1):
        f = f * i % q
    s3 = (-L * pow(3 * M % q, q - 2, q)) % q
    w = ((s3 - 1) * pow(2, q - 2, q)) % q
    z = pow(f, m, q)
    return L, M, (0 if z == 1 else 1 if z == w else 2)

okA = nA = 0
tested_q = set()
tested_ideals = set()
for trial in range(4000):
    g = [random.randint(-3, 3) for _ in range(6)]
    if not any(g):
        continue
    n = abs(norm(g))
    if n < 20 or not isprime(n) or n % 9 != 1 or n > 3000:
        continue
    q = n
    alpha = primary(norm_MK(g))           # = pi or pi-bar (primary, norm q)
    L, M, c = cube_class(q)
    # alpha = a0 + a1 omega; pi = (L + 3M sqrt(-3))/2 = (L+3M)/2 + 3M omega
    if (alpha[0], alpha[3]) == ((L + 3 * M) // 2, 3 * M):
        pred = (-3 * c) % 9
    elif (alpha[0], alpha[3]) == ((L - 3 * M) // 2, -3 * M):
        pred = (3 * c) % 9                 # conjugate prime: c -> -c
    else:
        raise ValueError((q, alpha, L, M))
    s = spin(g)
    nA += 1; okA += (s == pred); tested_q.add(q)
    # the prime ideal (g) = (q, zeta - r): r is the root of x^6+x^3+1 mod q at which g vanishes
    r = [r for r in range(2, q) if (r**6 + r**3 + 1) % q == 0 and sum(gi * pow(r, i, q) for i, gi in enumerate(g)) % q == 0]
    tested_ideals.add((q, r[0]))
print(f"(A) degree-1 primes: {okA}/{nA} agree with omega^(-c(q)); {len(tested_ideals)} distinct prime ideals above {len(tested_q)} distinct q")

# (B) twisted multiplicativity with mu, nu = 1 mod 27
def rand_1mod27(sz):
    v = [27 * random.randint(-sz, sz) for _ in range(6)]
    v[0] += 1
    return v

okB = nB = 0
while nB < 60:
    mu, nu = rand_1mod27(1), rand_1mod27(1)
    pm, pn = prime_ideals(mu), prime_ideals(nu)
    if pm is None or pn is None or set(p for p, _ in pm) & set(p for p, _ in pn):
        continue
    smn = spin(mul(mu, nu), pm + pn); sm = spin(mu, pm); sn = spin(nu, pn)
    if None in (smn, sm, sn):
        continue
    g = mul(sig(mu, 5), mul(sig(mu, 2), sig(mu, 2)))
    gam = sym3_ideal(g, pn)
    if gam is None:
        continue
    nB += 1
    okB += ((sm + sn + gam - smn) % 9 == 0)
print(f"(B) [mu nu] = [mu][nu](s5 mu s2 mu^2 / nu)_3 for mu, nu = 1 mod 27: {okB}/{nB}")

# (C) type I reduction: beta = 0 mod 27 (no z^0 part), a = 1 mod 27
okC = nC = 0; nbeta = 0
while nbeta < 12:
    beta = [0] + [27 * random.randint(-1, 1) for _ in range(5)]
    if sum(1 for x in beta if x) < 2:
        continue
    if not any(beta):
        continue
    c2 = [x - y for x, y in zip(sig(beta, 2), beta)]
    pc = prime_ideals(c2, skip3=True)       # prime ideals of the part of c2 prime to 3
    if pc is None:
        continue
    ratios = set(); cnt = 0
    for a in range(1 - 27 * 40, 27 * 40, 27):
        g = beta[:]; g[0] += a
        pg = prime_ideals(g)
        if pg is None or set(p for p, _ in pg) & set(p for p, _ in pc):
            continue
        s = spin(g, pg)
        t = sym3_ideal(g, pc)
        if s is None or t is None:
            continue
        ratios.add((s - 2 * t) % 9); cnt += 1
    if cnt >= 5:
        nbeta += 1; nC += cnt
        okC += (len(ratios) == 1) * cnt
        print(f"    beta={beta}: {cnt} values of a, distinct ratios [g]/((g)/c2)_3^2: {sorted(ratios)}")
print(f"(C) type I reduction: ratio constant in a for {okC}/{nC} pairs (12 values of beta)")
