"""Is the cube root F_q = ((q-1)/3)! mod q (q = (27s^2+1)/4, level-0 Jacobi primes) a product of cubic
residue symbols (beta/pi)_3 of fixed elements beta of Z[w], w = exp(2 pi i/3)?  Here pi = (1+3s sqrt(-3))/2
is a prime above q, so in F_q: sqrt(-3) -> -1/(3s) and w -> w0 = (-1 - 1/(3s))/2.  All values are written
as exponents k with value = w0^k.  We solve F = c + sum_beta e_beta * chi_beta over F_3 and report whether
the system is consistent (a Chebotarev-type rule) or not.
Usage: python3 cubic_symbol_test.py jf_12000.txt"""
import sys
from math import gcd
rows = [list(map(int, l.split())) for l in open(sys.argv[1])]
# small primes of Z[w] (one generator per prime ideal, up to units): beta = u + v w with norm u^2-uv+v^2 prime
def norm(u, v): return u*u - u*v + v*v
def isprime(n): return n > 1 and all(n % d for d in range(2, int(n**.5)+1))
betas, seen = [], set()
for u in range(-12, 13):
    for v in range(-12, 13):
        N = norm(u, v)
        if N < 2 or N > 200 or not isprime(N): continue
        # canonical representative of the ideal (u+vw)*units: pick lexicographically smallest of the 6 associates
        assoc = []; a, b = u, v
        for _ in range(6):
            assoc.append((a, b)); a, b = -b, a - b   # multiply by w: (a+bw)w = -b + (a-b)w
            assoc.append((-a, -b))
        key = min(assoc)
        if key in seen: continue
        seen.add(key); betas.append((key, N))
betas.sort(key=lambda t: t[1])
feats_names = ['const', 'w'] + ['(%d%+dw)/N%d' % (k[0], k[1], N) for k, N in betas]
X, Y = [], []
for s, q, pprime, F, *_ in rows:
    m = (q - 1) // 3
    i3s = pow(3 * s % q, q - 2, q)
    w0 = (q - 1 - i3s) * pow(2, q - 2, q) % q          # image of w  (= w_- in jacobi_family.c)
    logt = {1: 0, w0: 1, w0 * w0 % q: 2}
    # F class in jacobi_family.c: 0 -> 1, 1 -> w_+ = w0^2, 2 -> w_- = w0
    Fexp = {0: 0, 1: 2, 2: 1}[F]
    row = [1, logt[pow(w0, m, q)]]
    ok = True
    for (u, v), N in betas:
        val = (u + v * w0) % q
        if val == 0: ok = False; break
        row.append(logt[pow(val, m, q)])
    if not ok: continue
    X.append(row); Y.append(Fexp)
def solve_F3(X, Y):
    A = [r[:] + [y] for r, y in zip(X, Y)]; ncol = len(X[0]); rank = 0
    for col in range(ncol):
        pr = next((i for i in range(rank, len(A)) if A[i][col] % 3), None)
        if pr is None: continue
        A[rank], A[pr] = A[pr], A[rank]
        inv = 1 if A[rank][col] % 3 == 1 else 2
        A[rank] = [(x * inv) % 3 for x in A[rank]]
        for i in range(len(A)):
            if i != rank and A[i][col] % 3:
                fct = A[i][col]; A[i] = [(x - fct * y) % 3 for x, y in zip(A[i], A[rank])]
        rank += 1
    incons = sum(1 for r in A[rank:] if r[-1] % 3)
    return rank, incons
rank, incons = solve_F3(X, Y)
print("level-0 primes used:", len(X), " features:", len(feats_names), "(const, w, and %d primes of Z[w] of norm <= 200)" % len(betas))
print("rank", rank, " inconsistent equations:", incons, " ->", "a Chebotarev-type rule EXISTS with these symbols" if incons == 0 else "no rule of this form")
# best single symbol agreement
best = []
for j in range(1, len(feats_names)):
    for k in (1, 2):
        for c in (0, 1, 2):
            agree = sum(1 for r, y in zip(X, Y) if (c + k * r[j]) % 3 == y)
            best.append((agree, feats_names[j], k, c))
best.sort(reverse=True)
print("best single-symbol fits:", best[:4], "of", len(X))
