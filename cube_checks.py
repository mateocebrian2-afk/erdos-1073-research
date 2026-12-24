"""Small checks for CUBE_ROOT.md that are not done by the C programs.

1. a_q(E) = -L for E: y^2 = x^3 + 16 and all primes q = 1 (mod 3), q < 3000
   (point counting).
2. The supplementary laws of cubic reciprocity in the convention of
   CUBE_ROOT.md: for pi = (L + 3M sqrt(-3))/2 = (3k-1) + 3n omega,
       (omega/pi)_3 = omega^{k+n},  ((1-omega)/pi)_3 = omega^{2k},
   for all primes q = 1 (mod 3), q < 2*10^5.
3. The examples of Corollary A1: q = 19, 37 (M = 1, c = 2), q = 4933
   (L = 7, M = 27, c = 0), by direct computation of ((q-1)/3)!.
4. The general form of Proposition C(1), T = (q+2)/3 - conj(chi(m!)) mod 3
   in Z[omega], with T = sum_{0<a<q/3} chi(a), for all q = 1 (mod 3) below 2*10^4.
5. The Stickelberger form of CUBE_ROOT.md section 3: the coefficients
   a_j = sum_x chi(x) binom(x, j), reduced mod pi (where chi(x) = x^m), satisfy
   a_j = 0 for j < 2m and a_{2m} = -1/(2m)! = m!, for all q = 1 (mod 3) below 700.
"""
from sympy import primerange

def rep(q):
    M = 1
    while 27 * M * M < 4 * q:
        r = 4 * q - 27 * M * M
        s = int(round(r ** 0.5))
        if s * s == r:
            return (s if s % 3 == 1 else -s), M
        M += 1
    raise ValueError(q)

def omega_mod(q, L, M):
    s3 = (-L * pow(3 * M % q, q - 2, q)) % q
    return ((s3 - 1) * pow(2, q - 2, q)) % q

def lg(z, w, q):
    return 0 if z == 1 else 1 if z == w else 2 if z == w * w % q else None

# 1
bad = n = 0
for q in primerange(7, 3000):
    if q % 3 != 1:
        continue
    sq = [0] * q
    for y in range(q):
        sq[y * y % q] += 1
    a = q + 1 - (1 + sum(sq[(x ** 3 + 16) % q] for x in range(q)))
    L, M = rep(q)
    n += 1
    bad += (a != -L)
print(f"1. a_q(y^2=x^3+16) = -L: {n} primes q < 3000, failures: {bad}")

# 2
bad1 = bad2 = n = 0
for q in primerange(7, 200000):
    if q % 3 != 1:
        continue
    L, M = rep(q)
    a, b = (L + 3 * M) // 2, 3 * M
    assert a % 3 == 2 and b % 3 == 0 and a * a - a * b + b * b == q
    k, nn = (a + 1) // 3, b // 3
    w = omega_mod(q, L, M)
    m = (q - 1) // 3
    bad1 += lg(pow(w, m, q), w, q) != (k + nn) % 3
    bad2 += lg(pow((1 - w) % q, m, q), w, q) != (2 * k) % 3
    n += 1
print(f"2. supplementary laws: {n} primes q < 2e5, failures: {bad1}, {bad2}")

# 3
for q in (19, 37, 4933):
    L, M = rep(q)
    m = (q - 1) // 3
    f = 1
    for i in range(2, m + 1):
        f = f * i % q
    print(f"3. q={q}: L={L}, M={M}, c={lg(pow(f, m, q), omega_mod(q, L, M), q)}")

# 4: T mod 3 in Z[omega]; write elements as x + y*omega, reduce mod 3
bad = n = 0
for q in primerange(7, 20000):
    if q % 3 != 1:
        continue
    L, M = rep(q)
    w = omega_mod(q, L, M)
    m = (q - 1) // 3
    cnt = [0, 0, 0]
    f = 1
    for a in range(1, m + 1):
        cnt[lg(pow(a, m, q), w, q)] += 1
        f = f * a % q
    # T = n0 + n1 w + n2 w^2 = (n0 - n2) + (n1 - n2) w
    T = ((cnt[0] - cnt[2]) % 3, (cnt[1] - cnt[2]) % 3)
    k = lg(pow(f, m, q), w, q)          # chi(m!) = w^k, conj = w^{-k}
    conj = {0: (1, 0), 1: (0, 1), 2: (-1, -1)}[(-k) % 3]  # w^0 = 1, w^1 = w, w^2 = -1 - w
    rhs = (((q + 2) // 3 - conj[0]) % 3, (-conj[1]) % 3)
    n += 1
    bad += (T != rhs)
print(f"4. T = (q+2)/3 - conj(chi(m!)) mod 3: {n} primes q < 2e4, failures: {bad}")

# 5
from math import comb
bad = n = 0
for q in primerange(7, 700):
    if q % 3 != 1:
        continue
    m = (q - 1) // 3
    f = 1
    for i in range(2, m + 1):
        f = f * i % q
    ok = True
    for j in range(2 * m + 1):
        aj = sum(pow(x, m, q) * (comb(x, j) % q) for x in range(1, q)) % q
        if j < 2 * m and aj != 0:
            ok = False
        if j == 2 * m and aj != f:
            ok = False
    n += 1
    bad += (not ok)
print(f"5. Stickelberger form (a_j = 0 for j < 2m, a_2m = m!): {n} primes q < 700, failures: {bad}")
