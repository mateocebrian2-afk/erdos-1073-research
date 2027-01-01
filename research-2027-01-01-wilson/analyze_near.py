from collections import defaultdict
from math import isqrt
from pathlib import Path
from bisect import bisect_left
N=32768
Q=isqrt(N**3)
near=[tuple(map(int,l.split())) for l in open('wilson_near_hits.tsv')]
assert near and len(near)==len(set(near))
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
for p in {p for p,q,m in near}|{q for p,q,m in near}:assert prime(p),p
for p,q,m in near:
    assert p<=N and p<=q<=Q and m==p*q
    f=1
    for j in range(2,p): f=f*j%(p*q)
    assert f==p*q-1,(p,q)
print("All near-band positives independently verified",len(near))
assert len({m for p,q,m in near})==len(near)
prior={tuple(map(int,l.split())) for l in open('wilson_hits.tsv')}
assert {(p,q,m) for p,q,m in near if p<=16384}=={(p,q,m) for p,q,m in prior if q<=Q}
print("Exact overlap with earlier search",sum(p<=16384 for p,q,m in near))
by=defaultdict(list)
for p,q,m in near:by[p].append(q)
ps=[p for p in range(2,N+1) if prime(p)]
print("NEAR_DYADIC hi prime_count B_6/5 M_6/5 B_5/4 M_5/4 B_3/2 M_3/2 B3/2_fraction q_le_2p q_gt_2p")
for k in range(10,16):
    b=[p for p in ps if 2**(k-1)<p<=2**k]
    cnt=[]
    for a,d in ((6,5),(5,4),(3,2)):
        z=[sum(q**d<=p**a for q in by[p]) for p in b]
        cnt.extend([sum(i>0 for i in z),sum(z)])
    short=sum(q<=2*p and q*q<=p**3 for p in b for q in by[p])
    print(2**k,len(b),*cnt,f"{cnt[-2]/len(b):.6f}",short,cnt[-1]-short)
shortpairs=[(p,q,m) for p,q,m in near if q*q<=p**3]
print("Normalized p^1.5 cumulative B",len({p for p,q,m in shortpairs}),"M",len(shortpairs))
with open('wilson_near_p15.tsv','w') as f:
    for p in ps:
        qs=[q for q in by[p] if q*q<=p**3]
        f.write(f"{p}\t{min(qs,default=0)}\t{len(qs)}\n")
base=[tuple(map(int,l.split())) for l in open('wilson_union.tsv')]
prod={m:(n,p,q) for n,p,q,m in base}
before=len(prod)
for p,q,m in near:prod[m]=(p-1,p,q)
print("Union with near search",before,len(prod),len(prod)-before)
with open('wilson_combined.tsv','w') as f:
    for m,(n,p,q) in sorted(prod.items()):f.write(f'{n} {p} {q} {m}\n')
z=sorted(prod)
for k,num,den in ((60,1,5),(61,1,5),(62,1,5),(66,5,27),(66,11,60),(66,3,16),(66,19,100),(66,1,5)):
    lo,hi=2**42,2**k
    pts=[lo]+[m for m in z if lo<m<hi]+[hi]
    bad=[t for t in pts if bisect_left(z,t)**den<t**num]
    print("SWEEP",k,num,den,len(pts),len(bad),bisect_left(z,lo),bisect_left(z,hi))
