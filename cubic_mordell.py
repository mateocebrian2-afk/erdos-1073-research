"""Proposition C (a Bernoulli-number criterion for the cube root) for the level-0 Jacobi primes q = (27 s^2 + 1)/4 (JACOBI_FAMILY.md).
For such q (always q = 7 mod 27), with chi a cubic character mod q and N_j = #{0<a<q/3 : chi(a) = w^j}:
    ((q-1)/3)! = 1 (mod q)   <=>   N_1 = N_2 (mod 3)   <=>   T := sum_{0<a<q/3} chi(a)  lies in  Z + 3 Z[w].
Checks (1) the criterion against the direct factorial values in jf_12000.txt, and (2) the Dirichlet identity
    T = (sqrt(3)/(2 pi)) tau(chi) L(1, conj(chi) psi),  psi = (./3),
and its Bernoulli form T = -(1/2) conj(chi)(3) B_{1, chi psi}; N(T) = h^-(K) (the unit index Q_K is 1) for the imaginary sextic field K of conductor 3q.
Usage: python3 cubic_mordell.py"""
import cmath, math
from sympy import primitive_root, isprime
rows = [list(map(int, l.split())) for l in open('jf_12000.txt')]
W = cmath.exp(2j * math.pi / 3)
def setup(q):
    g = primitive_root(q); c = pow(g, (q - 1) // 3, q)       # c <-> w
    tab = {1: 0, c: 1, c * c % q: 2}
    chi = lambda a: tab[pow(a, (q - 1) // 3, q)]
    return chi, c
# (1) criterion vs direct values
agree = tot = 0; dist = [0, 0, 0]
for s, q, pp, F, *_ in rows:
    if q > 3_000_000: break
    chi, c = setup(q)
    N = [0, 0, 0]
    for a in range(1, (q - 1) // 3 + 1): N[chi(a)] += 1
    crit = (N[1] - N[2]) % 3 == 0
    tot += 1; agree += (crit == (F == 0)); dist[(N[2] - N[1]) % 3] += 1
print("(1) level-0 primes q <= 3e6: criterion agrees with ((q-1)/3)! = 1 in %d of %d cases; (N2-N1) mod 3 counts %s" % (agree, tot, dist))
# (2) Dirichlet / Bernoulli identity for small level-0 primes
def zw(j): return W ** j
for s, q, pp, F, *_ in rows[:8]:
    chi, c = setup(q)
    T = sum(zw(chi(a)) for a in range(1, (q - 1) // 3 + 1))
    f = 3 * q
    def phi(a):                     # conj(chi) * psi, psi = (a/3)
        if a % 3 == 0 or a % q == 0: return 0
        return zw(-chi(a % q)) * (1 if a % 3 == 1 else -1)
    B = sum(phi(a) * a for a in range(1, f + 1)) / f
    tau = sum(zw(chi(x)) * cmath.exp(2j * math.pi * x / q) for x in range(1, q))
    L = sum(phi(n) / n for n in range(1, 400000))
    rhs = math.sqrt(3) / (2 * math.pi) * tau * L
    Bc = B.conjugate()                                  # B_{1, chi psi}
    pred = -0.5 * zw(-chi(3)) * Bc                      # T = -(1/2) conj(chi)(3) B_{1,chi psi}
    print("  q=%7d  T=%s  -(1/2)conj(chi)(3)B_{1,chi psi}=%s  |diff|=%.1e  |T-Dirichlet|=%.1e  N(T)=%d"
          % (q, f"{T:.4f}", f"{pred:.4f}", abs(T - pred), abs(T - rhs), round(abs(T) ** 2)))
