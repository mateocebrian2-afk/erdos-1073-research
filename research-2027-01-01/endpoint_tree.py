"""Small executable reference for the output-sensitive product/remainder method.

All moduli here are positive. The moduli in a remainder tree need not be
coprime. The practical large scan uses endpoint_gcd.cpp instead.
"""
from math import gcd, isqrt, prod
from collections import defaultdict


def tree(values):
    assert values and all(x > 0 for x in values)
    t = [list(values)]
    while len(t[-1]) > 1:
        row = t[-1]
        t.append([prod(row[i:i+2]) for i in range(0, len(row), 2)])
    return t


def remainders(value, moduli):
    t = tree(moduli)
    r = [value % t[-1][0]]
    for level in reversed(t[:-1]):
        r = [r[i//2] % m for i, m in enumerate(level)]
    return r


def incidence_values(primes, vals):
    """Return all (i,p), 1-based i, p prime dividing vals[i-1]."""
    gt, pt = tree(vals), tree(primes)
    gs = [gcd(gt[-1][0], pt[-1][0])]
    for level in reversed(gt[:-1]):
        # A prime may divide both siblings: do not divide it out of the parent.
        gs = [gcd(gs[i//2], v) for i, v in enumerate(level)]
    result = []
    def factor(level, i, entries):
        if not entries:
            return
        if level == 0:
            p = primes[i]
            assert all(g == p for _, g in entries)
            result.extend((e,p) for e,_ in entries)
            return
        child = 2*i
        if child+1 >= len(pt[level-1]):
            factor(level-1,child,entries)
            return
        residue = remainders(pt[level-1][child], [g for _,g in entries])
        left, right = [], []
        for (e,g),r in zip(entries,residue):
            h = gcd(g,r)
            assert g % h == 0
            if h > 1: left.append((e,h))
            if g//h > 1: right.append((e,g//h))
        factor(level-1,child,left)
        factor(level-1,child+1,right)
    factor(len(pt)-1,0,[(i+1,g) for i,g in enumerate(gs) if g>1])
    return sorted(result)


def incidence_tree(primes, H):
    """Return all (e,p) with 1 <= e <= H, p prime, p|(e!-(-1)^e)."""
    vals = []
    f = 1
    for e in range(1,H+1):
        f *= e
        vals.append(f-(-1)**e)
    return incidence_values(primes,vals)


def general_incidence(N,Q):
    """I(N,Q) from the original question: exact n!+1 incidences."""
    vals=[];f=1
    for n in range(1,N+1):f*=n;vals.append(f+1)
    ps=[p for p,flag in enumerate(sieve(Q)) if flag]
    return incidence_values(ps,vals)


def general_direct(N,Q):
    out=[]
    for p,flag in enumerate(sieve(Q)):
        if not flag:continue
        f=1
        for n in range(1,min(N,p-1)+1):
            f=f*n%p
            if f==p-1:out.append((n,p))
    return sorted(out)


def central_values(H):
    a=1; b=1; vals=[]
    for k in range(1,H+1):
        a*=2*k-1; b*=4
        vals.append(abs(b+(-1)**k*a*a))
    assert all(v>0 for v in vals)
    return vals


def central_sieve(X,H):
    """Compute an exact short-k subgraph of CENTRAL_1073 on [X/2,X)."""
    assert X%4==0 and H<X//4
    a=sieve(2*X)
    ps=[r for r in range(X+1,2*X) if a[r]]
    actual=incidence_values(ps,central_values(H))
    expected=[]
    for r in ps:
        z=1; w=1
        for k in range(1,H+1):
            z=z*(2*k-1)%r; w=4*w%r
            if (w+(-1)**k*z*z)%r==0:expected.append((k,r))
    assert actual==sorted(expected)
    labels=defaultdict(set); J=0; edges=0
    for k,r in actual:
        u=(r+1)//2+k;v=(r+1)//2-k
        if not (X//2<=v<u<X and u%2 and v%2):continue
        edges+=1
        if a[u] and a[v]:J+=1
        elif a[u]:labels[v].add(r)
        elif a[v]:labels[u].add(r)
    from itertools import combinations
    U=set().union(*(set(combinations(sorted(S),2)) for S in labels.values()))
    print('central exact subset',X,H,'raw',len(actual),'edges',edges,'J',J,'U',len(U))

def sieve(Y):
    a=bytearray(b'\x01')*(Y+1);a[:2]=b'\x00\x00'
    for p in range(2,isqrt(Y)+1):
        if a[p]:
            a[p*p:Y+1:p]=b'\x00'*((Y-p*p)//p+1)
    return a


def direct(primes,H):
    hits=[]
    for p in primes:
        f=1
        for e in range(1,H+1):
            f=f*e%p
            if f == (-1)**e%p:hits.append((e,p))
    return sorted(hits)


def groups_from_hits(primes, H, k, X, hits):
    P=set(primes); groups=defaultdict(list)
    for e,p in hits:
        if e*e<=k*k*p and e+1<p: groups[p-1-e].append(p)
    out=set()
    for n,v in groups.items():
        if n+1 in P:v.append(n+1)
        v.sort()
        for i,p in enumerate(v):
            for q in v[i+1:]:
                if q>X:out.add((p,q,n))
    return out


if __name__=='__main__':
    for X,Y,k in [(100,300,1),(1000,2000,4),(4096,8192,2),(16384,32768,1)]:
        H=isqrt(k*k*Y);a=sieve(Y)
        ps=[p for p in range(X-H,Y+1) if a[p]]
        actual=incidence_tree(ps,H)
        expected=direct(ps,H)
        assert actual==expected
        groups=groups_from_hits(ps,H,k,X,actual)
        print(X,Y,k,'raw incidences',len(actual),'pairs with witnesses',len(groups))
    # Non-coprime moduli test, essential for the repeated-prime split.
    assert remainders(123456,[12,6,6,18,4]) == [123456%m for m in [12,6,6,18,4]]
    for X,H in [(4096,96),(16384,181),(65536,362)]: central_sieve(X,H)
    for N,Q in [(30,500),(70,5000),(150,22500)]:
        got=general_incidence(N,Q);assert got==general_direct(N,Q)
        print('general factorial incidence',N,Q,len(got))
    print('All exact tree checks passed.')
