"""Combine complete independent scans of disjoint prime intervals."""
from pathlib import Path
from collections import defaultdict
from itertools import combinations
from math import isqrt,log
import sys, os
N=int(os.environ.get("CUBIC_N","2048"))
Q=N**3
L=int(os.environ.get("CUBIC_L",str(2**30+1)))
W=int(os.environ.get("CUBIC_W",str(2**29)))
assert 2<=L<=Q and W>0
shard_count=(Q-L+W)//W
data=Path(sys.argv[1] if len(sys.argv)>1 else "artifacts")
prior=Path(sys.argv[2] if len(sys.argv)>2 else "prior.tsv")
out=Path(sys.argv[3] if len(sys.argv)>3 else "cubic_results")
out.mkdir(exist_ok=True)
new=set()
prime_count=0
for i in range(shard_count):
    lo=L+i*W
    hi=min(Q,lo+W-1)
    directory=data/f"cubic-shard-{i}"
    lines=(directory/"scan.log").read_text().splitlines()
    result=[l for l in lines if l.startswith("RESULT ")]
    assert len(result)==1,(i,result)
    _,n,a,b,pc,d,j=result[0].split()
    assert (int(n),int(a),int(b))==(N,lo,hi)
    segments=[]
    for l in lines:
        if l.startswith("segment "):
            _,idx,al,bl,pc_seg,act=l.split()
            segments.append(tuple(map(int,(al,bl,pc_seg,act))))
    segments.sort()
    assert segments[0][0]==lo and segments[-1][1]==hi
    assert all(segments[j][1]+1==segments[j+1][0] for j in range(len(segments)-1))
    assert sum(s[2] for s in segments)==int(pc)
    assert sum(s[3] for s in segments)==int(d)
    hits=[tuple(map(int,l.split())) for l in (directory/"incidences.tsv").read_text().splitlines()]
    assert len(set(hits))==len(hits)==int(j)
    assert len({p for n,p in hits})==int(d)
    assert all(1<=n<=N and lo<=p<=hi for n,p in hits)
    new.update(hits);prime_count+=int(pc)
old={tuple(map(int,l.split())) for l in prior.read_text().splitlines() if int(l.split()[0])<=N}
assert all(p<L for n,p in old)
allrows=old|new
labels={p for n,p in allrows}
for p in labels:
    assert p>=2 and all(p%d for d in range(2,isqrt(p)+1)),p
for n,p in allrows:
    f=1
    for j in range(2,n+1): f=f*j%p
    assert f==p-1,(n,p)
byprime=defaultdict(list)
byrow=defaultdict(list)
for n,p in allrows: byprime[p].append(n);byrow[n].append(p)
chosen=defaultdict(list)
for p,ns in byprime.items():chosen[min(ns)].append(p)
stars=set()
pairs={}
for n,ps in chosen.items():
    ps.sort()
    for q in ps[1:]:stars.add((n,ps[0],q,ps[0]*q))
for n,ps in byrow.items():
    for p,q in combinations(sorted(ps),2): pairs.setdefault((p,q),n)
assert len(stars)==len(labels)-len(chosen)
assert len({m for n,p,q,m in stars})==len(stars)
assert len({p*q for p,q in pairs})==len(pairs)
def save(name,records):
    with open(out/name,"w") as f:
        for record in sorted(records): f.write(" ".join(map(str,record))+"\n")
save("new_incidences.tsv",new)
save("cubic_incidences.tsv",allrows)
save("cubic_stars.tsv",stars)
save("cubic_pairs.tsv",((n,p,q,p*q) for (p,q),n in pairs.items()))
summary=f"""N={N}, Q=N^3={Q}
New prime interval sieved: {L}..{Q}
New primes checked: {prime_count}
New distinct labels: {len({p for n,p in new})}
New incidences: {len(new)}
Full distinct labels D: {len(labels)}
D-N: {len(labels)-N}
Full incidences I: {len(allrows)}
Least-witness rows R: {len(chosen)}
D-R: {len(stars)}
Distinct squarefree semiprimes using all rows: {len(pairs)}
All prime labels and positive incidences independently verified by trial division and direct modular factorials.
"""
print(summary,end="")
(out/"cubic_summary.txt").write_text(summary)
