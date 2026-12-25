"""Finite checks for THREE_FACTORS.md. Python 3.10+, no dependencies."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from math import comb, factorial, isqrt, log, prod


def smallest_factors(x):
    spf = list(range(x))
    for p in range(2, isqrt(x - 1) + 1):
        if spf[p] == p:
            for j in range(p * p, x, p):
                if spf[j] == j:
                    spf[j] = p
    return spf


def factors(u, spf):
    while u > 1:
        yield spf[u]
        u //= spf[u]


def enumerate_a(x):
    # Every composite u < x has a prime p <= sqrt(x-1) as least factor.
    spf = smallest_factors(x)
    found = {}
    for p in range(2, isqrt(x - 1) + 1):
        if spf[p] != p:
            continue
        f = 1
        for n in range(1, p):
            f = f * n % p
            if f != p - 1:
                continue
            row = factorial(n) + 1
            for t in range(p, (x - 1) // p + 1):
                if spf[t] >= p and row % (p * t) == 0:
                    found[p * t] = tuple(factors(p * t, spf))
    return found


def check_graph(found):
    pairs = {u for u, f in found.items() if len(f) == 2}
    neighbors = defaultdict(set)
    for u in pairs:
        p, q = found[u]
        neighbors[p].add(q)
        neighbors[q].add(p)
    for u, f in found.items():
        assert prod(f) == u
        assert all(p * q in pairs for p, q in combinations(f, 2))
        j = 3 if len(f) % 2 else 0
        if j:
            assert prod(f[:3]) in found
        assert all(f[i] * f[i + 1] in pairs for i in range(j, len(f), 2))
    # sigma = 2 makes the matrix entries rational. Include diagonal loops.
    b = sum(Fraction(1, u**2) for u in pairs)
    tri = sum(Fraction(1, u**2) for u, f in found.items() if len(f) == 3)
    tr2 = sum(Fraction(1, (p*q)**2) for p in neighbors for q in neighbors[p])
    tr3 = sum(Fraction(1, (p*q*r)**2) for p in neighbors for q in neighbors[p]
              for r in neighbors[p] & neighbors[q])
    assert tri <= tr3 and tr3**2 <= tr2**3 and tr2 <= 2*b
    euler = prod(Fraction(u*u, u*u-1) for u in pairs)
    assert 1 + sum(Fraction(1, u*u) for u in found) <= (1 + tr3)*euler
    print("weighted triangles and multiset product at sigma=2: OK")


def selected_rows():
    # Exhaust all nonempty subsets and block lengths, including isolated rows.
    n_max = 12
    cases = 0
    for q in (8, 16, 32, 64):
        spf = smallest_factors(2*q)
        primes = [p for p in range(q, 2*q) if spf[p] == p]
        rows = {n: {p for p in primes if (factorial(n)+1) % p == 0}
                for n in range(1, n_max+1)}
        for n, m in combinations(rows, 2):
            assert len(rows[n] & rows[m]) <= m - n
        for r in range(1, n_max+1):
            for s in combinations(rows, r):
                total = sum(len(rows[n]) for n in s)
                for length in range(1, r+1):
                    spans = 0
                    charges = 0
                    for i in range(0, r, length):
                        block = s[i:i+length]
                        spans += block[-1] - block[0]
                        charges += len(set().union(*(rows[n] for n in block)))
                        charges += sum(len(rows[n] & rows[m])
                                       for n, m in combinations(block, 2))
                    blocks = (r + length - 1) // length
                    assert total <= charges <= blocks*len(primes) + comb(length, 2)*spans
                    assert spans <= n_max
                    cases += 1
    print("selected set / block length / prime range checks:", cases)


if __name__ == "__main__":
    assert __debug__
    data = enumerate_a(10**6)
    counts = Counter(map(len, data.values()))
    assert counts == {2: 113, 3: 16, 4: 2}
    assert data[174511] == (47, 47, 79)
    # Independent direct search at a smaller cutoff, without prime screening.
    direct = {u for u in range(4, 10**4) if any(u % i == 0 for i in range(2, isqrt(u)+1))
              and any((factorial(n)+1) % u == 0 for n in range(1, isqrt(u)+1))}
    assert direct == {u for u in data if u < 10**4}
    print("direct check below 10000:", len(direct))
    print("A(10^6) =", len(data), "by Omega:", dict(sorted(counts.items())))
    check_graph(data)
    selected_rows()
    print("log(8/5) = %.12f" % log(8/5))
