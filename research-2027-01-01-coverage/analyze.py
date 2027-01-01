from collections import defaultdict,deque
from itertools import combinations
from math import isqrt,log
import sys
rows=[tuple(map(int,l.split())) for l in open(sys.argv[1] if len(sys.argv)>1 else 'incidences.tsv')]
assert len(rows)==len(set(rows))
def isprime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def valid(n,p):
    x=1
    for j in range(2,n+1): x=x*j%p
    return (x+1)%p==0
for p in {p for n,p in rows}: assert isprime(p),p
for n,p in rows: assert valid(n,p),(n,p)
print("independent direct modular verification:",len(rows),"incidences")
def analyze(N,Q,write=False):
    adj=defaultdict(list)
    for n,p in rows:
        if n<=N and p<=Q: adj[p].append(n)
    # Exact maximum bipartite matching via augmenting paths.
    right={}
    def augment(p,seen):
        for n in adj[p]:
            if n in seen: continue
            seen.add(n)
            if n not in right or augment(right[n],seen):
                right[n]=p
                return True
        return False
    for p in adj: augment(p,set())
    matched=set(right.values())
    S=set(adj)-matched
    R=set()
    todo=deque(S)
    while todo:
        p=todo.popleft()
        for n in adj[p]:
            if n not in R:
                R.add(n)
                assert n in right
                q=right[n]
                if q not in S: S.add(q);todo.append(q)
    assert len(S)-len(R)==len(adj)-len(right)
    def stars(ps):
        groups=defaultdict(list)
        for p in ps: groups[min(adj[p])].append(p)
        out=[]
        for n,labels in groups.items():
            labels.sort()
            for q in labels[1:]: out.append((n,labels[0],q,labels[0]*q))
        assert len(out)==len(ps)-len(groups)
        assert len({m for n,p,q,m in out})==len(out)
        return groups,out
    groups,products=stars(set(adj))
    _,hallproducts=stars(S)
    assert len(hallproducts)>=len(S)-len(R)
    count=sum(len(v)//2 for v in groups.values())
    # All pairs supported by a common row, regardless of chosen witness.
    fullrows=defaultdict(list)
    for p,ns in adj.items():
        for n in ns: fullrows[n].append(p)
    pairs={}
    for n,ps in fullrows.items():
        for p,q in combinations(sorted(ps),2): pairs.setdefault((p,q),n)
    assert len(pairs)>=len(products)
    assert len({p*q for p,q in pairs})==len(pairs)
    if write:
        with open('star_witnesses.tsv','w') as f:
            for a in sorted(products): f.write(' '.join(map(str,a))+'\n')
        with open('all_pairs.tsv','w') as f:
            for (p,q),n in sorted(pairs.items()): f.write(f'{n} {p} {q} {p*q}\n')
        with open('hall_witnesses.tsv','w') as f:
            for a in sorted(hallproducts): f.write(' '.join(map(str,a))+'\n')
    print(N,Q,len(adj),sum(map(len,adj.values())),len(groups),len(adj)-N,len(products),len(adj)-len(right),len(hallproducts),count,len(pairs),max((m for n,p,q,m in products),default=0),sep='\t')
print("N\tQ\tD\tI\tRmin\tD-N\tD-Rmin\tHallDef\tHallStars\tDisjointPairs\tAllPairs\tMaxProduct")
for N in (512,1024,2048,3072,4096):
    for k in (20,24,27,30): analyze(N,2**k,write=(N==4096 and k==30))
