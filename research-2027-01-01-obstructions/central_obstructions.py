"""Find and independently check label-disjoint Hall obstructions in central edges.

The optional --extract archive input is the previously computed 30 December
positive list, not a new scan. Default verifies the graph part of the small
published certificate. Arithmetic positive edges are independently checked
by central_obstructions_verify.cpp.
"""
import argparse, csv, io, zipfile
from collections import defaultdict, deque, Counter
from pathlib import Path
from math import isqrt

HERE=Path(__file__).resolve().parent

def sieve(Y):
    a=bytearray(b'\x01')*(Y+1);a[:2]=b'\x00\x00'
    for p in range(2,isqrt(Y)+1):
        if a[p]:a[p*p:Y+1:p]=b'\x00'*((Y-p*p)//p+1)
    return a

def connected_components(es):
    adj=defaultdict(list)
    for i,(u,v,r,k) in enumerate(es):
        adj[u].append((v,i));adj[v].append((u,i))
    unseen=set(adj)
    while unseen:
        root=unseen.pop();V={root};E=set();stack=[root]
        while stack:
            a=stack.pop()
            for b,i in adj[a]:
                E.add(i)
                if b in unseen:
                    unseen.remove(b);V.add(b);stack.append(b)
        yield V,[es[i] for i in sorted(E)]

def obstruction(V,es,pr):
    """Connected component, e>b. Return a connected Hall-deficient subset."""
    terminals=sorted(v for v in V if pr[v])
    if len(es)<=len(V)-len(terminals): return None
    adj=defaultdict(list)
    for i,(u,v,r,k) in enumerate(es):
        adj[u].append((v,i));adj[v].append((u,i))
    root=terminals[0] if terminals else min(V)
    par={root:(None,None)};q=deque([root]);T=set()
    target=None
    while q:
        u=q.popleft()
        if u!=root and pr[u] and target is None:target=u
        for v,i in adj[u]:
            if v not in par:
                par[v]=(u,i);q.append(v);T.add(i)
    assert len(par)==len(V)
    def path(v):
        out=set()
        while v!=root:
            v,i=par[v];out.add(i)
        return out
    if len(terminals)>=2:
        assert target is not None
        W=path(target);kind='prime_path'
    else:
        chords=sorted(set(range(len(es)))-T)
        required=1 if terminals else 2
        assert len(chords)>=required
        W=set()
        # Prefer the shortest individual chord witnesses, then union.
        ranked=[]
        for i in chords:
            u,v,_,_=es[i]
            w={i}|path(u)|path(v)
            ranked.append((len(w),i,w))
        ranked.sort(key=lambda t:(t[0],t[1]))
        for _,i,w in ranked[:required]:W|=w
        kind='prime_cycle' if terminals else 'two_cycles'
    sub=[es[i] for i in sorted(W)];nodes={x for u,v,_,_ in sub for x in (u,v)}
    assert len(sub)>sum(not pr[x] for x in nodes)
    assert len(list(connected_components(sub)))==1
    return kind,sub

def extract(zippath):
    pr=sieve(2**25)
    with zipfile.ZipFile(zippath) as z,open(HERE/'obstructions.tsv','w',encoding='ascii') as out,open(HERE/'prime_edges.tsv','w',encoding='ascii') as outj:
        out.write('X witness kind u v r k\n');outj.write('X u v r k\n')
        for j in range(8,25):
            X=1<<j;edges=[];J=0
            for row in csv.DictReader(io.StringIO(z.read(f'central_{j}.csv').decode('ascii'))):
                r,k=int(row['r']),int(row['k'])
                u,v=(r+1)//2+k,(r+1)//2-k
                if X//2<=v<u<X and u%2 and v%2:
                    assert X<r<2*X and pr[r]
                    if pr[u] and pr[v]:
                        J+=1;outj.write(f'{X} {u} {v} {r} {k}\n')
                    else: edges.append((u,v,r,k))
            assert len(edges)==len(set(edges))
            used=set();count=0
            # Initial components are vertex disjoint. A label can occur in
            # multiple components, so use a single global used set per block.
            for _,C in connected_components(edges):
                remaining=[e for e in C if e[2] not in used]
                while remaining:
                    found=None
                    for V,cs in connected_components(remaining):
                        w=obstruction(V,cs,pr)
                        if w is not None:
                            found=w;break
                    if found is None:break
                    kind,ws=found;count+=1
                    labs={e[2] for e in ws};assert not (labs & used);used|=labs
                    for u,v,r,k in ws:out.write(f'{X} {count} {kind} {u} {v} {r} {k}\n')
                    remaining=[e for e in remaining if e[2] not in used]

def check():
    pr=sieve(2**25);groups=defaultdict(list);J=Counter()
    def valid(X,u,v,r,k):
        assert X//2<=v<u<X and u%2 and v%2 and X<r<2*X and pr[r]
        assert u+v-1==r and u-v==2*k and k>0
    jrows=set()
    with open(HERE/'prime_edges.tsv') as f:
        assert next(f).split()==['X','u','v','r','k']
        for line in f:
            if not line.strip():continue
            X,u,v,r,k=t=tuple(map(int,line.split()));valid(X,u,v,r,k)
            assert pr[u] and pr[v] and t not in jrows;jrows.add(t);J[X]+=1
    with open(HERE/'obstructions.tsv') as f:
        assert next(f).split()==['X','witness','kind','u','v','r','k']
        for line in f:
            if not line.strip():continue
            X,i,kind,u,v,r,k=line.split();X,i,u,v,r,k=map(int,(X,i,u,v,r,k))
            valid(X,u,v,r,k);assert not(pr[u] and pr[v])
            groups[X,i,kind].append((u,v,r,k))
    counts=Counter();lengths=Counter();kinds=Counter();used=set();all_e=0
    for (X,i,kind),es in sorted(groups.items()):
        assert len(es)==len(set(es));nodes={w for u,v,_,_ in es for w in (u,v)}
        labs={r for _,_,r,_ in es};assert not used&labs;used|=labs
        assert len(list(connected_components(es)))==1
        b=sum(not pr[w] for w in nodes);assert len(es)>b
        t=len(nodes)-b
        if kind=='prime_path': assert t>=2
        elif kind=='prime_cycle': assert t==1 and len(es)>=len(nodes)
        elif kind=='two_cycles': assert t==0 and len(es)>len(nodes)
        else: raise AssertionError
        counts[X]+=1;lengths[len(es)]+=1;kinds[kind]+=1;all_e+=len(es)
    print('X,J,disjoint_obstructions,guaranteed')
    for j in range(8,25):
        X=1<<j;print(X,J[X],counts[X],J[X]+counts[X],sep=',')
    print('total J',sum(J.values()),'obstructions',sum(counts.values()),'sum lower',sum(J.values())+sum(counts.values()))
    print('kinds',dict(sorted(kinds.items())),'lengths',dict(sorted(lengths.items())),'edge rows',all_e,'distinct labels',len(used))
    return groups

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--extract');args=p.parse_args()
    if args.extract:extract(args.extract)
    check()
