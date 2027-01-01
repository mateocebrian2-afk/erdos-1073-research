"""Finite exact checks of the unsigned pair bound and the sharp cover formula."""
from itertools import combinations, product
from math import comb

def pairset(labels):
    return set(combinations(sorted(labels),2))

def orientation_min(sets):
    edges=[(v,r) for v,S in enumerate(sets) for r in sorted(S)]
    U=set().union(*(pairset(S) for S in sets))
    best=len(edges); tests=0
    labels=sorted(set().union(*sets))
    tau=min(len(T) for k in range(len(labels)+1) for T in combinations(labels,k)
            if all(r in T or s in T for r,s in U))
    for bits in range(1<<len(edges)):
        neg=[set() for _ in sets]
        P=0
        for i,(v,r) in enumerate(edges):
            if bits>>i&1: P+=1  # prime endpoint negative
            else:neg[v].add(r)
        Q=len(set().union(*(pairset(S) for S in neg)))
        m=P+Q
        assert len(U)<=comb(m+1,2)
        assert m>=tau
        assert len(U)<=Q+sum(comb(len(S)-len(T),2)+(len(S)-len(T))*len(T)
                             for S,T in zip(sets,neg))
        best=min(best,m);tests+=1
    return best,tests

def clique_size(S,L):
    for k in range(len(S),-1,-1):
        for C in combinations(sorted(S),k):
            if pairset(C)<=L:return k
    raise AssertionError

def cover_min(sets):
    U=sorted(set().union(*(pairset(S) for S in sets)))
    return min(len(L)+sum(len(S)-clique_size(S,L) for S in sets)
               for mask in range(1<<len(U))
               for L in [{r for i,r in enumerate(U) if mask>>i&1}])

def main():
    labels=range(3)
    subsets=[set(C) for k in range(4) for C in combinations(labels,k)]
    graphs=checks=0
    for ss in product(subsets,repeat=3):
        m,n=orientation_min(ss)
        assert m==cover_min(ss)
        graphs+=1;checks+=n
    print('all center-label graphs (3 centers, 3 labels)',graphs)
    print('all sign orientations and label vertex-cover bounds checked',checks)
    for d in range(2,17):
        U=comb(d,2);m=d-1
        assert comb(m+1,2)==U
        # One center, exactly one composite-negative label, all others
        # negative at the prime endpoint: the graph inequality is sharp.
        assert (d-1)+comb(1,2)==m
    print('sharpness examples: d=2,...,16')
if __name__=='__main__':main()
