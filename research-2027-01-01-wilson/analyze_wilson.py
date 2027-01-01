from collections import defaultdict
from math import isqrt,log
from pathlib import Path
import sys
N=16384
Q=N*N
prior_path=sys.argv[1] if len(sys.argv)>1 else '../research-2027-01-01-coverage/incidences.tsv'
prior_pairs_path=sys.argv[2] if len(sys.argv)>2 else '../research-2027-01-01-anchors/union_pairs.tsv'
full=[tuple(map(int,l.split())) for l in open('wilson_hits.tsv')]
assert full and len(full)==len(set(full))
def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
all_labels={p for p,q,m in full}|{q for p,q,m in full}
for p in all_labels:assert prime(p),p
def valid(p,q):
    mod=p*q
    f=1
    for j in range(2,p): f=f*j%mod
    return f==mod-1
for p,q,m in full:
    assert p<=N and p<=q<=Q and m==p*q and valid(p,q),(p,q,m)
assert len({m for p,q,m in full})==len(full)
print("All large-scan incidences directly verified:",len(full),"prime labels",len(all_labels))
prior={tuple(map(int,l.split())) for l in open(prior_path)}
expected={(n+1,q,(n+1)*q) for n,q in prior if n+1<=4096 and prime(n+1) and q>n+1 and q<=Q}
actual={(p,q,m) for p,q,m in full if p<=4096 and q>p}
assert actual==expected
print("Exact overlap with previous complete scan for p<=4096, q>p:",len(actual))
squares=[p for p,q,m in full if p==q]
assert squares==[5,13,563],squares
print("Wilson squares in complete range:",squares)
# p^2 is fully covered for every p<=N.
by=defaultdict(list)
for p,q,m in full:by[p].append(q)
for p in by:by[p].sort()
primes=[p for p in range(2,N+1) if prime(p)]
print("DYADIC_WILSON dyadic_hi primes B_3/2 M_3/2 B_7/4 M_7/4 B_2 M_2 B_2_fraction")
for k in range(6,15):
    lo,hi=2**(k-1),2**k
    ps=[p for p in primes if lo<p<=hi]
    counts=[]
    for a,b in ((3,2),(7,4),(2,1)):
        kcounts=[sum(q**b<=p**a for q in by[p]) for p in ps]
        counts.extend((sum(c>0 for c in kcounts),sum(kcounts)))
    print(hi,len(ps),*counts,f"{counts[-2]/len(ps):.6f}")
print("CUMULATIVE_WILSON N primes B_2 M_2")
for k in range(6,15):
    ps=[p for p in primes if p<=2**k]
    z=[sum(q<=p*p for q in by[p]) for p in ps]
    print(2**k,len(ps),sum(c>0 for c in z),sum(z))
# The least detected q is the exact least prime factor if q<=Q;
# when no q<=p^2, W_p is p^2-rough, including all p>3.
with open('wilson_p2.tsv','w') as f:
    for p in primes:
        qs=[q for q in by[p] if q<=p*p]
        f.write(f"{p}\t{min(qs,default=0)}\t{len(qs)}\n")
# union of positive semiprime certificates across completed scans
previous=[tuple(map(int,l.split())) for l in open(prior_pairs_path)]
products={m:(n,p,q) for n,p,q,m in previous}
previous_count=len(products)
for p,q,m in full: products[m]=(p-1,p,q)
print("UNION",previous_count,len(products),len(products)-previous_count,"max",max(products))
new={(p,q,m) for p,q,m in full if m not in {r[3] for r in previous}}
print("New products, p>4096:",sum(p>4096 for p,q,m in new))
with open('wilson_union.tsv','w') as f:
    for m,(n,p,q) in sorted(products.items()):f.write(f'{n} {p} {q} {m}\n')
from bisect import bisect_left
ps=sorted(products)
def verify_interval(lo,hi,exp_num,exp_den):
    pts=[lo]+[m for m in ps if lo<m<hi]+[hi]
    bad=[x for x in pts if bisect_left(ps,x)**exp_den < x**exp_num]
    print("SWEEP",lo,hi,exp_num,exp_den,"points",len(pts),"fail",len(bad),"counts",bisect_left(ps,lo),bisect_left(ps,hi))
    return not bad
for k,num,den in ((58,1,5),(60,1,5),(62,1,5),(66,3,16),(66,7,40),(66,19,100)):
    verify_interval(2**42,2**k,num,den)
