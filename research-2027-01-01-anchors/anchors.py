from collections import defaultdict, Counter
from itertools import combinations
from math import isqrt, log2
from pathlib import Path
import sys
sys.setrecursionlimit(10000)
prior={tuple(map(int,l.split())) for l in open('prior.tsv')}
cubic={tuple(map(int,l.split())) for l in open('cubic/cubic_incidences.tsv')}
new={tuple(map(int,l.split())) for l in open('cubic/new_incidences.tsv')}
assert cubic=={(n,p) for n,p in prior if n<=2048}|new
combined=prior|cubic
# Recheck positive data without relying on search completeness.
for p in {p for n,p in combined}:
    assert p>=2 and all(p%d for d in range(2,isqrt(p)+1)),p
for n,p in combined:
    r=1
    for j in range(2,n+1): r=r*j%p
    assert r==p-1,(n,p)
print("Combined verified incidences",len(combined),"distinct labels",len({p for n,p in combined}))

def match(L,weights=None):
    """Transversal-matroid greedy: ordered augmentations, weighted or fixed order."""
    owner={}
    def augment(n, seen):
        for p in L[n]:
            if p in seen: continue
            seen.add(p)
            if p not in owner or augment(owner[p],seen):
                owner[p]=n;return True
        return False
    order=sorted(L,key=lambda n: (-weights[n],n)) if weights is not None else sorted(L,key=lambda n: (n+1 not in L[n],n))
    for n in order: augment(n,set())
    return {n:p for p,n in owner.items()}

def analyze(N,Q,Lbound,write=False):
    L=defaultdict(list);U=defaultdict(list)
    for n,p in sorted(combined):
        if n<=N and p<=Q:
            (L if p<=Lbound else U)[n].append(p)
    # Choose only from rows known to possess a low anchor. High incidence
    # count is computed *after* the unweighted matching.
    fixed=match(L)
    weight={n:len(U.get(n,[])) for n in L}
    weighted=match(L,weight)
    assert len(fixed)==len(weighted)
    w_count=sum(weight[n] for n in weighted)
    f_count=sum(weight[n] for n in fixed)
    # Wilson anchors, disjoint by prime labels.
    wilson={n:n+1 for n,ps in L.items() if n+1 in ps}
    wils=sum(weight[n] for n in wilson)
    anchors=len(fixed)
    low_labels=defaultdict(list)
    for n,ps in L.items():
        for p in ps:low_labels[p].append(n)
    assigned={p:(p-1 if p-1 in ns else min(ns)) for p,ns in low_labels.items()}
    optimized={p:min(ns,key=lambda n:(-weight[n],n)) for p,ns in low_labels.items()}
    def assignment_cert(assign):
        out={(n,p,q,p*q) for p,n in assign.items() for q in U.get(n,[])}
        assert len(out)==sum(weight[n] for n in assign.values())
        assert len(out)==len({m for n,p,q,m in out})
        return out
    assigned_cert=assignment_cert(assigned)
    optimized_cert=assignment_cert(optimized)
    assert len(assigned_cert)>=wils
    assert len(optimized_cert)>=len(assigned_cert)
    if write:
        for name,ids in [('label_anchor_fixed.tsv',assigned_cert),
                         ('label_anchor_optimized.tsv',optimized_cert)]:
            Path(name).write_text(''.join(' '.join(map(str,e))+'\n' for e in sorted(ids)))
        Path('low_label_assignment.tsv').write_text(''.join(f'{p} {n}\n' for p,n in sorted(assigned.items())))
    all_j=sum(weight.values())
    cross=set()
    for n,ps in L.items():
        for p in ps:
            for q in U.get(n,[]): cross.add((p,q))
    fixed_cert={(n,p,q,p*q) for n,p in fixed.items() for q in U.get(n,[])}
    opt_cert={(n,p,q,p*q) for n,p in weighted.items() for q in U.get(n,[])}
    assert len(fixed_cert)==f_count==len({m for n,p,q,m in fixed_cert})
    assert len(opt_cert)==w_count==len({m for n,p,q,m in opt_cert})
    assert all(p<=Lbound<q<=Q and p*q<=Lbound*Q for n,p,q,m in opt_cert)
    if write:
        for name,ids in [('anchor_fixed_witnesses.tsv',fixed_cert),('anchor_weighted_witnesses.tsv',opt_cert)]:
            Path(name).write_text(''.join(' '.join(map(str,e))+'\n' for e in sorted(ids)))
        Path('anchor_fixed_mapping.tsv').write_text(''.join(f'{n} {p}\n' for n,p in sorted(fixed.items())))
    print(N,Q,Lbound,len(L),anchors,len(wilson),wils,all_j,f_count,w_count,len(cross),len({p for ps in U.values() for p in ps}),len(low_labels),len(assigned_cert),len(optimized_cert),sep='\t')

