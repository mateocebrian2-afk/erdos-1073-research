"""Verify the stored primal and dual certificates without solving the packing.
Use exact integer factorials and a sieve. No third-party modules needed.
"""
from pathlib import Path
from itertools import product, accumulate
from fractions import Fraction
from math import isqrt, prod
from collections import defaultdict, Counter
assert __debug__
def records(name):
    with open(name) as f:
        next(f)
        for line in f: yield tuple(map(int,line.split()))
M=list(records('triples.tsv'))
C=set(map(int,Path('cover.txt').read_text().split()))
assert len(M)==len(C)==937 and len(set(sum(M,())))==2811
N=131072
sieve=bytearray([1])*(N+1)
sieve[0:2]=b'\0\0'
for k in range(2,isqrt(N)+1):
    if sieve[k]:
        sieve[k*k::k]=bytes((N-k*k)//k+1)
primes=[i for i in range(N+1) if sieve[i]]
data=defaultdict(dict)
for p,q,r in records('testigos.tsv'):
    assert 2<p<N and sieve[p] and p<q<2**30 and 0<r<q
    assert q not in data[p]
    for d in primes:
        if d*d>q: break
        assert q%d
    data[p][q]=r
assert sum(map(len,data.values()))==8263
f=1; total=0; two=0
for p in range(2,N):
    if p in data:
        F=f+1
        assert F%(p*prod(data[p]))==0
        low=[];high=[]
        for q,r in data[p].items():
            assert F//q%q==r
            (low if q**2<p**3 else high).append(q)
        if low and high: two+=1
        for a,b in product(low,high):
            assert C & {p,a,b}
            total+=1
    f*=p
for p,a,b in M:
    assert a in data[p] and b in data[p] and a*a<p**3<b*b
assert (two,total)==(956,1373)
print('Exact factorial checks passed. Rows with both types',two,'candidate triples',total)
print('Lower bound from disjoint triples and upper bound from covering primes',len(M),len(C))
T={p for p,a,b in M}
event=defaultdict(Counter)
for p in primes:
    for t,sign in [(p,1),(2*p,-1)]:
        event[t]['all']+=sign
        event[t]['rows']+=sign*(p in T)
num=den=0; best=Fraction(1)
for t,change in sorted(event.items()):
    if t>N: break
    num+=change['rows'];den+=change['all']
    if t>=8192: best=min(best,Fraction(num,den))
assert best==Fraction(109,1903)
print('Exact minimum by jumps',best)
