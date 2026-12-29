"""Reproduce the finite packing and certify optimality within the supplied table.
Run with Python 3.10+ and assertions enabled, from the directory of this file.
"""
from collections import defaultdict, Counter
from itertools import product, combinations
from math import isqrt, factorial
from fractions import Fraction
from pathlib import Path
assert __debug__
P, Q = 2**17, 2**30
def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))
V=defaultdict(lambda: [[],[]])
seen=set()
for line in Path('testigos.tsv').read_text().splitlines()[1:]:
    p,q,r=map(int,line.split())
    assert 2<p<P and p<q<Q and (p,q) not in seen and 0<r<q
    V[p][q*q>p**3].append((q,r))
    seen.add((p,q))
assert len(seen)==8263
E=defaultdict(list)
for p,(low,high) in sorted(V.items()):
    if not low or not high: continue
    for (a,u),(b,v) in product(low,high):
        assert a*a < p**3 < b*b
        E[p].append((p,a,b))
# Enumerate connected components via common primes, irrespective of role.
I=defaultdict(set)
for p,edges in E.items():
    for e in edges:
        for i in e: I[i].add(p)
left=set(E)
pack=[]; cover=[]; counts=Counter()
while left:
    S={min(left)}
    while True:
        T=set().union(*(I[i] for p in S for e in E[p] for i in e))
        if T==S: break
        S=T
    left-=S
    counts[len(S)]+=1
    best=[]
    for trial in product(*[E[p]+[None] for p in sorted(S)]):
        trial=[e for e in trial if e is not None]
        if len(set().union(*trial))==3*len(trial) and len(trial)>len(best):
            best=trial
    pack.extend(best)
    paths=[set(e) for p in S for e in E[p]]
    serial=sorted(set.union(*paths),key=lambda j:(-len(I[j]),j))
    cover.extend(next(U for U in combinations(serial,len(best))
                      if all(path.intersection(U) for path in paths)))
assert len(cover)==len(set(cover))==len(pack)
assert len(set().union(*pack))==3*len(pack)
C=set(cover)
assert all(C.intersection(e) for edges in E.values() for e in edges)
print('Rows, triples, component sizes',len(E),sum(map(len,E.values())), sorted(counts.items()))
print('Matching and cover',len(pack),len(C))
Path('triples.tsv').write_text('p\tlow\thigh\n'+''.join('%d\t%d\t%d\n'%t for t in sorted(pack)))
Path('cover.txt').write_text(''.join(f'{q}\n' for q in sorted(C)))
# Validate all input edges on the 2-sided rows by modular multiplication.
for p in E:
    assert prime(p)
    for q,r in V[p][0]+V[p][1]:
        assert prime(q)
        f=1
        for i in range(2,p): f=f*i%(q*q)
        assert (f+1)%(q*q)==q*r
print('All double-sided rows checked mod q^2')
# For each real Y, take j=floor(2Y). Integer positions in (Y,2Y] are
# exactly the positions from floor(j/2)+1 through j.
chosen={t[0] for t in pack}
num=[0]; den=[0]
for k in range(1,P+1):
    num.append(num[-1]+(k in chosen))
    den.append(den[-1]+prime(k))
def ratio(j):
    return Fraction(num[j]-num[j//2],den[j]-den[j//2])
print('Minimum in (Y,2Y] and first j',min((ratio(j),j) for j in range(8192,P+1)))
print('Dyadic counts',[(2**k,num[2**(k+1)]-num[2**k]) for k in range(12,17)])
