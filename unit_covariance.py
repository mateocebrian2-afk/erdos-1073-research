"""Checks for UNIT_COVARIANCE.md. Use Python 3.10+ and NumPy."""
from collections import Counter
from math import isqrt, prod
from fractions import Fraction
import numpy as np
from cancellation import load, character, energy

def primes(B):
    return [l for l in range(7,B+1,6) if all(l%j for j in range(2,isqrt(l)+1))]

def root(l):
    return next(t for j in range(2,l) if (t:=pow(j,(l-1)//3,l))!=1)

def exp3(v,l,w):
    return (1,w,l-1-w).index(pow(v%l,(l-1)//3,l))

def masks(s,l,w):
    # Cubic reciprocity with omega reducing to w.
    x=3*s*(1+2*w)
    a,b=[exp3((1+t)*((l+1)//2),l,w) for t in (x,-x)]
    return (a+b)%3,(a-b)%3

def direct(s,z,aux,stats):
    q,m,chi=character(s)
    ind=np.array([-1]+[chi(i) for i in range(1,q)],dtype=np.int16)
    sets=[np.flatnonzero(ind==j) for j in range(3)]
    # Simultaneously reduce the circular product at several small primes.
    mod=prod(aux)
    assert mod<2**62
    f=np.zeros(q,dtype=np.int64)
    f[0]=1
    for a in sets[0]:
        f-=np.roll(f,a)
        f+=(f<0)*mod
    assert all(np.all(f[v]==f[v[0]]) for v in sets)
    theta=np.array([f[v[0]]-f[0] for v in sets])
    mat=np.zeros((3,3,3),dtype=np.int64)
    for i,S in enumerate(sets):
        for j in range(3):
            zero=np.count_nonzero(ind[(-S)%q]==j)
            for k,V in enumerate(sets):
                mat[i,j,k]=np.count_nonzero(ind[(V[0]-S)%q]==j)-zero
    mat=mat.reshape(9,3)
    v0=np.array([2,-1,-1],dtype=np.int64)
    for l in aux:
        if q==l: continue
        def mul(x,y):
            return np.outer(x,y).ravel()@mat%l
        one=np.full(3,l-1,dtype=np.int64)
        def power(x,n):
            u=one
            while n:
                if n&1: u=mul(u,x)
                x=mul(x,x)
                n//=2
            return u
        def inv(x):
            v=mul(np.roll(x,1),np.roll(x,2))
            assert np.array_equal(mul(v,x),q*one%l)
            return v*pow(q,-1,l)%l
        w=root(l)
        a,d=masks(s,l,w)
        assert a==exp3(q,l,w) and d==chi(l)
        u0=mul(theta%l,inv(v0))
        u1,u2=np.roll(u0,1),np.roll(u0,2)
        assert np.array_equal(power(u0,l),np.roll(u0,d))
        assert np.array_equal(mul(mul(u0,u1),u2),one)
        j=mul(u1,mul(u2,u2))
        top=[one,u0,mul(u0,u1)][d]
        # Check R = top / J^((l-1)/3) directly as a scalar.
        bot=power(j,(l-1)//3)
        r=next(b for b in range(3) if np.array_equal(top,bot*pow(w,b,l)%l))
        assert r==(-z*a)%3
        if d==0:
            split=power(mul(u0,mul(u0,u1)),(l-1)//3)
            assert np.array_equal(split,one*pow(w,r,l)%l)
        stats[d,a!=0]+=1

def survey(rows):
    pairs=[(s,z) for s,p,z in rows if p]
    s,z=zip(*pairs)
    W=len(s)-4
    edges=[(i,i+k,min(i,W-1)-max(i+k-4,0)+1)
           for k in range(1,5) for i in range(len(s)-k)]
    assert sum(w for i,j,w in edges)==10*W
    E=sum(energy(z[i:i+5]) for i in range(W))
    rho=Fraction(E-5*W,20*W)
    print('M W E rho',len(s),W,E,rho)
    # This part uses the proven formula with certified z, not new period products.
    for restricted in (False,True):
        left=set(range(len(edges)))
        observed=0
        used=0
        counts=[]
        for l in primes(5000):
            w=root(l)
            dec=[]
            for x,y in pairs:
                if (27*x*x+1)//4==l:
                    dec.append(None)
                    continue
                a,d=masks(x,l,w)
                r=(-a*y)%3
                dec.append((-a*r)%3 if a and (not restricted or d==0) else None)
            for h in list(left):
                i,j,c=edges[h]
                if dec[i] is None or dec[j] is None: continue
                left.remove(h)
                used+=c
                observed+=c*(2 if dec[i]==dec[j] else -1)
            lo=Fraction(observed-(10*W-used),20*W)
            hi=Fraction(observed+2*(10*W-used),20*W)
            assert lo<=rho<=hi
            counts.append((l,len(left),10*W-used,lo,hi))
            if not left: break
        print('split only' if restricted else 'all Frobenius classes')
        for n in sorted(set([1,2,3,4,5,10,20,30,50,100,len(counts),
                             next(j for j,row in enumerate(counts,1) if row[-1]<Fraction(1,10))])):
            if n<=len(counts):
                print('prime count, last, unseen edges, missing weight, interval',n,*counts[n-1])

def robust(rows):
    from bisect import bisect_right
    from itertools import accumulate
    s,z=zip(*[(s,z) for s,p,z in rows if p])
    visible=[any(pow((27*x*x+1)//4,(l-1)//3,l)!=1 for l in (7,13,19)) for x in s]
    assert len(s)-sum(visible)==188
    # Forget every label not seen by the three auxiliary primes.
    a=[]
    for t in range(len(s)-4):
        b=[z[i] for i in range(t,t+5) if visible[i]]
        a.append(max(energy(b+[c]*(5-len(b))) for c in range(3)))
    p=list(accumulate(a,initial=0))
    bl={(bisect_right(s,t//2),bisect_right(s,t)) for t in range(2133,757481)}
    high=max((Fraction(p[j-4]-p[i],j-i-4),s[i],s[j-1]) for i,j in bl)
    assert high[0]==Fraction(179,26) and len(bl)==7466
    print('three primes, unseen, dyadic blocks, worst upper bound and endpoints',
          visible.count(False),len(bl),*high)
    for L,b,d in [(235,7,1),(500,3976,637),(1000,6438,1074)]:
        F=[d*y-b*j for j,y in enumerate(p)]
        lo=F[0]
        for j in range(L-4,len(F)):
            lo=min(lo,F[j-(L-4)])
            assert F[j]<lo if L==235 else F[j]<=lo
        print('all blocks, minimum M, upper bound',L,Fraction(b,d),'strict' if L==235 else 'inclusive')

if __name__=='__main__':
    rows=load()
    stats=Counter()
    aux=primes(73)
    print('auxiliaries',aux)
    tests=[(s,z) for s,p,z in rows if (27*s*s+1)//4<30000]
    for s,z in tests: direct(s,z,aux,stats)
    print('direct conductors, tests, (d,visible)',len(tests),sum(stats.values()),sorted(stats.items()))
    survey(rows)
    robust(rows)
