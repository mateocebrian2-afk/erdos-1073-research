"""Reproduce SYMMETRY91.md. Python 3.10+, NumPy and compiled coset91."""
from bisect import bisect_right
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import accumulate,product
import subprocess
import numpy as np
from cancellation import load,character,energy
from unit_covariance import masks,root

def direct(s,y,results):
    q,m,chi=character(s)
    ind=np.array([-1]+[chi(i) for i in range(1,q)],dtype=np.int16)
    sets=[np.flatnonzero(ind==j) for j in range(3)]
    payload=' '.join(map(str,[q,m,*sets[0]])).encode()
    f=np.frombuffer(subprocess.check_output(['./coset91'],input=payload),dtype=np.uint8)
    assert len(f)==q and f.max()<91
    assert all(np.all(f[v]==f[v[0]]) for v in sets)
    theta=np.array([int(f[v[0]])-int(f[0]) for v in sets],dtype=np.int64)
    mat=np.zeros((3,3,3),dtype=np.int64)
    for i,S in enumerate(sets):
        for j in range(3):
            zero=np.count_nonzero(ind[(-S)%q]==j)
            for k,V in enumerate(sets):
                mat[i,j,k]=np.count_nonzero(ind[(V[0]-S)%q]==j)-zero
    mat=mat.reshape(9,3)
    v0=np.array([2,-1,-1],dtype=np.int64)
    report=[]
    for l in (7,13):
        def mul(x,t):
            return np.outer(x,t).ravel()@mat%l
        one=np.full(3,l-1,dtype=np.int64)
        def power(x,n):
            u=one
            while n:
                if n&1: u=mul(u,x)
                x=mul(x,x)
                n//=2
            return u
        a,d=masks(s,l,root(l))
        assert d==chi(l)
        for t in (theta%l,v0%l):
            assert np.array_equal(power(t,l),np.roll(t,d))
            assert np.array_equal(mul(t,mul(np.roll(t,1),np.roll(t,2))),q*one%l)
        h=(l-1)//3 if d==0 else (l*l+l+1)//3
        b=power(theta%l,h)
        c=power(v0%l,h)
        # Equality in the period basis checks all embeddings at once.
        factors=[j for j in range(1,l) if pow(j,3,l)==1] if d==0 else [1]
        def hits(t):
            return [j for j in range(3) if any(np.array_equal(t,u*np.roll(c,-j)%l) for u in factors)]
        for t in range(3):
            assert hits(np.roll(b,t))==([(y-t)%3] if a else [0,1,2])
        if not a:
            assert d and q%l==1 and np.array_equal(c,b) and len(set(c))==1
        if d==0:
            # Directly enumerate the three base-field evaluations.
            evals=[]
            for x1 in range(l):
                for x2 in range(l):
                    x=np.array([x1,x2,(-1-x1-x2)%l])
                    if np.array_equal(mat@x%l,np.outer(x,x).ravel()%l): evals.append(x)
            assert len(evals)==3 and a
            def exceptional(t,x):
                vals=[pow(int(np.roll(t,j)@x),h,l) for j in range(3)]
                assert len(set(vals))==2
                return next(j for j in range(3) if vals.count(vals[j])==1)
            for x in evals:
                assert (exceptional(theta,x)-exceptional(v0,x))%3==y
            if s%l==0:
                coeff=power(theta%l,(l-1)//6).tolist()
                assert len(set(coeff))==2 and coeff.count(coeff[-y])==1
        results[l,'split' if d==0 else ('inert' if a else 'blind')]+=1
        report.append(str(hits(b)[0]) if a else '*')
    print('direct',s,q,y,*report)

def exact_blocks(s,z,seen):
    choices=[(j,) if ok else (0,1,2) for j,ok in zip(z,seen)]
    @lru_cache(None)
    def cost(word):
        return energy(word)
    def advance(dp,ch,penalty=0):
        out={}
        for state,val in dp.items():
            for x in ch:
                word=state+(x,)
                key=word[-4:]
                h=val+(cost(word)-penalty if len(word)==5 else 0)
                if key not in out or out[key]<h:out[key]=h
        return out
    def solve(i,j,penalty=0):
        dp={():0}
        for ch in choices[i:j]:dp=advance(dp,ch,penalty)
        return dp
    # Merge all starts up to j-L for a linear scan with fixed L.
    L=304
    dp={}
    largest=-10**9
    for j in range(L,len(s)+1):
        dp=advance(dp,choices[j-1],7)
        for state,val in solve(j-L,j,7).items():
            if state not in dp or dp[state]<val:dp[state]=val
        largest=max(largest,max(dp.values()))
    assert largest<0
    i,j=s.index(66535),s.index(107067)+1
    assert j-i==303 and max(solve(i,j).values())==2093
    print('all blocks M>=304 maximum E-7W',largest,'M=303 witness E/W',Fraction(2093,299))
    whole=max(solve(0,len(s)).values())
    W=len(s)-4
    print('all pairs worst E/W',Fraction(whole,W),'minimum mismatch',Fraction(25*W-whole,30*W))
    upper=[]
    for t in range(W):
        b=[z[i] for i in range(t,t+5) if seen[i]]
        upper.append(max(energy(b+[c]*(5-len(b))) for c in range(3)))
    p=list(accumulate(upper,initial=0))
    bl={(bisect_right(s,t//2),bisect_right(s,t)) for t in range(2133,757481)}
    assert len(bl)==7466
    # Evaluate every block that can fail or beat the claimed maximum.
    failures=[]
    best=Fraction()
    for i,j in sorted(bl):
        w=j-i-4
        if 16*(p[j-4]-p[i])<109*w:continue
        score=max(solve(i,j).values())
        if score>=7*w:failures.append((j-i,s[i],s[j-1],score))
        if j-i>=36 and Fraction(score,w)>best:
            best=Fraction(score,w)
            where=s[i],s[j-1],score,w
    assert best==Fraction(109,16) and len(failures)==36 and max(failures)[0]==35
    print('dyadic count, failures, largest failing block (M,s1,sM,E)',len(bl),len(failures),max(failures))
    print('dyadic M>=36 maximum mean, witness',best,where)

def survey(rows):
    s,z=zip(*[(s,z) for s,p,z in rows if p])
    W=len(s)-4
    edges=[(i,j)for t in range(W) for i in range(t,t+5) for j in range(i+1,t+5)]
    for l in (7,13):
        labels=[masks(x,l,root(l)) for x in s]
        for kind in ('split','inert','visible'):
            v=[a!=0 and (kind=='visible' or (d==0)==(kind=='split')) for a,d in labels]
            f=Counter((z[j]-z[i])%3 for i,j in edges if v[i] and v[j])
            print('lag mix',l,kind,sum(v),[f[t] for t in range(3)],'unequal',f[1]+f[2],sum(f.values()))
        f=Counter((s[i]%l,s[i+1]%l,(z[i+1]-z[i])%3)for i in range(len(s)-1))
        print('consecutive residue/residue/difference cells and minimum',l,len(f),min(f.values()))
    f=Counter((x%91,y) for x,y in zip(s,z))
    print('residue/phase cells and minimum',len(f),min(f.values()))
    seen=[x%91 not in (9,30,61,82) for x in s]
    print('blind classes',sorted(Counter(x%91 for x,ok in zip(s,seen) if not ok).items()))
    assert all(ok==any(masks(x,l,root(l))[0]!=0 for l in (7,13))for x,ok in zip(s,seen))
    weights=(2,3,4,8,0,0)
    # Exhaust all 4^5 marked windows. -1 denotes a hidden label.
    for a in product(range(-1,3),repeat=5):
        b=[x for x in a if x!=-1]
        r=5-len(b)
        visible=sum(x!=y for j,x in enumerate(b) for y in b[:j])
        for extra in product(range(3),repeat=r):
            d=(25-energy(b+list(extra)))//3
            assert 2*d>=weights[r]*visible-int(r==1)
    n=Counter()
    diff=Counter()
    for t in range(W):
        b=[z[i] for i in range(t,t+5) if seen[i]]
        r=5-len(b)
        n[r]+=1
        for i,x in enumerate(b):
            for y in b[i+1:]:diff[(y-x)%3]+=weights[r]
    A=sum(diff.values())
    D=diff[1]+diff[2]
    assert 20*sum(t*n[t] for t in range(6))<=9*W
    assert 4*(n[1]-8*n[4])>=W and 80*(max(diff.values())-min(diff.values()))<=A
    print('windows by hidden count',[n[i] for i in range(6)])
    print('weighted differences',[diff[i] for i in range(3)],'unequal',D,A,'threshold',12*W+n[1],A)
    print('lower bound on total mismatch',Fraction(D-n[1],20*W))
    exact_blocks(s,z,seen)

if __name__=='__main__':
    rows=load()
    stats=Counter()
    for s,p,y in rows:
        if (27*s*s+1)//4<260000:direct(s,y,stats)
    print('direct by type',sorted(stats.items()))
    survey(rows)
