"""Finite tests for UNIT_DISTRIBUTION.md. Python 3.10+ and NumPy."""
from collections import Counter
from pathlib import Path
import numpy as np
import subprocess
from math import factorial

def norm(z):
    x,y=z
    return x*x-x*y+y*y

def conj(z):
    x,y=z
    return x-y,-y

def mul(z,w):
    x,y=z
    a,b=w
    return x*a-y*b,x*b+y*a-y*b

def trace(z):
    return 2*z[0]-z[1]

def add(*terms):
    return tuple(map(sum,zip(*terms)))

def sc(n,z):
    return n*z[0],n*z[1]

def red(z,n):
    return z[0]%n,z[1]%n

one=(1,0)
roots=[one,(0,1),(-1,-1)]

def character(q):
    m=(q-1)//3
    r=next(t for i in range(2,q) if (t:=pow(i,m,q))!=1)
    return r

def prediction(t,v,w,c):
    return red(add(t,sc(-3,v),sc(9,add(w,v,sc(-1,mul(c,v)),sc(int(c==one),t)))),27)

def direct(s,t):
    # Compute theta_0 = product (1-Z^a) in (Z/81)[Z]/(Z^q-1).
    # In the period basis 1 = -eta_0-eta_1-eta_2.
    q=(27*s*s+1)//4
    m=(q-1)//3
    r=character(q)
    labels={1:0,r:1,q-1-r:2}
    ind=np.array([-1]+[labels[pow(k,m,q)] for k in range(1,q)],dtype=np.int64)
    sets=[np.flatnonzero(ind==j) for j in range(3)]
    def moment(power):
        z=[sum((m-k if power==1 else k**power) for k in map(int,S) if k<=m) for S in sets]
        return z[0]-z[2],z[1]-z[2]
    assert moment(0)==t
    v,w=moment(1),moment(2)
    c=roots[ind[3]]
    g=prediction(t,v,w,c)
    assert red(g,9)==red(add(t,sc(-3,v)),9)
    assert (norm(g)-norm(t)+3*trace(mul(conj(t),v))+9*int(c==one))%27==0
    f=np.zeros(q,dtype=np.int16)
    f[0]=1
    if q==251431:
        raw=subprocess.check_output(['./unit_product'],input=(' '.join(map(str,sets[0]))).encode())
        f=np.frombuffer(raw,dtype=np.uint8).astype(np.int16)
        assert f.size==q
    else:
        for a in sets[0]:
            f-=np.roll(f,a)
            f[f<0]+=81
    assert all(np.all(f[S]==f[S[0]]) for S in sets)
    theta=np.array([int(f[S[0]])-int(f[0]) for S in sets],dtype=np.int64)%81
    # Compute eta_i eta_j by counting decompositions of 0 and
    # of one representative from each class as a sum of two elements.
    M=np.zeros((3,3,3),dtype=np.int64)
    for i,S in enumerate(sets):
        for j in range(3):
            zero=np.count_nonzero(ind[(-S)%q]==j)
            for k,U in enumerate(sets):
                M[i,j,k]=np.count_nonzero(ind[(U[0]-S)%q]==j)-zero
    M=M.reshape(9,3)%81
    def times(a,b):
        return (np.outer(a,b).ravel()@M)%81
    identity=np.array([80,80,80],dtype=np.int64)
    def power(a,n):
        b=identity
        while n:
            if n&1: b=times(a,b)
            n//=2
            a=times(a,a)
        return b
    def inv(a):
        b=power(a,26*27-1)
        assert np.array_equal(times(a,b),identity)
        return b
    v0=np.array([2,80,80],dtype=np.int64)
    w0=times(np.roll(v0,1),inv(v0))
    target=power(times(np.roll(theta,1),inv(theta)),26)
    base=power(w0,52)
    # Check the prediction directly and check injectivity of the two generators.
    assert np.array_equal(target,times(power(base,g[0]),power(np.roll(base,1),g[1])))
    powers=[power(base,i) for i in range(27)]
    assert len({tuple(times(a,np.roll(b,1))) for a in powers for b in powers})==729
    return g

def prior():
    result={}
    for path in sorted(Path('.').glob('level0_fast_[AB][12].txt')):
        for line in path.read_text().splitlines():
            s,q,_,_,a,b,_,h,*_=line.split()
            s,q,a,b,h=map(int,(s,q,a,b,h))
            assert q==(27*s*s+1)//4 and s not in result
            assert (1-a-b)%2==0 and (a-2*b)%2==0
            g=((1-a-b)//2,(a-2*b)//2)
            assert norm(g)==h
            # Reversing the coset order conjugates the exponent.
            nu=-(1+3*s)//2*pow(3*s,-1,q)%q
            if character(q)!=nu:
                assert character(q)==q-1-nu
                g=conj(g)
            result[s]=g
    return result

def report(rows,title):
    # Columns: gamma = -1, -omega, -omega^2 modulo 3.
    d=Counter((h,r) for s,p,h,r,H in rows)
    print(title,len(rows))
    for h in (1,4,7):
        print('h+ mod 9 =',h,*[d[h,r] for r in range(3)])
    print('Totals',*[sum(d[h,r] for h in (1,4,7)) for r in range(3)])

def main():
    old=prior()
    rows=[]
    tests=[]
    first={}
    lifts=Counter()
    for line in Path('cr_certified.tsv').read_text().splitlines()[1:]:
        s,p,x,y,cr=map(int,line.split())
        if s==1: continue
        t=x,y
        q=(27*s*s+1)//4
        H=norm(t)
        h=(H-3)%9
        r=[red(sc(-1,u),3) for u in roots].index(red(t,3))
        assert H%3==1 and (r==0)==bool(cr)
        if q<30000 or s==193:
            g=direct(s,t)
            assert norm(g)%9==h and red(g,3)==red(t,3)
            tests.append((q,g))
            if s in (17,193):
                assert p and (norm(g)%27,H%27)==(4,7)
                residue=factorial((q-1)//3)%q
                print('Same residues',s,(9*s*s+1)//2,q,norm(g)%27,H%27,g,'factorial',residue)
                assert (residue==1)==bool(cr)
        if s in old:
            g=old[s]
            assert norm(g)%9==h and red(g,3)==red(t,3)
            lifts[red(add(g,sc(-1,t)),9)]+=1
        rows.append((s,p,h,r,H))
        first.setdefault((h,r),q)
    assert len(rows)==len(set(z[0] for z in rows))==22787
    assert set(old)<=set(z[0] for z in rows)
    print('Exact ring checks (q, gamma mod 27)',tests)
    print('Earlier numerical coordinates',len(old),'differences mod 9',sorted(lifts.items()))
    print('First q in each cell',sorted(first.items()))
    report([z for z in rows if 27*z[0]**2+1<2440000000000],'All q > 7 below 610000000000')
    report([z for z in rows if z[1]],'Prime pairs q > 7, pq < 10^25')
    report([z for z in rows if z[1] and z[0]>700001],'New pair range')
    for j in (0,1,2):
        report([z for z in rows if z[1] and z[0]%3==j],f'Prime pairs, s = {j} mod 3')

if __name__=='__main__':
    main()
