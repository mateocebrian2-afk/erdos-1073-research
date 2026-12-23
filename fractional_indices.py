"""Do solutions n of n! = -1 (mod p) ever sit at fractional indices n = j(p-1)/m (m <= 12)?
Complete N_p for primes 1000 < p <= 10^6 (pairs file).  Expected count under the uniform model:
sum over (p, j, m) of 1/(p-1)."""
from collections import Counter
from fractions import Fraction
import math
hits = Counter(); exp = Counter(); seen = set()
N = {}
for l in open('pairs_1e12.txt'):
    n, r, v = map(int, l.split())
    if 1000 < r <= 10**6: N.setdefault(r, set()).add(n)
import numpy as np
sv = np.ones(10**6 + 1, bool); sv[:2] = False
for i in range(2, 1001):
    if sv[i]: sv[i*i::i] = False
for p in np.nonzero(sv)[0]:
    p = int(p)
    if p <= 1000: continue
    S = N.get(p, set())
    done = set()
    for m in range(2, 13):
        if (p - 1) % m: continue
        for j in range(1, m):
            fr = Fraction(j, m)
            if fr in done: continue
            done.add(fr)
            n = (p - 1) * j // m
            key = (fr.numerator, fr.denominator)
            exp[key] += 1 / (p - 1) if fr != Fraction(1, 2) else 0
            if n in S: hits[key] += 1
print(f"{'j/m':>6} {'hits':>6} {'uniform-model expectation':>26}")
for key in sorted(exp, key=lambda k: k[0] / k[1]):
    if key == (1, 2): continue
    print(f"{key[0]:>3}/{key[1]:<3} {hits[key]:>6} {exp[key]:>26.2f}")
print("(1/2 is the Mordell index: hits =", hits[(1, 2)], ")")
