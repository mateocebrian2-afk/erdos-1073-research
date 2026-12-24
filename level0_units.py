"""Level-0 primes q = (27 s^2 + 1)/4 and the cyclic cubic field K_q (see LEVEL0_UNITS.md).

For each level-0 prime q, with C_0 = cubes mod q, C_i = g^i C_0, zeta = exp(2 pi i/q):
  eta_i   = sum_{a in C_i} zeta^a           Gauss periods
  theta_i = prod_{a in C_i} (1 - zeta^a)    totally positive, N(theta_i) = q
  pi_i    = 1 + 3 eta_i                     N(pi_i) = L q = q   (level 0: L = 1)
  w_0 = pi_1/pi_0, w_1 = pi_2/pi_1          units (pi_0, pi_1 generate the same ideal)
  eps_0   = 9 eta_0 + 4                     unit, = w_0^-2 w_1^-1
  u = theta_0/pi_0                          unit;  Theorem 1: ((q-1)/3)! = u mod the prime above q.
We solve u = +-w_0^a w_1^b in the logarithmic embedding and check:
  c(q) = 0 (i.e. ((q-1)/3)! = 1 mod q)  <=>  a + b = 0 mod 3.
We also print gamma2 = (1-a-b) + (a-2b) omega, the element with theta_1/theta_0 = +-w_0^gamma2
(Galois-module notation, w_0^omega := w_1); its norm is 4 h_q / [E : <-1, w_0, w_1>].

Usage: python3 level0_units.py SMAX      (all odd s <= SMAX with q prime)
"""
import sys, math
import numpy as np
from sympy import isprime, primitive_root

def factorial_class(q):
    """0 if ((q-1)/3)! = 1 mod q, else 1 (the two nonzero classes are not distinguished)."""
    m = (q - 1) // 3
    f = 1
    for i in range(2, m + 1):
        f = f * i % q
    assert pow(f, 3, q) == 1, "level-0 prime must have m!^3 = 1"
    return 0 if f == 1 else 1

def analyse(s):
    q = (27 * s * s + 1) // 4
    g = primitive_root(q)
    # exponent of each residue -> coset index
    coset = np.zeros(q, dtype=np.int64)
    x = 1
    for e in range(q - 1):
        coset[x] = e % 3
        x = x * g % q
    a = np.arange(1, q)
    cs = coset[1:]
    cosv = np.cos(2 * np.pi * a / q)
    logs = np.log(2 * np.abs(np.sin(np.pi * a / q)))
    eta = np.array([cosv[cs == i].sum() for i in range(3)])
    lth = np.array([logs[cs == i].sum() for i in range(3)])
    pi_ = 1 + 3 * eta
    eps = 9 * eta + 4
    checks = dict(trace=eta.sum(), Ntheta=math.exp(lth.sum()) / q, Npi=float(np.prod(pi_)) / q,
                  Neps=float(np.prod(eps)))
    assert abs(checks['trace'] + 1) < 1e-6 and abs(checks['Ntheta'] - 1) < 1e-6 and abs(checks['Npi'] - 1) < 1e-6
    assert abs(checks['Neps'] - 1) < 1e-2          # eps is large in one embedding: limited precision
    # simplest cubic field: pi_2/pi_0 (or its inverse) is a root of f_m = X^3 - m X^2 - (m+3) X - 1, m = (27 s - 3)/2
    mm = (27 * s - 3) // 2
    rho = [pi_[(2 + k) % 3] / pi_[k] for k in range(3)]
    e1, e2 = sum(rho), rho[0] * rho[1] + rho[1] * rho[2] + rho[2] * rho[0]
    shanks = (abs(e1 - mm) < 1e-3 * mm and abs(e2 + mm + 3) < 1e-3 * mm) or (abs(e1 + mm + 3) < 1e-3 * mm and abs(e2 - mm) < 1e-3 * mm)
    assert shanks, (s, e1, e2)
    lp = np.log(np.abs(pi_))
    # log vector of an element "aligned with label i": (value at embedding k) = label (i+k)
    def vec(arr, i):
        return np.array([arr[(i + k) % 3] for k in range(3)])
    Lu = vec(lth, 0) - vec(lp, 0)
    Lw0 = vec(lp, 1) - vec(lp, 0)
    Lw1 = vec(lp, 2) - vec(lp, 1)
    Le0 = np.log(np.abs(vec(eps, 0)))
    M = np.array([[Lw0[0], Lw1[0]], [Lw0[1], Lw1[1]]])
    ab = np.linalg.solve(M, Lu[:2])
    eab = np.linalg.solve(M, Le0[:2])
    return q, checks, ab, eab

def main(smax):
    rows = []
    for s in range(1, smax + 1, 2):
        q = (27 * s * s + 1) // 4
        if not isprime(q):
            continue
        q, ch, ab, eab = analyse(s)
        a, b = ab
        ai, bi = round(a), round(b)
        integral = abs(a - ai) < 1e-6 and abs(b - bi) < 1e-6
        c = factorial_class(q)
        pred = (ai + bi) % 3 if integral else None
        g2 = (1 - ai - bi, ai - 2 * bi) if integral else None
        normg2 = (g2[0] ** 2 - g2[0] * g2[1] + g2[1] ** 2) if integral else None
        ok = integral and ((c == 0) == (pred == 0))
        rows.append((s, q, c, integral, ai, bi, ok, normg2))
        print(f"s={s:4d} q={q:8d} c={'0' if c == 0 else '≠0'} "
              f"checks: tr={ch['trace']:+.4f} N(theta)/q={ch['Ntheta']:.5f} N(pi)/q={ch['Npi']:+.5f} N(eps)={ch['Neps']:+.5f} "
              f"eps0=w0^{eab[0]:+.3f}w1^{eab[1]:+.3f}  u=w0^{a:+.4f} w1^{b:+.4f}  "
              f"a+b mod 3={pred}  N(gamma2)={normg2}  {'OK' if ok else ('(non-integral)' if not integral else 'FAIL')}",
              flush=True)
    integ = [r for r in rows if r[3]]
    good = [r for r in integ if r[6]]
    print(f"\nSummary: {len(rows)} level-0 primes with s <= {smax}; {len(integ)} with u in <-1,w0,w1> (integral exponents); "
          f"c(q)=0 <=> a+b=0 mod 3 holds for {len(good)}/{len(integ)}; "
          f"c=0 for {sum(1 for r in rows if r[2] == 0)} primes")

if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 101)
