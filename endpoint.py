"""Exact interval certificates for ENDPOINT.md. Run with assertions enabled."""
from bisect import bisect_right
from fractions import Fraction
from itertools import accumulate
from pathlib import Path
from cancellation import character, energy, load

def norm(a,b):
    return a*a-a*b+b*b

def diff(x,y):
    return norm(x[0]-y[0],x[1]-y[1])%9

def rows():
    raw={int(t[0]): tuple(map(int,t[2:4])) for t in
         (line.split() for line in Path('cr_certified.tsv').read_text().splitlines()[1:])}
    old={}
    for path in sorted(Path('.').glob('level0_fast_[AB][12].txt')):
        for line in path.read_text().splitlines():
            s,q,_,_,a,b,_,h,*_=line.split()
            s,q,a,b,h=map(int,(s,q,a,b,h))
            assert s not in old and 4*q==27*s*s+1
            assert (1-a-b)%2==(a-2*b)%2==0
            g=((1-a-b)//2,(a-2*b)//2)
            assert norm(*g)==h
            old[s]=g
    out=[]
    for s,p,z in load():
        if not p: continue
        x,y=raw[s]
        q,m,chi=character(s)
        if next(v for a in range(2,q) if (v:=chi(a)))==2:
            x,y=x-y,-y
        assert y%3==z and (x+y)%3==2
        if s in old:
            a,b=old[s]
            assert (a-x)%3==(b-y)%3==0 and (norm(x,y)-norm(a,b))%9==3
        out.append((s,z,(x,y),old.get(s)))
    print('Pair rows, numerical unit overlaps',len(out),sum(g is not None for s,z,t,g in out))
    return list(zip(*out))

def scan():
    s,z,T,G=rows()
    n=len(s)
    assert n==4835 and s[-1]==756213
    for a in [757479,757481]:
        assert (((9*a*a+1)//2)*((27*a*a+1)//4)<10**25)==(a==757479)
    lags=[]
    for k in range(1,5):
        d=[diff(x,y) for x,y in zip(T,T[k:])]
        assert d==[3*(x!=y) for x,y in zip(z,z[k:])]
        both=[i for i in range(n-k) if G[i] is not None and G[i+k] is not None]
        assert all(diff(G[i],G[i+k])==d[i] for i in both)
        lags.append(list(accumulate((2-r for r in d),initial=0)))
        print('k, twice real correlation, unit overlap',k,lags[-1][-1],len(both))
    e=[]
    for i in range(n-4):
        w=5+sum(P[i+5-k]-P[i] for k,P in enumerate(lags,1))
        assert w==energy(z[i:i+5])
        e.append(w)
    E=list(accumulate(e,initial=0))
    print('Total, windows, mean',E[-1],len(e),Fraction(E[-1],len(e)))
    # E[j]-E[i] < b*(j-i)/d iff d*E[j]-b*j < d*E[i]-b*i.
    def certify(L,b,d=1,strict=False):
        a=[d*v-b*i for i,v in enumerate(E)]
        v=None
        for j in range(L-4,len(a)):
            i=j-(L-4)
            if v is None or a[i]<v: v=a[i]
            assert a[j]<v if strict else a[j]<=v
    certify(114,7,strict=True)
    for L,b,d,lo,hi in [(113,7,1,293367,311495),(114,272,39,293367,313183),
                         (200,247,40,29747,51623),
                         (500,3165,579,29747,101425),(1000,5607,1074,29747,170277)]:
        i,j=s.index(lo),s.index(hi)+1
        assert j-i>=L and d*(E[j-4]-E[i])==b*(j-i-4)
        if L==113: assert j-i==113
        else: certify(L,b,d)
        print('Attainment',L,lo,hi,j-i,E[j-4]-E[i],j-i-4,Fraction(b,d))
    # Every real X in [1,757481/2) is covered by t=floor(2X).
    # Blocks are [i,j) in zero-based row indices.
    def block(t):
        return bisect_right(s,t//2),bisect_right(s,t)
    blocks=set()
    last_bad=0
    for t in range(2,757481):
        i,j=block(t)
        if j-i>=5 and E[j-4]-E[i]>=7*(j-i-4):
            last_bad=t
        if t>=2133: blocks.add((i,j))
    assert last_bad==2132
    i,j=block(last_bad)
    print('Last exception t, s range, M, energy, windows',last_bad,s[i],s[j-1],j-i,E[j-4]-E[i],j-i-4)
    assert len(blocks)==7466 and min(j-i for i,j in blocks)==25
    def lag(i,j,k):
        P=lags[k-1]
        return P[j-k]-P[i]
    def weighted(i,j):
        return Fraction(sum((5-k)*lag(i,j,k) for k in range(1,5)),20*(j-i))
    for L in (25,31,100,500):
        r=[(i,j) for i,j in blocks if j-i>=L]
        print('Dyadic M >=',L,'blocks',len(r))
        for k in range(1,5):
            print('lag upper',k,max(Fraction(lag(i,j,k),2*(j-i-k)) for i,j in r))
        print('weighted upper',max(weighted(i,j) for i,j in r))
        print('mean upper, attaining endpoints',*max((Fraction(E[j-4]-E[i],j-i-4),s[i],s[j-1]) for i,j in r))

if __name__=='__main__':
    scan()
