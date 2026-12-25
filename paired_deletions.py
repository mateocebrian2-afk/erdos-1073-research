"""Checks for PAIRED_DELETIONS.md. Run from repository root with assertions.
The exact inequalities for single deletions use integer arithmetic.
Sign and covariance diagnostics use the square roots of the edge weights.
"""
from itertools import combinations, islice
from math import asin, ceil, comb, isqrt, log, pi, sqrt
from random import Random
import numpy as np
from cancellation import load, character, energy

def data(rows,X):
    H=isqrt(X)
    labels=[]
    small=[]
    for s,p,z in rows:
        if not (p and X<s<=2*X): continue
        q,m,chi=character(s)
        assert H*H<=isqrt(q)
        ratios=[None]+[chi(m+j) for j in range(1,(2*H+1)//3+1)]
        c=(-ratios[3])%3
        b=(ratios[1]+c)%3
        def value(t):
            a=0
            while t%3==0:
                t//=3
                a+=c
            w=int(t%3==1)
            return (a+c-w*b+ratios[((1+w)*t+1)//3])%3
        v=[value(n) for n in range(H//2+1,H+1)]
        assert v==[chi(n) for n in range(H//2+1,H+1)]
        labels.append(z)
        small.append(v)
    return np.array(labels,dtype=np.int16),np.array(small,dtype=np.int16).T

def exact_sign(a,b,c):
    # Sign of a + b sqrt(2) + c sqrt(3), with integer coefficients.
    def two(x,y):
        if not x or not y or (x>0)==(y>0):
            return int(x+y>0)-int(x+y<0)
        return (1 if x>0 else -1)*(1 if x*x>2*y*y else -1)
    t=two(a,b)
    if not c: return t
    if not t or (c>0)==(t>0): return 1 if c>0 else -1
    return t*two(a*a+2*b*b-3*c*c,2*a*b)

def check(rows,X):
    z,F=data(rows,X)
    P,M=F.shape
    W=M-4
    L=ceil(log(M))
    E=sum(energy(list(z[i:i+5])) for i in range(W))
    rho=(E-5*W)/(20*W)
    print('X, M, pool, L, energy, windows',X,M,P,L,E,W)
    groups=[]
    for k in range(1,5):
        i=np.arange(M-k)
        w=np.minimum(i,M-5)-np.maximum(i+k-4,0)+1
        groups.append(w)
    assert sum(map(sum,groups))==10*W
    def scores(y):
        a,b,c=np.zeros((3,len(y)),dtype=np.int64)
        ee=np.full(len(y),5*W,dtype=np.int64)
        for k,w in enumerate(groups,1):
            t=(3*(y[:,k:]==y[:,:-k]).astype(np.int16)-1)
            ee+=t@w
            a+=t@((w==1).astype(int)+2*(w==4))
            b+=t@(w==2)
            c+=t@(w==3)
        v=(a+sqrt(2)*b+sqrt(3)*c)/2
        sig=np.sign(v)
        for j in np.flatnonzero(abs(v)<1e-6):
            sig[j]=exact_sign(int(a[j]),int(b[j]),int(c[j]))
        return v,sig,ee
    assert scores(z[None,:])[2][0]==E
    def run(batches):
        count=agree=ties=bad1=bad2=0
        total=np.zeros(5)
        for x in batches:
            u,i,e=scores((z-x)%3)
            v,j,f=scores((z+x)%3)
            count+=len(x)
            agree+=int((i*j>0).sum())
            ties+=int((i*j==0).sum())
            bad1+=int((e>=7*W).sum())
            bad2+=int((f>=7*W).sum())
            total+=np.array([e.sum(),f.sum(),u@u,v@v,u@v])
        print('trials, energy failures (-,+), sign agreements, ties',count,bad1,bad2,agree,ties)
        print('mean energies, normalized second moments (-,+,mixed)',
              *(f'{x:.5f}' for x in total/(count*W*np.array([1,1,5,5,5]))))
        print('agreement',f'{agree/count:.5f}')
    print('All single deletions')
    run([F])
    print('rho and limiting sign formula at this rho',f'{rho:.5f}',f'{0.5+asin(rho)/pi:.5f}')
    cases=comb(P,L)
    if cases<=400000:
        print('All subsets',cases)
        it=combinations(range(P),L)
    else:
        print('Deterministic sample from',cases)
        rng=Random(X)
        it=(rng.sample(range(P),L) for _ in range(12000))
    def blocks():
        while batch:=list(islice(it,256)):
            yield F[np.array(batch)].sum(axis=1,dtype=np.int16)%3
    run(blocks())

def wide(rows,X):
    # Check the long version directly on random subsets, reconstructing every
    # large factor through a short fraction by the Euclidean algorithm.
    rng=Random(1073*X)
    H=X*X//2
    pool=range(H//2+1,H+1)
    group=[(s,z) for s,p,z in rows if p and X<s<=2*X]
    z=np.array([v for s,v in group])
    values=[rng.sample(pool,10) for _ in range(60)]
    F=[]
    for s,v in group:
        q,m,chi=character(s)
        K=isqrt(q)
        c=(-chi(m+3))%3
        b=(chi(m+1)+c)%3
        def short(t):
            assert 0<t<=K
            a=0
            while t%3==0:
                t//=3
                a+=c
            w=int(t%3==1)
            return (a+c-w*b+chi(m+((1+w)*t+1)//3))%3
        def term(a):
            r,t=q,a
            u,d=0,1
            while t>K:
                j=r//t
                r,t=t,r-j*t
                u,d=d,u-j*d
            assert (d*a-t)%q==0
            return (short(t)-short(abs(d)))%3
        def trial(V):
            x=0
            for n in V:
                assert 4*n<=m
                y=term(2*n)
                assert y==chi(2*n) and (y+chi(n)+chi(4*n))%3==0
                x+=y
            return x%3
        F.append([trial(V) for V in values])
    a=np.array(F).T
    print('Wide check X, M, trials, reconstructed factors',X,len(z),len(a),10*a.size)
    for sign in (-1,1):
        tot=[sum(energy(x[i:i+5]) for i in range(len(x)-4)) for x in ((z+sign*a)%3).tolist()]
        print('sign, sum of energies, total windows, failures',sign,sum(tot),len(tot)*(len(z)-4),
              sum(t>=7*(len(z)-4) for t in tot))

if __name__=='__main__':
    rows=load()
    for X in (3000,5000,10000,40000,160000,320000):
        check(rows,X)
    wide(rows,5000)
