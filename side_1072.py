"""Erdős #1072: f(p) = least n with p | n!+1.  Random model of NOTE.md §3 (Wilson + reflection
orbits + Mordell) predicts, as p -> infinity,
   P(f(p) > t p) = exp(-t)                          for 0 < t < 1/2,
   P(f(p) > t p) = c_p * exp(-1/4 - t/2)            for 1/2 < t < 1,
   P(f(p) = p-1) = c_p * exp(-3/4),
with c_p = 1 if p = 1 (mod 4) and c_p = 1/2 if p = 3 (mod 4) (Mordell sign of ((p-1)/2)!).
Test with the exact sets N_p, p <= 10^6 (pairs file, plus direct check of n <= 15)."""
import math
import numpy as np
LIM = 10**6
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, 1001):
    if sv[i]: sv[i*i::i] = False
f = {}
for l in open('pairs_1e12.txt'):
    n, r, v = map(int, l.split())
    if r <= LIM and n < f.get(r, r): f[r] = n
for p in np.nonzero(sv)[0]:
    p = int(p)
    if p < 5: continue
    fact = 1
    for n in range(1, min(16, p)):
        fact = fact * n % p
        if fact == p - 1:
            if n < f.get(p, p): f[p] = n
            break
    f.setdefault(p, p - 1)   # Wilson
def model(t, cls):
    c = 1.0 if cls == 1 else 0.5
    if t < 0.5: return math.exp(-t)
    if t < 1: return c * math.exp(-0.25 - t / 2)
lines = []
for lo, hi in [(10**4, 10**5), (10**5, 10**6)]:
    for cls in (1, 3):
        ps = [p for p in f if lo <= p < hi and p % 4 == cls]
        lines.append(f"\np in [{lo:.0e},{hi:.0e}), p = {cls} mod 4: {len(ps)} primes")
        lines.append(f"{'t':>6} {'P(f(p)>tp) obs':>15} {'model':>8}")
        for t in [0.05, 0.1, 0.2, 0.3, 0.4, 0.49, 0.51, 0.6, 0.7, 0.8, 0.9, 0.99]:
            o = sum(1 for p in ps if f[p] > t * p) / len(ps)
            lines.append(f"{t:>6} {o:>15.4f} {model(t, cls):>8.4f}")
        o = sum(1 for p in ps if f[p] == p - 1) / len(ps)
        lines.append(f"{'f=p-1':>6} {o:>15.4f} {(1 if cls == 1 else .5) * math.exp(-.75):>8.4f}")
    ps = [p for p in f if lo <= p < hi]
    o = sum(1 for p in ps if f[p] == p - 1) / len(ps)
    lines.append(f"all p in [{lo:.0e},{hi:.0e}): density of f(p) = p-1: {o:.4f}  (model 3/4 e^(-3/4) = {.75*math.exp(-.75):.4f})")
    med = np.median([f[p] / p for p in ps])
    lines.append(f"median of f(p)/p: {med:.4f}  (model: 1/2, because of the atom at (p-1)/2 for p = 3 mod 4)")
print("\n".join(lines))
