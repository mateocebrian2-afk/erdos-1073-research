"""Checks for CUTS91.md. Python 3.10+ and NumPy, assertions enabled."""
from bisect import bisect_right
from fractions import Fraction
from functools import lru_cache
from itertools import accumulate
import numpy as np
from cancellation import load, character

HIDDEN = {9, 30, 61, 82}
ROOTS = (16, 74)  # 16^2 mod 91
assert pow(16, 2, 91) == 74 and pow(16, 3, 91) == 1
assert all((1+x+x*x) % 91 == 0 for x in ROOTS)


def direct(rows):
    checked = hidden = 0
    for s, p, y in rows:
        q, m, chi = character(s)
        if q >= 260000:
            break
        c = 1 if s % 4 == 1 else -1
        assert chi(2) == c % 3
        cubes = np.array([a for a in range(1, q) if chi(a) == 0], dtype=np.int64)
        A, B = 6*cubes % q, 12*cubes % q
        assert len(A) == m and np.array_equal(np.sort(2*A % q), np.sort(B))
        half = A[A <= q//2]
        r = int(np.sum(half % 3 == 1)-np.sum(half % 3 == 2))
        assert (r*c) % 3 == y
        def product(v, root, t):
            # Representatives in (3t,3t+q]. Reduce each factor only after lifting.
            lifts = 3*t+1+(v-3*t-1) % q
            counts = np.bincount(lifts % 3, minlength=3)
            out = 1
            for i, size in enumerate(counts):
                out = out*pow(1+pow(root, i, 91), int(size), 91) % 91
            return out
        def read(root, t):
            ratio = product(A, root, t)*pow(product(B, root, t), -1, 91) % 91
            if t == 0:
                assert ratio == pow(-2, r, 91)
            return pow(ratio, 4*c, 91)
        cuts = sorted({0, 1, 2, 5, q//3, q//3+1, 2*q//3, q-1, q, q+1})
        # The exponent of a product is the sum of character exponents.
        # Evaluate block products by a running modular product.
        f = g = 1
        prev = 0
        for t in cuts:
            for j in range(prev+1, t+1):
                a, b, d = [(3*j-i) % q or 3 for i in (2, 1, 0)]
                f = f*d*pow(a, -1, q) % q
                g = g*a*pow(b, -1, q) % q
            prev = t
            for root, factor in zip(ROOTS, (f, g)):
                assert read(root, t) == pow(16, y+chi(factor), 91), (s,t,root)
                checked += 1
                if s % 91 in HIDDEN:
                    hidden += 1
    print('direct evaluations', checked, 'on hidden classes', hidden)


def scores(s, z):
    # In each window compute the two fixed-multiplier statistics directly.
    a = [1 if x % 4 == 1 else -1 for x in s]
    t = [(x-c) % 3 for x, c in zip(z, a)]
    u = [(x+c) % 3 for x, c in zip(z, a)]
    denom, numer, cross = [], [], [0, 0]
    for i in range(len(s)-4):
        n = [0, 0]
        d = [0, 0]
        for j in range(i, i+5):
            for k in range(i, j):
                r = int(a[j] != a[k])
                n[r] += 1
                if r:
                    cross[0] += t[j] == t[k]
                    cross[1] += u[j] == u[k]
                    val = int(t[j] == t[k])+int(u[j] == u[k])
                else:
                    val = int(t[j] != t[k])
                assert val == (z[j] != z[k])
                d[r] += val
        denom.append(n)
        numer.append(d)
    print('cross agreements at 2 and 4', cross)
    return [np.array(list(accumulate(t, initial=0)), dtype=np.int64)
            for x in (denom, numer) for t in zip(*x)]


@lru_cache(None)
def cost(bs, word, c):
    return sum(word[i] != word[j] for j in range(5) for i in range(j)
               if (bs[i] != bs[j]) == c)


def robust(s, z, c):
    # Find the min number of unequal incidences, separately for each category.
    # After four known entries the suffix is forced, so the prefix offset cancels.
    m = len(s)
    choices = [(0, 1, 2) if x % 91 in HIDDEN else (v,) for x, v in zip(s, z)]
    bits = tuple(x % 4 for x in s)
    def step(dp, j):
        out = {}
        for state, score in dp.items():
            for y in choices[j]:
                w = state+(y,)
                f = score+(cost(bits[j-4:j+1], w, c) if len(w) == 5 else 0)
                key = w[-4:]
                if key not in out or out[key] > f:
                    out[key] = f
        return out
    def solve(i, j):
        dp = {(): 0}
        for pos in range(i, j):
            dp = step(dp, pos)
        return min(dp.values())
    pref = [0]
    dp = {(): 0}
    for j in range(m):
        dp = step(dp, j)
        pref.append(min(dp.values()))
    pref = np.array(pref, dtype=np.int64)
    offset = np.zeros(m, dtype=np.int64)
    cap = 0
    for i in range(m-4):
        dp = {(): 0}
        for j in range(i, m):
            dp = step(dp, j)
            if j-i >= 3 and len(dp) == 1:
                break
        cap = max(cap, j+1-i)
        offset[i] = min(dp.values())-pref[j+1]
    # The formula applies to all intervals with length at least cap.
    for i in range(0, m-cap, 103):
        j = min(m, i+cap+110)
        assert pref[j]+offset[i] == solve(i, j)
    print('suffix cutoff', cap)
    return pref, offset, cap


def scan(s, z):
    m = len(s)
    counts = scores(s, z)
    blocks = {}
    for t in range(2133, 757481):
        blocks[bisect_right(s, t//2), bisect_right(s, t)] = t
    assert len(blocks) == 7466
    for c in (0, 1):
        den = np.r_[np.zeros(4, dtype=np.int64), counts[c]]
        obs = np.r_[np.zeros(4, dtype=np.int64), counts[2+c]]
        print('category', 'C' if c else 'S')
        for erased in (False, True):
            if erased:
                pref, offset, cap = robust(s, z, c)
            else:
                pref, offset, cap = obs, -obs[4:], 5
            assert cap <= min(j-i for i, j in blocks)
            def value(i, j):
                return int(pref[j]+offset[i]), int(den[j]-den[i+4])
            def info(i, j):
                x, y = value(i, j)
                return j-i, s[i], s[j-1], x, y
            print('erased', erased, 'full D, denominator', value(0, m))
            bad = [(i, j) for i, j in blocks if 100*value(i, j)[0] < 61*value(i, j)[1]]
            print('dyadic failures', len(bad), 'latest t', max((blocks[x] for x in bad), default=None))
            cutoff = 1+max((j-i for i, j in bad), default=0)
            if bad:
                print('largest failing dyadic', max(info(i, j) for i, j in bad))
            print('dyadic minimum', min((Fraction(*value(i, j)), info(i, j)) for i, j in blocks))
            print('dyadic minimum M>=98', min((Fraction(*value(i, j)), info(i, j)) for i, j in blocks if j-i >= 98))
            print('dyadic minimum after last failing length', min((Fraction(*value(i, j)), info(i, j)) for i, j in blocks if j-i >= cutoff))
            # Scan all right endpoints by vector comparison for each start.
            best = None
            for i in range(m-cap+1):
                j0 = i+cap
                fail = np.flatnonzero(100*(pref[j0:]+offset[i]) < 61*(den[j0:]-den[i+4]))
                if len(fail):
                    item = info(i, int(j0+fail[-1]))
                    if best is None or item > best:
                        best = item
            assert best[0] > cap
            print('largest failing consecutive', best)


def common_cuts(s, z, T=1024):
    # Evaluate the two recurrences at t=1,...,T by factoring the crossed integers.
    M = len(z)
    logs = np.empty((3*T+1, M), dtype=np.int16)
    logs[1] = 0
    data = [character(x) for x in s]
    for n in range(2, 3*T+1):
        for d in range(2, int(n**0.5)+1):
            if n % d == 0:
                logs[n] = (logs[d]+logs[n//d]) % 3
                break
        else:
            logs[n] = [chi(n) if n != q else 0 for q, _, chi in data]
    for i, (q, _, chi) in enumerate(data):
        if q <= 3*T:
            logs[q::q, i] = chi(3)
    f = (np.cumsum(logs[3::3]-logs[1::3], axis=0, dtype=np.int32)+z) % 3
    g = (np.cumsum(logs[1::3]-logs[2::3], axis=0, dtype=np.int32)+z) % 3
    # Compare root readings at each site and at nontrivial lag pairs.
    print('agreement across roots', int(np.sum(f == g)), T*M)
    b = np.array(s) % 4
    for name, a in [('plus', f), ('minus', g)]:
        for c in (0, 1):
            n = 0
            d = np.zeros(T, dtype=np.int64)
            for k in range(1, 5):
                mask = ((b[:-k] != b[k:]) == c)
                weights = sum((np.arange(M-k) >= j) & (np.arange(M-k) < j+M-4)
                              for j in range(5-k))
                w = mask*weights
                n += int(w.sum())
                d += (a[:, :-k] != a[:, k:]) @ w
            print('t=1..', T, name, 'SC'[c], 'min D, denominator, failures',
                  int(d.min()), n, int((100*d < 61*n).sum()))


if __name__ == '__main__':
    rows = load()
    direct(rows)
    s, z = zip(*[(s, z) for s, p, z in rows if p])
    scan(s, z)
    common_cuts(s, z)
