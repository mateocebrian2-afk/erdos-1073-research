"""Scan the two-prime terms u = p*q < 1e14 (Rusakiewicz's list) for witnesses n at a
fixed fraction of q-1 or p-1: n = j(q-1)/M or n = j(p-1)/M with M <= 24.
Generic witnesses hit such an index with probability ~1/q each, so any fraction with
many hits indicates a structured family."""
import sys
from fractions import Fraction
from collections import Counter
path = sys.argv[1]
hitq, hitp = Counter(), Counter()
ex = {}
for l in open(path):
    if l[0] == '#': continue
    parts = l.split(); fac = parts[-1]
    if fac.count('*') != 1 or '^' in fac: continue
    p, q = map(int, fac.split('*'))
    for n in map(int, parts[1].split(',')):
        for (P, tag, H) in ((q, 'q', hitq), (p, 'p', hitp)):
            fr = Fraction(n, P - 1)
            if fr.denominator <= 24:
                H[fr] += 1; ex.setdefault((tag, fr), (p, q, n))
print("witness n = j(q-1)/M (larger prime q):")
for fr, c in sorted(hitq.items(), key=lambda t: -t[1])[:12]: print("  %s: %d  e.g. %s" % (fr, c, ex[('q', fr)]))
print("witness n = j(p-1)/M (smaller prime p):")
for fr, c in sorted(hitp.items(), key=lambda t: -t[1])[:12]: print("  %s: %d  e.g. %s" % (fr, c, ex[('p', fr)]))
