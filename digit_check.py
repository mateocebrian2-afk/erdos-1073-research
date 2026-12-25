"""Small exact checks of the recurrence and the centered Fourier calculation."""
from collections import Counter
from math import isqrt, factorial
from fractions import Fraction


def prime(n):
    return n >= 2 and all(n % t for t in range(2, isqrt(n)+1))


def check(q):
    # Include all indices up to q/4 for a denser test, even non-prime inputs.
    # Use small integer frequency rectangles instead of asymptotic cutoffs.
    values = {d: (factorial(d)-1) % q for d in range(2, q//4)}
    coeff = Counter()
    triples = 0
    for d, x in values.items():
        r = d+1
        assert r*x % q == (factorial(r)-r) % q
        if d%2 == 0 and prime(q-d):
            assert (x == 0) == ((factorial(q-d-1)+1) % q == 0)
        if not x:
            continue
        H, K = max(1, r//4), max(1, q//(4*r))
        modes = {(h+r*k)*x % q for h in range(1,H+1) for k in range(1,K+1)}
        assert len(modes) == H*K and 0 not in modes
        for t in modes:
            coeff[t] += Fraction(1,H*K)
    n = sum(x!=0 for x in values.values())
    assert sum(coeff.values()) == n
    # Uniformly subtract n/(q-1) on nonzero frequencies.
    c = {t: coeff[t]-Fraction(n,q-1) for t in range(1,q)}
    assert sum(c.values()) == 0
    # Parseval via the exact normalized Ramanujan sum over unit multipliers.
    raw = sum(v*v for v in coeff.values())
    avg = (q*raw-n*n)/(q-1)
    assert Fraction(q-1,q)*(avg-Fraction(n*n,(q-1)**2)) == sum(v*v for v in c.values())
    for b in (1, 2, q-1):
        for d in values:
            for h in range(1,6):
                for k in range(1,6):
                    if d+h+k not in values:
                        continue
                    a = b*(values[d+h]-values[d]) % q
                    z = b*(values[d+h+k]-values[d+h]) % q
                    p = prod_mod(d,h,q)
                    t = prod_mod(d+h,k,q)
                    assert (z*(p-1)-a*p*(t-1)) % q == 0
                    if a==0:
                        assert p==1
                    triples += 1
    print(q, 'off-target inputs', n, 'triples', triples)


def prod_mod(d,h,q):
    f=1
    for i in range(1,h+1):
        f=f*(d+i)%q
    return f


if __name__ == '__main__':
    assert __debug__
    for q in (101, 257, 521, 1009):
        assert prime(q)
        check(q)
