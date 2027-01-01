"""Recompute the unsigned label-pair graph from the 30 December central scan.

Optional --extract ZIP extracts only the path subgraph to central_paths.tsv.
Default checks that small certificate and recomputes U, minimum vertex cover,
and certifies the exact sign-free minimum when the cover bound equals the one-center orientation upper bound.
"""
from pathlib import Path
import argparse, csv, io, zipfile
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
from math import comb,isqrt

HERE=Path(__file__).resolve().parent
def sieve(Y):
    a=bytearray(b'\x01')*(Y+1);a[:2]=b'\x00\x00'
    for p in range(2,isqrt(Y)+1):
        if a[p]:a[p*p:Y+1:p]=b'\x00'*((Y-p*p)//p+1)
    return a

def extract(zippath):
    pr=sieve(2**25)
    with zipfile.ZipFile(zippath) as z, open(HERE/'central_paths.tsv','w',encoding='ascii') as f:
        f.write('X v p r k\n')
        for j in range(8,25):
            X=1<<j;groups=defaultdict(list)
            for row in csv.DictReader(io.StringIO(z.read(f'central_{j}.csv').decode('ascii'))):
                r,k=int(row['r']),int(row['k'])
                u,v=(r+1)//2+k,(r+1)//2-k
                if X//2<=v<u<X and u%2 and v%2 and bool(pr[u])!=bool(pr[v]):
                    assert X<r<2*X and pr[r]
                    if pr[u]: groups[v].append((u,r,k))
                    else: groups[u].append((v,r,k))
            for v,rs in sorted(groups.items()):
                if len(rs)>1:
                    for p,r,k in sorted(rs):
                        f.write(f'{X} {v} {p} {r} {k}\n')

@lru_cache(None)
def prime(p):
    return p>=2 and (p==2 or p%2 and all(p%q for q in range(3,isqrt(p)+1,2)))

def components(edges):
    E=set(edges)
    while E:
        seed=next(iter(E)); V=set(seed)
        while True:
            new=V|{x for t in E if any(v in V for v in t) for x in t}
            if new==V: break
            V=new
        C={t for t in E if t[0] in V};E-=C
        yield C

@lru_cache(None)
def min_cover(edges):
    if not edges:return 0
    comps=list(components(edges))
    if len(comps)>1:return sum(min_cover(tuple(sorted(c))) for c in comps)
    u,v=edges[0]
    return 1+min(min_cover(tuple(t for t in edges if u not in t)),
                 min_cover(tuple(t for t in edges if v not in t)))

def verify_label(r,k):
    # This direct Python check is optional; the independent C++ verifier
    # verifies every edge by exact ordinary modular arithmetic much faster.
    a=b=1
    for j in range(1,k+1):
        a=a*(2*j-1)%r;b=4*b%r
    return (b+(-1)**k*a*a)%r==0

def check():
    groups=defaultdict(lambda:defaultdict(set)); rows=set()
    with open(HERE/'central_paths.tsv') as f:
        assert next(f).split()==['X','v','p','r','k']
        for line in f:
            if not line.strip():continue
            X,v,p,r,k=t=tuple(map(int,line.split()))
            assert t not in rows;rows.add(t)
            assert X//2<=p<X and X//2<=v<X and p%2 and v%2
            assert X<r<2*X and p+v-1==r and abs(p-v)==2*k and k>0
            assert prime(p) and prime(r) and not prime(v)
            assert r not in groups[X][v]
            groups[X][v].add(r)
    Bsum=Usum=tausum=0
    print('X,centers,B,U,maxdegree,tau,orientation_upper')
    for j in range(8,25):
        X=1<<j; L=groups[X]
        assert all(len(s)>=2 for s in L.values())
        B=sum(comb(len(s),2) for s in L.values())
        U=set().union(*(set(combinations(sorted(s),2)) for s in L.values()))
        deg=defaultdict(int)
        for r,q in U:deg[r]+=1;deg[q]+=1
        tau=min_cover(tuple(sorted(U)))
        upper=sum(len(ls)-1 for ls in L.values())
        assert tau<=upper
        assert tau==upper  # in these data the exact sign-free minimum is pinned down
        print(X,len(L),B,len(U),max(deg.values(),default=0),tau,upper,sep=',')
        Bsum+=B;Usum+=len(U);tausum+=tau
    print('total prior paths',Bsum,'distinct label pairs',Usum,'exact covers',tausum,'path edges',len(rows))
    return rows

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--extract');args=p.parse_args()
    if args.extract:extract(args.extract)
    check()
