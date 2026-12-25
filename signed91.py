"""Reproduce SIGNED91.md. Python 3.10+, NumPy and the coset91 binary."""
from bisect import bisect_right
from collections import Counter
from fractions import Fraction
from itertools import accumulate, product
from math import isqrt
import subprocess
import numpy as np
from cancellation import load, character, energy
from unit_covariance import root, masks


def direct(s, y, stats):
    q, m, chi = character(s)
    labels = np.array([3] + [chi(i) for i in range(1, q)], dtype=np.int16)
    sets = [np.flatnonzero(labels == j) for j in range(4)]
    raw = ' '.join(map(str, [q, m, *sets[0]])).encode()
    f = np.frombuffer(subprocess.check_output(['./coset91'], input=raw), dtype=np.uint8)
    assert len(f) == q and f.max() < 91
    assert all(np.all(f[v] == f[v[0]]) for v in sets)
    # Work in the group ring including its trivial component.
    # Row (i,j) counts ordered sums giving a fixed target in each class.
    table = np.zeros((4, 4, 4), dtype=np.int64)
    for i, u in enumerate(sets):
        for t, v in enumerate(sets):
            table[i, :, t] = np.bincount(labels[(v[0]-u) % q], minlength=4)
    table = table.reshape(16, 4)
    one = np.array([0, 0, 0, 1], dtype=np.int64)

    def rotate(x, t):
        return np.r_[np.roll(x[:3], t), x[3]]

    report = []
    for l in (7, 13):
        def mul(x, z):
            return np.outer(x, z).ravel() @ table % l

        def power(x, n):
            u = one
            while n:
                if n & 1:
                    u = mul(u, x)
                x = mul(x, x)
                n //= 2
            return u

        a, d = masks(s, l, root(l))
        k = (l-1)//3
        h = (l*l+l+1)//3
        Q = pow(q, k, l)
        assert Q == pow(root(l), a, l) and chi(l) == d
        F = np.array([int(f[v[0]]) for v in sets]) % l
        V = np.array([2, -1, -1, 0], dtype=np.int64) % l
        assert (m*sum(F[:3])+F[3]) % l == 0
        assert np.array_equal(power(F, l), rotate(F, d))
        for t in range(3):
            x = rotate(F, t)
            if d:
                u = power(rotate(x, d), k+1)
                v = mul(power(V, h), power(x, k))
                hits = [j for j in range(3) if np.array_equal(u, pow(Q, -d*j, l)*v % l)]
            else:
                u = power(x, k//2)
                v = power(V, 2*k)
                hits = [j for j in range(3)
                        if any(np.array_equal(u, c*rotate(v, -j) % l) for c in range(1, l))]
            assert np.any(u) and np.any(v)
            assert hits == ([(y-t) % 3] if a else [0, 1, 2])
            if not t:
                report.append(str(hits[0]) if a else '*')
        stats[l, ('split' if not d else 'inert' if a else 'hidden')] += 1
    print('direct', s, q, y, *report)


def degree_check():
    for l in (7, 13):
        k, n = (l-1)//3, l*l+l+1
        for inert in (False, True):
            for degree in range(k+2):
                terms = [(a, b, c) for a, b, c in product(range(degree+1), repeat=3)
                         if a+b+c <= degree]
                if inert:
                    exps = {(a+b*l+c*l*l) % n for a, b, c in terms}
                    found = any((x+n//3) % n in exps for x in exps)
                else:
                    t = (l-1)//2
                    exps = {((a-c) % t, (b-c) % t) for a, b, c in terms}
                    found = any(((x+2*k) % t, (y+k) % t) in exps for x, y in exps)
                if found:
                    break
            assert found and degree == (k+1 if inert else k//2)
            print('minimum rational degree', l, 'inert' if inert else 'split', degree)


def pairs(word, length):
    c = Counter()
    for i in range(len(word)-length+1):
        for j in range(i, i+length):
            for k in range(j+1, i+length):
                c[word[j], word[k]] += 1
    return c


def deletion_check():
    # Compare every coefficient symbolically, including short end windows.
    tests = 0
    for L in range(2, 11):
        for n in range(L, 2*L+3):
            w = list(range(n))
            for h in w:
                a, b = max(0, h-L+1), min(h, n-L)
                delta = pairs(w, L)
                delta.subtract(pairs(w[:h]+w[h+1:], L))
                for i in range(a, b):
                    for j in range(a+L, i+L+1):
                        delta[i, h] -= 1
                        delta[h, j] -= 1
                        delta[i, j] += 1
                for i in range(b, a+L):
                    for j in range(i+1, a+L):
                        delta[i, j] -= b-a+1 if h in (i, j) else 1
                assert not any(delta.values()), (L,n,h,a,b,delta)
                tests += 1
    print('deletion coefficient tests', tests)


def bonus(left, right):
    return min(sum((x != z)+(y != z)-(x != y)
                   for i, x in enumerate(left) for y in right[:4-i] if x >= 0 and y >= 0)
               for z in range(3))


def bounds(word):
    a = [x for x in word if x >= 0]
    D = sum((25-energy(a[i:i+5]))//3 for i in range(len(a)-4))
    left = right = u = 0
    for i, x in enumerate(word):
        if x >= 0:
            u += 1
            continue
        if i >= 4 and len(a)-u >= 4:
            left += bonus(word[i-4:i][::-1], a[u:u+4])
        if u >= 4 and len(word)-i >= 5:
            right += bonus(a[u-4:u][::-1], word[i+1:i+5])
    return D, left, right


def survey(rows):
    s, z = zip(*[(s, z) for s, p, z in rows if p])
    show = [x % 91 not in (9, 30, 61, 82) for x in s]
    t = [y if v else -1 for y, v in zip(z, show)]
    a = [x for x in t if x >= 0]
    W = len(t)-4
    D, forward, backward = bounds(t)
    print('visible counts', [a.count(j) for j in range(3)])
    for k in range(1, 5):
        c = Counter((y-x) % 3 for x, y in zip(a, a[k:]))
        print('visible lag', k, [c[j] for j in range(3)])
    print('visible D, W, E', D, len(a)-4, 25*(len(a)-4)-3*D)
    print('insertion bonuses', forward, backward)
    dist = Counter(bonus(w[:4], w[4:]) for w in product(range(3), repeat=8))
    mu = Fraction(sum(x*y for x, y in dist.items()), 3**8)
    qual = sum(not x and all(show[i-4:i]) and sum(show[i+1:]) >= 4
               for i, x in enumerate(show) if i >= 4)
    print('bonus histogram', sorted(dist.items()), 'mean', mu, 'qualifying gaps', qual)
    assert mu == Fraction(5864, 2187) and qual == 312
    lower = D+max(forward, backward)
    print('mismatch lower bound', Fraction(lower, 10*W), 'energy upper bound', Fraction(25*W-3*lower, W))
    assert lower == 30665 and D == 29617
    # Compute the bonuses for all dyadic blocks via prefix sums.
    b = list(accumulate(show, initial=0))
    p = list(accumulate(((25-energy(a[i:i+5]))//3 for i in range(len(a)-4)), initial=0))
    g = [0 if x >= 0 or i < 4 or b[i]+4 > len(a)
         else bonus(t[i-4:i][::-1], a[b[i]:b[i]+4]) for i, x in enumerate(t)]
    h = [0 if x >= 0 or i+4 >= len(t) or b[i] < 4
         else bonus(a[b[i]-4:b[i]][::-1], t[i+1:i+5]) for i, x in enumerate(t)]
    G = list(accumulate(g, initial=0))
    H = list(accumulate(h, initial=0))
    assert (G[-1], H[-1]) == (forward, backward)
    blocks = {(bisect_right(s, j//2), bisect_right(s, j)) for j in range(2133, 757481)}
    assert len(blocks) == 7466
    ratios = []
    for i, j in sorted(blocks):
        assert b[j]-b[i] >= 5
        d = p[b[j]-4]-p[b[i]]
        f = max(0, G[bisect_right(b, b[j]-4)]-G[i+4])
        r = max(0, H[j-4]-H[bisect_right(b, b[i]+3)])
        if j-i < 60 or (i+j) % 97 == 0:
            assert bounds(t[i:j]) == (d, f, r)
        ratios.append((j-i, Fraction(d+max(f, r), 10*(j-i-4)), s[i], s[j-1]))
    failed = [u for u in ratios if u[1] <= Fraction(3, 5)]
    print('inconclusive dyadic blocks', len(failed), 'largest', max(failed))
    print('minimum for M >= 38', min((x, n, i, j) for n, x, i, j in ratios if n >= 38))
    assert max(failed)[0] == 37 and len(failed) == 64
    # Use only primes smaller than the smallest q, so no dilate vanishes.
    tests = []
    for r in range(1, 61):
        if any(r % d == 0 for d in range(2, isqrt(r)+1)):
            continue
        dilated = [(y-character(x)[2](r)) % 3 if y >= 0 else -1 for x, y in zip(s, t)]
        d, f, g = bounds(dilated)
        tests.append((25*W-3*(d+max(f, g)), r))
    print('dilations incl. 1', len(tests), 'max upper E, multiplier', max(tests), 'W', W)
    assert max(tests)[0] < 7*W


if __name__ == '__main__':
    rows = load()
    degree_check()
    deletion_check()
    stats = Counter()
    for s, p, y in rows:
        if (27*s*s+1)//4 < 260000:
            direct(s, y, stats)
    print('tests by type', sorted(stats.items()))
    survey(rows)
