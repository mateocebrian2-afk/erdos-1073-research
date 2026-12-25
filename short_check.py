"""Integer-only lower certificate. No assumption of search completeness."""
from fractions import Fraction
from math import isqrt


def prime(n):
    return n >= 2 and all(n % t for t in range(2, isqrt(n) + 1))


def verify():
    with open('short_hits.txt', encoding='ascii') as f:
        assert next(f).split() == ['q', 'd']
        rows = [tuple(map(int, line.split())) for line in f]
    assert len(set(rows)) == len(rows)
    products = set()
    for q, d in rows:
        p = q - d
        assert 1000 <= q <= 2**29 and 0 < d and d*d <= 16*q
        assert d % 2 == 0 and prime(p) and prime(q)
        a = 1
        for j in range(1, d + 1):
            a = a * j % q
        assert a == 1
        assert q*p not in products
        products.add(q*p)
    return rows


def sweep(rows, c, exponent_denominator):
    # Work in t=2X. Each row contributes on [q, 2q).
    first, last = 2**21, 2**29
    points = {2**j for j in range(21, 30)}
    for q, _ in rows:
        points.update(t for t in (q, 2*q) if first <= t <= last)
    cuts = sorted(points)
    ratios = []
    for a, b in zip(cuts, cuts[1:] + [last]):
        n = sum(q <= a < 2*q for q, _ in rows)
        j = a.bit_length() - 2
        # Square of n * floor(log_2(a/2))^2 / sqrt(b/2).
        lower = Fraction(2*n*n*j**4, b)
        assert lower >= c*c
        assert n**exponent_denominator >= b*b
        ratios.append((lower, a, b, j, n))
    print('coefficient', c, 'power 1/', exponent_denominator, 'segments', len(cuts))
    print('minimum (ratio squared, 2X left, 2X right, j, n)', min(ratios))


if __name__ == '__main__':
    assert __debug__
    all_hits = verify()
    short = [(q, d) for q, d in all_hits if d*d < q]
    band = [(q, d) for q, d in short if d*d*(q.bit_length()-1)**4 >= q]
    for name, rows in [('full', all_hits), ('short', short), ('band', band)]:
        print(name, len(rows), 'above 10^14', sum(q*(q-d)>10**14 for q,d in rows))
    print('largest band (product, p, q, d)', max((q*(q-d), q-d, q, d) for q,d in band))
    sweep(band, Fraction(23, 20), 20)
    sweep(all_hits, 4, 12)
    print('log2(X)  band  full')
    for j in range(20, 29):
        print(j, *(sum(2**j < q <= 2**(j+1) for q,d in rows) for rows in (band, all_hits)))
