"""Share of the two-prime terms u = pq < X in each region of the witness n (p = P^-(u)):
structured (n = r-1, (r-1)/2, 2(r-1)/3, (r-1)/6, 5(r-1)/6 for r in {p,q}), small (n <= p^(2/3)),
near p (p-1-n <= p^(1/2)), and the remaining generic middle range, which is what the
power-saving results of UPPER_BOUND.md do not cover.
Usage: python3 region_shares.py LIST_FILE   (Rusakiewicz's list format: u witnesses factorization)"""
import sys
from fractions import Fraction
X_values = [10**10, 10**12, 10**14]
FR = {Fraction(1), Fraction(1, 2), Fraction(2, 3), Fraction(1, 6), Fraction(5, 6)}
rows = []
for line in open(sys.argv[1]):
    if line[0] == '#': continue
    parts = line.split(); fac = parts[-1]
    if fac.count('*') != 1 or '^' in fac: continue
    p, q = map(int, fac.split('*')); u = int(parts[0])
    n = min(map(int, parts[1].split(',')))
    if any(Fraction(n, r - 1) in FR for r in (p, q)): c = 'structured'
    elif n <= p ** (2 / 3): c = 'small'
    elif p - 1 - n <= p ** 0.5: c = 'near p'
    else: c = 'generic middle'
    rows.append((u, c))
for X in X_values:
    sub = [c for u, c in rows if u < X]
    tot = len(sub)
    print("x=%.0e two-prime terms %d: " % (X, tot) + ", ".join(
        "%s %d (%.1f%%)" % (k, sub.count(k), 100 * sub.count(k) / tot) for k in ('structured', 'small', 'near p', 'generic middle')))
