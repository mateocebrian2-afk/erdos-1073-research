"""Finite checks for AGREEMENT91.md. Python 3.10+ and NumPy, assertions on."""
from collections import Counter
from math import isqrt, prod
import numpy as np
from cancellation import load, character, energy


def period(s, y):
    q, m, chi = character(s)
    n = m//2
    b = chi(2)
    assert m == 2*n and m % 3 == 2 and b != 0
    # Compute the entire cubic character table from cubes. No factorial input.
    a = np.arange(1, q, dtype=np.int64)
    assert q*q < 2**63
    cubes = (a*a % q)*a % q
    v = np.full(q, -1, dtype=np.int8)
    for k in range(3):
        v[cubes] = k*b % 3
        cubes = 2*cubes % q
    del cubes, a
    v[0] = 0  # exponent convention for the omitted zero factor
    assert np.min(v) == 0
    f = (np.cumsum(v, dtype=np.int32) % 3).astype(np.int8)
    assert f[m] == y and f[2*m] == -y % 3 and f[-1] == f[3*n] == 0
    assert (b+2*int(f[n])) % 3 == y
    u = (f-np.roll(f, -2*m)) % 3
    w = (np.roll(f, -2*m)-np.roll(f, -m)) % 3
    # Compare against both original step laws, including the zero convention.
    h = (v-chi(3)) % 3
    h[0] = 0
    t = np.arange(q, dtype=np.int32)
    assert np.array_equal((u-np.roll(u,1))%3,(h[3*t%q]-h[(3*t-2)%q])%3)
    assert np.array_equal((w-np.roll(w,1))%3,(h[(3*t-2)%q]-h[(3*t-1)%q])%3)
    r = (m-t)%q
    assert np.array_equal(u[r],u)
    assert np.array_equal(w[r],(-u-w)%3)
    assert np.array_equal((u[:m+1]-w[:m+1])%3,f[:q:3])
    assert np.array_equal(u[:m+1],(f[:m+1]+f[m::-1])%3)
    assert u[0] == w[0] == u[m] == w[m] == y
    assert u[n] == w[n] == (y-b)%3
    sizes = [q, m-1, 2*min(n-1,isqrt(q))+1, 1]
    result = []
    for length in sizes:
        sl = slice(None) if length==q else slice(n-length//2,n+length//2+1)
        vals = (u[sl]+b)%3
        counts = np.bincount(vals[u[sl]==w[sl]], minlength=3)
        assert np.array_equal(counts%2, np.arange(3)==y)
        result.append(tuple(map(int,counts)))
    return result


def packing(z, length):
    good = [i for i in range(len(z)-length+1) if len(set(z[i:i+length]))==3]
    starts = []
    for i in good:
        if not starts or starts[-1]+length <= i:
            starts.append(i)
    assert len(starts) <= min(Counter(z).values())
    return len(good), len(starts)


def main():
    rows = [(s,y) for s,p,y in load() if p]
    checks = []
    print('s q canonical exponent | corrected counts: full, interior, sqrt-radius, singleton')
    for s,y in rows:
        q = (27*s*s+1)//4
        if q >= 3_000_000:
            break
        counts = period(s,y)
        print(s,q,y,*counts)
        checks.append((q,y,counts))
    print('periods and shifts',len(checks),sum(q for q,_,_ in checks))
    # For five conductors, every corrected word has an exact CRT multiplicity.
    from itertools import product
    for group in [checks[:5],checks[-5:]]:
        for j in [0,1,2]:
            counts = [c[j] for q,y,c in group]
            expected = tuple(y for q,y,c in group)
            mass = total = 0
            odd = []
            for word in product(range(3),repeat=5):
                size = prod(row[a] for row,a in zip(counts,word))
                total += size
                mass += size*energy(word)
                if size%2:
                    odd.append(word)
            assert odd == [expected] and total == prod(map(sum,counts))
            print('CRT',group[0][0],j,'cuts',total,'energy numerator',mass,
                  'mean',round(mass/total,7),'odd word',odd[0],'energy',energy(expected))
    z = [y for s,y in rows]
    print('certified sample',len(z),'counts',sorted(Counter(z).items()))
    pairs = sum(z[i:i+2].count(0)%2 for i in range(0,len(z)-1,2))
    print('disjoint row pairs with odd successes',pairs,'of',len(z)//2)
    assert pairs == 1106 and packing(z,4) == (2255,818)
    for length in (3,4,5):
        print('length, rainbow, packed', length,*packing(z,length))


if __name__ == '__main__':
    main()
