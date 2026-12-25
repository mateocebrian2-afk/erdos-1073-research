"""Run from the repository root with assertions and the mixed91 binary."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import isqrt
import subprocess
import numpy as np
from cancellation import load, character, energy


def rank3(a):
    a = a.copy() % 3
    j = 0
    for col in range(a.shape[1]):
        nz = np.flatnonzero(a[j:, col])
        if len(nz):
            a[[j, j+nz[0]]] = a[[j+nz[0], j]]
            a[j] = a[j]*a[j, col] % 3
            a[j+1:] = (a[j+1:]-a[j+1:, col, None]*a[j]) % 3
            j += 1
    return j


def collisions(F):
    # Counts all edges of each lag, thus also every truncated lag.
    p = 3**np.arange(F.shape[1], dtype=np.int64)
    result = []
    for k in range(1, 5):
        d = F[k:]-F[:-k]
        h = Counter(np.minimum((d % 3) @ p, ((-d) % 3) @ p))
        result.append((h[0], sum(n*(n-1)//2 for n in h.values())))
    return result


def cyclic_tags(m):
    # Multiplication by g on coefficients in the power basis, g^9 = 2+g+g^2+g^3.
    a = np.zeros(9, dtype=np.int16)
    a[0] = 1
    c = np.array([2, 1, 1, 1, 0, 0, 0, 0, 0], dtype=np.int16)
    table = np.empty((3**9-1, 9), dtype=np.int16)
    for i in range(len(table)):
        table[i] = a
        u = a[-1]
        a[1:] = a[:-1].copy()
        a[0] = 0
        a = (a+u*c) % 3
    assert np.array_equal(a, table[0])
    assert len(set(table @ (3**np.arange(9)))) == 3**9-1
    return table[:m]


def run(F, b, y):
    m, r = F.shape
    assert collisions(F) == [(0, 0)]*4
    aug = np.column_stack((F, b, np.ones(m, dtype=np.int16)))
    assert rank3(aug) == r+2
    print('sample size', 3**r, 'augmented rank', r+2)
    for label, z in [('factorial', y), ('constant', np.zeros(m, dtype=int))]:
        print(label)
        lines = [f'{m} {r}']
        lines.extend(' '.join(map(str, row)) for row in np.column_stack((z, b, F)))
        output = subprocess.check_output(['./mixed91'], input=('\n'.join(lines)+'\n').encode()).decode()
        print(output, end='')
        line, extremes = output.splitlines()[-2:]
        E = sum(energy(z[i:i+5].tolist()) for i in range(m-4))
        assert int(line.split()[-1]) == E
        assert max(int(extremes.split()[i]) for i in (4, 9)) < 7*(m-4)
        print('T / W', Fraction(int(line.split()[6]), (3**r)*(m-4)))


def two_test(y, b):
    assert set(b) == {1, 2}
    h = Counter()
    for j in range(len(y)-4):
        for i in range(j, j+5):
            for l in range(i+1, j+5):
                for t in (0, 1, 2):
                    h[b[i] == b[l], t, (y[l]-y[i]-t*(b[l]-b[i])) % 3 == 0] += 1
    same = h[True, 1, False]
    cross = [h[False, t, True] for t in (1, 2)]
    D = same+sum(cross)
    print('2 and 4, same unequal', same, 'cross equal', cross, 'D', D)
    assert 25*(len(y)-4)-3*D == 23137
    for i, j, x, z in product(range(3), range(3), (1, 2), (1, 2)):
        shifted = [(j-i-t*(z-x)) % 3 for t in (1, 2)]
        assert int(i != j) == (int(shifted[0] != 0) if x == z else shifted.count(0))


if __name__ == '__main__':
    rows = [(s, y) for s, p, y in load() if p]
    s, y = zip(*rows)
    y = np.array(y, dtype=np.int16)
    primes = [n for n in range(2, 80) if n != 61 and all(n % t for t in range(2, isqrt(n)+1))]
    F = np.array([[f(n) for n in primes] for x in s for f in [character(x)[2]]], dtype=np.int16)
    assert np.array_equal(F[:, 0], [1 if x % 4 == 1 else 2 for x in s])
    two_test(y, F[:, 0])
    for n in (53, 59):
        print('through', n, 'zero tags, collisions by lag', collisions(F[:, :primes.index(n)+1]))
    base = [3, 5, 7, 11, 13, 17, 19, 31, 37, 41, 43, 47, 53, 71, 73]
    print('prime factors', base, 'offset 79')
    run(F[:, [primes.index(t) for t in base]], F[:, -1], y)
    print('cyclic tags, offset 79')
    run(cyclic_tags(len(y)), F[:, -1], y)
