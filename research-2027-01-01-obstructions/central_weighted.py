"""Half-integral packing upgrade of label-disjoint obstruction certificate.

A triangle of paths through a three-label composite center has three
two-edge obstructions, each assigned weight 1/2. Each label is used twice.
"""
import argparse,csv,io,zipfile
from pathlib import Path
from collections import defaultdict,Counter
from itertools import combinations
from central_obstructions import sieve, connected_components
HERE=Path(__file__).resolve().parent

def base_paths():
    groups=defaultdict(list)
    for line in (HERE/'obstructions.tsv').read_text().splitlines()[1:]:
        X,i,kind,u,v,r,k=line.split();X,i,u,v,r,k=map(int,(X,i,u,v,r,k))
        groups[X,i,kind].append((u,v,r,k))
    return groups

def extract(archive):
    pr=sieve(2**25);groups=base_paths()
    used={r for es in groups.values() for _,_,r,_ in es};assert len(used)==sum(len({r for _,_,r,_ in es}) for es in groups.values())
    output=[];upgrades=0
    with zipfile.ZipFile(archive) as z:
        for j in range(8,25):
            X=1<<j
            candidates=defaultdict(list)
            for row in csv.DictReader(io.StringIO(z.read(f'central_{j}.csv').decode('ascii'))):
                r,k=int(row['r']),int(row['k'])
                u,v=(r+1)//2+k,(r+1)//2-k
                if X//2<=v<u<X and u%2 and v%2 and bool(pr[u])!=bool(pr[v]):
                    candidates[v if pr[u] else u].append((u,v,r,k))
            for (x,i,kind),es in sorted(groups.items()):
                if x!=X:continue
                if kind=='prime_path' and len(es)==2:
                    endpoints={v for a,b,_,_ in es for v in (a,b)}
                    centers=[v for v in endpoints if not pr[v]]
                    if len(centers)==1:
                        for e in sorted(candidates[centers[0]]):
                            if e[2] not in used:
                                used.add(e[2]);upgrades+=1
                                for pair in combinations(es+[e],2):output.append((X,1,'prime_path',pair))
                                break
                        else:output.append((X,2,kind,es))
                        continue
                output.append((X,2,kind,es))
    with open(HERE/'weighted_obstructions.tsv','w',encoding='ascii') as f:
        f.write('X witness twice_weight kind u v r k\n')
        for i,(X,w,kind,es) in enumerate(output,1):
            for u,v,r,k in es:f.write(f'{X} {i} {w} {kind} {u} {v} {r} {k}\n')
    print('triangle upgrades found',upgrades)

def check():
    pr=sieve(2**25);groups=defaultdict(list);J=Counter()
    for line in (HERE/'prime_edges.tsv').read_text().splitlines()[1:]:
        X,*_=map(int,line.split());J[X]+=1
    for line in (HERE/'weighted_obstructions.tsv').read_text().splitlines()[1:]:
        X,i,w,kind,u,v,r,k=line.split();X,i,w,u,v,r,k=map(int,(X,i,w,u,v,r,k))
        assert w in (1,2) and X//2<=v<u<X and u%2 and v%2 and X<r<2*X
        assert pr[r] and not(pr[u] and pr[v]) and u+v-1==r and u-v==2*k and k>0
        groups[X,i,w,kind].append((u,v,r,k))
    capacity=Counter();weight=Counter();witnesses=Counter();all_edges=set()
    for (X,i,w,kind),es in groups.items():
        assert len(es)==len(set(es));nodes={v for a,b,_,_ in es for v in (a,b)}
        assert len(list(connected_components(es)))==1
        assert len(es)>sum(not pr[v] for v in nodes)
        labs={r for _,_,r,_ in es}
        for r in labs:capacity[r]+=w
        assert all(capacity[r]<=2 for r in labs)
        weight[X]+=w;witnesses[X]+=1
        all_edges.update((X,*e) for e in es)
    print('X,J,witnesses,twice_weight,integer_guarantee')
    total=0
    for j in range(8,25):
        X=1<<j;g=J[X]+(weight[X]+1)//2;total+=g
        print(X,J[X],witnesses[X],weight[X],g,sep=',')
    print('total distinct residual positive edges',len(all_edges),'labels',len(capacity),'twice_weight',sum(weight.values()),'summed guarantee',total)
    return all_edges

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--extract');args=p.parse_args()
    if args.extract:extract(args.extract)
    check()
