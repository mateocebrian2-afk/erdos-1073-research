"""Independent arithmetic in Z[zeta_9] with residue symbols at primes of ANY degree.
Elements: int vectors length 6 in basis 1, z, ..., z^5, z^6 = -z^3 - 1.
"""
from sympy import factorint
from sympy.polys.domains import ZZ
from sympy.polys.galoistools import gf_factor_sqf, gf_pow_mod, gf_rem, gf_from_int_poly, gf_mul

PHI9 = [1, 0, 0, 1, 0, 0, 1]  # high -> low : t^6 + t^3 + 1

def mul(a, b):
    c = [0] * 11
    for i in range(6):
        if a[i]:
            for j in range(6):
                c[i + j] += a[i] * b[j]
    for k in range(10, 5, -1):
        c[k - 3] -= c[k]; c[k - 6] -= c[k]; c[k] = 0
    return c[:6]

def add(a, b): return [x + y for x, y in zip(a, b)]
def sub(a, b): return [x - y for x, y in zip(a, b)]
def scal(k, a): return [k * x for x in a]
def const(n): return [n, 0, 0, 0, 0, 0]

def zpow(e):
    """z^e as vector"""
    e %= 9
    v = [0] * 6
    if e < 6:
        v[e] = 1
    else:
        v[e - 3] -= 1; v[e - 6] -= 1
    return v

def sig(a, c):
    out = [0] * 6
    for i in range(6):
        if a[i]:
            out = add(out, scal(a[i], zpow(i * c)))
    return out

def norm_MK(a):  # H = {1,4,7}
    return mul(mul(a, sig(a, 4)), sig(a, 7))

def norm(a):
    n = a
    for c in (2, 4, 5, 7, 8):
        n = mul(n, sig(a, c))
    assert all(x == 0 for x in n[1:]), n
    return n[0]

def divexact(a, n):
    assert all(x % n == 0 for x in a)
    return [x // n for x in a]

def primary(alpha):
    x, y = alpha[0], alpha[3]
    assert alpha[1] == alpha[2] == alpha[4] == alpha[5] == 0, alpha
    for s in (1, -1):
        for (u0, u1) in [(1, 0), (0, 1), (-1, -1)]:
            a0 = x * u0 - y * u1
            a1 = x * u1 + y * u0 - y * u1
            a0, a1 = s * a0, s * a1
            if a0 % 3 == 2 and a1 % 3 == 0:
                v = [0] * 6; v[0] = a0; v[3] = a1
                return v
    raise ValueError(alpha)

_pf = {}
def primes_above(p):
    """list of (p, g, f, h): g irreducible factor of Phi9 mod p (high->low), h = Phi9/g lifted (as vector)."""
    assert p != 3
    if p in _pf:
        return _pf[p]
    lc, facs = gf_factor_sqf(gf_from_int_poly(PHI9, p), p, ZZ)
    out = []
    for g in facs:
        # h = Phi9 / g mod p
        from sympy.polys.galoistools import gf_quo
        h = gf_quo(gf_from_int_poly(PHI9, p), g, p, ZZ)
        hv = [0] * 6
        for i, cf in enumerate(reversed(h)):
            hv = add(hv, scal(int(cf), zpow(i)))
        out.append((p, g, len(g) - 1, hv))
    _pf[p] = out
    return out

def vec_to_gf(a, p):
    # vector -> poly high->low mod p (degree <= 5)
    return gf_from_int_poly(list(reversed([x % p for x in a])), p)

def in_prime(a, P):
    p, g, f, h = P
    return gf_rem(vec_to_gf(a, p), g, p, ZZ) == []

def val(a, P):
    if not any(a):
        raise ValueError
    p, g, f, h = P
    v = 0
    while in_prime(a, P):
        a = divexact(mul(a, h), p)
        v += 1
    return v

def sym9_prime(x, P):
    """exponent k with (x/P)_9 = z^k, or None if P | x"""
    p, g, f, h = P
    xr = gf_rem(vec_to_gf(x, p), g, p, ZZ)
    if xr == []:
        return None
    e = (p ** f - 1) // 9
    t = gf_pow_mod(xr, e, g, p, ZZ)
    zr = gf_rem(vec_to_gf(zpow(1), p), g, p, ZZ)
    cur = [1]
    for k in range(9):
        if cur == t:
            return k
        cur = gf_rem(gf_mul(cur, zr, p, ZZ), g, p, ZZ)
    raise ValueError("not a 9th root of unity")

def factor_ideal(a, skip3=False):
    """list of (P, v) for the prime ideals dividing (a); if skip3, ignore lambda."""
    n = abs(norm(a))
    out = []
    for p, e in factorint(n).items():
        if p == 3:
            if skip3:
                continue
            raise ValueError("divisible by lambda")
        for P in primes_above(p):
            v = val(a, P)
            if v:
                out.append((P, v))
    return out

def sym9_ideal(x, fac):
    tot = 0
    for P, v in fac:
        k = sym9_prime(x, P)
        if k is None:
            return None
        tot += k * v
    return tot % 9

def spin(g, fac=None):
    if fac is None:
        fac = factor_ideal(g)
    alpha = primary(norm_MK(g))
    return sym9_ideal(sig(alpha, 8), fac)

def lam_val(a):
    """v_lambda(a), lambda = 1 - z"""
    lam = [1, -1, 0, 0, 0, 0]
    # inverse direction: a in lambda iff sum of coeffs evaluated at z=1 ... use: a mod lambda = a(1) mod 3
    v = 0
    while True:
        if sum(a) % 3 != 0:
            return v
        # divide by lambda: a / (1-z).  Solve via multiplying by N(lambda)/lambda / 3
        # N(lambda) = 3 ; prod_{c != 1} (1 - z^c) = 3 / (1 - z)
        co = [1, 0, 0, 0, 0, 0]
        for c in (2, 4, 5, 7, 8):
            co = mul(co, sub(const(1), zpow(c)))
        a = divexact(mul(a, co), 3)
        v += 1
