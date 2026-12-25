"""Recover exact Eisenstein sums using rational bounds. See CR_CERTIFIED.md."""
from fractions import Fraction as R
from math import isqrt
import sys
from pathlib import Path
from cr_weights import Q,job

def mul(a,b):
    x,y = a
    u,v = b
    return (x*u-y*v,x*v+y*u-y*v)

def conj(a):
    x,y = a
    return x-y,-y

def norm(a):
    x,y = a
    return x*x-x*y+y*y

def recover(row):
    s,j,a,b,c,d,e,f = map(int,row.split())
    q = (27*s*s+1)//4
    D = 3*q
    N = job(s)[3]
    assert 61 <= q and s <= 757479 and s%2 and 0<=j<3
    # A, B and C have denominator Q. B is conjugated in the formula.
    A = (a,b)
    B = conj((c,d))
    C = (e,f)
    # |eps-A/conj(A)| <= 2*err(A)/|A| in the same scaling.
    delta = 40*N*(N+1)//2 + (Q//10**8+1)
    size = isqrt(norm(A))
    assert size>delta
    eps_err = R(2*delta,size)
    # floor(2^60 sqrt(D)) and 3.141592653589793238 < pi < ...239
    r = isqrt(D*Q*Q)
    k = R(r*10**18,Q*3141592653589793238)
    assert 0<k<1100000
    # |k - sqrt(D)/pi| < 10^-12
    U = mul(mul(A,A),B)
    v = tuple((w+k*uv/norm(A))/(2*Q) for w,uv in zip(C,U))
    x,y = mul(v,[(1,0),(-1,-1),(0,1)][j])
    X,Y = round(x),round(y)
    err_B = R(41*N,Q)+R(1,10**18)
    err_C = R(40*N,Q)+R(1,10**12)
    abs_B = R(isqrt(norm(B))+1,Q)
    err = (err_C+(k+R(1,10**12))*err_B+(k*eps_err+R(1,10**12))*abs_B)/2
    # There is at most one possible lattice point, since distinct ones
    # have distance >=1. This test proves no other point can be T.
    assert err<1 and norm((x-X,y-Y)) < (1-err)**2, (s,float(err),float(x-X),float(y-Y))
    m=(q-1)//3
    assert (m-X-Y)%3==0
    t=(m-X-Y)//3
    assert min(t,t+X,t+Y)>=0
    return s,X,Y,err

def previous():
    prev={}
    for path in ['level0_1e9.txt']+['level0_fast_'+k+'.txt' for k in ('A1','A2','B1','B2')]:
        for row in Path(path).read_text().splitlines():
            s,q,c,b = map(int,row.split()[:4])
            assert s not in prev and q==(27*s*s+1)//4
            prev[s]=(c==0,b)
    return prev

if __name__=='__main__':
    items={}
    errors=[]
    for path in sys.argv[1:]:
        for line in Path(path).read_text().splitlines():
            s,x,y,err = recover(line)
            assert s not in items
            items[s]=(x,y)
            errors.append((err,s))
    e,who=max(errors)
    print(len(items),'recovered, largest bound',float(e),'at',who)
    if not __debug__: raise RuntimeError('Assertions required')
    primes=dict(tuple(map(int,r.split())) for r in Path('primes.in').read_text().splitlines())
    prev=previous()
    assert {s:b for s,(_,b) in prev.items()} == {s:b for s,b in primes.items() if s<=300001 or (b and s<=700001)}
    for s,(x,y) in items.items():
        assert s in primes
        if s in prev: assert prev[s][0]==(y%3==0),s
    if set(items)=={s for s in primes if 1<s<=401}:
        for s,(x,y) in items.items():
            q=(27*s*s+1)//4
            m=(q-1)//3
            root=next(t for i in range(2,q) if (t:=pow(i,m,q))!=1)
            c=[0,0,0]
            factorial=1
            for i in range(1,m+1):
                factorial=factorial*i%q
                r=pow(i,m,q)
                c[0 if r==1 else 1 if r==root else 2]+=1
            assert (x,y,y%3==0)==(c[0]-c[2],c[1]-c[2],factorial==1)
        print('Direct T and factorial checks passed.')
        sys.exit()
    # At s=1, q=7, m!=2. Take chi(2)=omega so T=1+omega.
    items[1]=(1,1)
    assert set(items)=={s for s,b in primes.items() if b or 27*s*s+1<4*610000000000}
    print("total",len(items),"previous",len(prev))
    def report(seq):
        seq=list(seq)
        print(len(seq),sum(items[s][1]%3==0 for s in seq),max(seq))
    for L in (700001,757479):
        report(s for s in items if primes[s] and s<=L)
    for bound in (3300000000000,3310000000000):
        report(s for s in items if primes[s] and (27*s*s+1)//4<bound)
    report(s for s in items if s>300001 and (27*s*s+1)//4<610000000000)
    report(s for s in items if (27*s*s+1)//4<610000000000)
    with open('cr_certified.tsv','w') as out:
        print('s','p_prime','X','Y','CR',sep='\t',file=out)
        for s,(x,y) in sorted(items.items()):
            print(s,primes[s],x,y,int(y%3==0),sep='\t',file=out)
