"""Exact check of Theorem 1 of LEVEL0_UNITS.md for every prime q = 1 mod 3 up to QMAX:

    ((q-1)/3)!  =  theta_0 / (1 + 3 eta_0)   modulo the prime of Q(zeta_q) above q,

where theta_0 = prod_{a cube} (1 - zeta^a) and eta_0 = sum_{a cube} zeta^a.

Method (independent of the proof): Z[zeta]/(lambda^(m+1)) = F_q[t]/(t^(m+1)) with zeta = 1 - t,
lambda = 1 - zeta = t.  We expand 1 + 3 eta_0 = 1 + 3 sum_{a in C0} (1-t)^a by brute force,
check that its coefficients of t^0..t^(m-1) vanish mod q, read off the coefficient of t^m,
and compare (prod_{a in C0} a) / [t^m](1 + 3 eta_0) with m! mod q.
(theta_0 = t^m * prod_{a in C0} a * (1 + O(t)), since 1-(1-t)^a = a t (1 + O(t)).)
Also checks Gauss's period equation (1+3eta)^3 = q (3(1+3eta) + L) numerically.
"""
import sys, math
import numpy as np
from sympy import primerange

def LM(q):
    for M in range(1, int(math.isqrt(4 * q // 27)) + 2):
        r = 4 * q - 27 * M * M
        if r < 0:
            break
        s = math.isqrt(r)
        if s * s == r:
            return (s if s % 3 == 1 else -s), M
    raise ValueError(q)

def check(q):
    m = (q - 1) // 3
    C0 = np.array(sorted({pow(x, 3, q) for x in range(1, q)}), dtype=np.int64)
    assert len(C0) == m
    # coefficients c_k = sum_{a in C0} (-1)^k binom(a, k) mod q, k = 0..m
    v = np.ones(m, dtype=np.int64)          # binom(a, 0)
    coeffs = [int(v.sum() % q)]
    for k in range(1, m + 1):
        v = v * ((C0 - k + 1) % q) % q * pow(k, q - 2, q) % q
        coeffs.append(int(((-1) ** k * v.sum()) % q))
    P = [(3 * c) % q for c in coeffs]
    P[0] = (1 + 3 * coeffs[0]) % q
    low_ok = all(x == 0 for x in P[:m])
    lead = P[m]
    prod_a = 1
    for a in C0:
        prod_a = prod_a * int(a) % q
    resid = prod_a * pow(lead, q - 2, q) % q if lead else None
    f = 1
    for i in range(2, m + 1):
        f = f * i % q
    # Gauss period equation, numerically
    L, M = LM(q)
    eta0 = sum(math.cos(2 * math.pi * int(a) / q) for a in C0)
    z = 1 + 3 * eta0
    gauss_ok = abs(z ** 3 - 3 * q * z - q * L) < 1e-6 * q ** 1.5
    return low_ok, lead != 0, resid == f, gauss_ok

def main(qmax):
    n = bad = 0
    for q in primerange(7, qmax + 1):
        if q % 3 != 1:
            continue
        low_ok, lead_ok, eq_ok, gauss_ok = check(q)
        n += 1
        if not (low_ok and lead_ok and eq_ok and gauss_ok):
            bad += 1
            print("FAIL", q, low_ok, lead_ok, eq_ok, gauss_ok)
    print(f"Theorem 1 (m! = theta_0/(1+3 eta_0) mod the prime above q) and Gauss's period equation: "
          f"checked for all {n} primes q = 1 mod 3, 7 <= q <= {qmax}; failures: {bad}")

if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 3000)