print('N\tQ\tL\trows_low\tmatched_rows\tWilson_rows\tWilson_high\tall_anchored_high\tfixed_high\tweighted_high\tall_cross_pairs\tD_high\tD_low\tfixed_label_anchor\toptimized_label_anchor')
for k in range(6,12):
    N=2**k;Q=N**3
    for Lb in (N+1,isqrt(N**3),N**2):
        analyze(N,Q,Lb,write=(N==2048 and Lb==isqrt(2048**3)))
# Exact cubic threshold coverage, no heuristic.
print("CUBIC_SCALES")
for k in range(6,12):
    N=2**k;Q=N**3
    hit={(n,p) for n,p in combined if n<=N and p<=Q}
    d=len({p for n,p in hit})
    rare={p for n,p in hit if p>N*N}
    count=Counter(p for n,p in hit if p>N*N)
    rows=defaultdict(set)
    for n,p in hit: rows[n].add(p)
    full=set()
    for n,ps in rows.items():
        full.update(p*q for p,q in combinations(sorted(ps),2))
    print(N,Q,d,d-N,len(hit),len(rare),sum(count.values()),len(full),sep='\t')
# Merge every positive pair across the union of the exact scan rectangles.
# Combining rows from two rectangles gives legitimate extra pairs, including
# some with one label outside the earlier rectangle.
rows=defaultdict(set)
for n,p in combined: rows[n].add(p)
pairs={}
for n,ps in sorted(rows.items()):
    for p,q in combinations(sorted(ps),2): pairs.setdefault(p*q,(n,p,q))
assert len(pairs)==len({(p,q) for n,p,q in pairs.values()})
with open('union_pairs.tsv','w') as f:
    for m,(n,p,q) in sorted(pairs.items()): f.write(f'{n} {p} {q} {m}\n')
print("UNION distinct pairs",len(pairs),"max",max(pairs))
# For all real x in [2^42,2^66], A(x) >= x^(1/6):
# test strict counting at every product endpoint and at final upper endpoint.
lo,hi=2**42,2**66
pts=[lo]+[m for m in sorted(pairs) if lo<m<hi]+[hi]
import bisect
s=sorted(pairs)
bad=[(x,bisect.bisect_left(s,x)) for x in pts if bisect.bisect_left(s,x)**6<x]
print("CONTINUOUS_SWEEP",len(pts),"failures",len(bad),"at endpoints",[(x,bisect.bisect_left(s,x)) for x in (lo,hi)])
if bad: print("first failure",bad[0])
bad2=[(x,bisect.bisect_left(s,x)) for x in pts if bisect.bisect_left(s,x)**40<x**7]
print("CONTINUOUS_SWEEP_EXP_7/40",len(pts),"failures",len(bad2))
assert not bad and not bad2

hi2=2**58
pts2=[lo]+[m for m in s if lo<m<hi2]+[hi2]
bad3=[x for x in pts2 if bisect.bisect_left(s,x)**5<x]
print("CONTINUOUS_SWEEP_EXP_1/5",len(pts2),"failures",len(bad3),"end",bisect.bisect_left(s,hi2))
assert not bad3
