from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import factorial,gcd,isqrt
from pathlib import Path
import sys

prior_path=sys.argv[1] if len(sys.argv)>1 else '../research-2027-01-01-coverage/incidences.tsv'
cubic_path=sys.argv[2] if len(sys.argv)>2 else '../research-2027-01-01-triples/cubic-results/cubic_incidences.tsv'
prior={tuple(map(int,l.split())) for l in open(prior_path)}
cubic={tuple(map(int,l.split())) for l in open(cubic_path)}
data=prior|cubic

# Integer ratio nonvanishing, all pairs up to 128.
F=[factorial(n)+1 for n in range(129)]
for n in range(1,129):
    for m in range(n+1,129):
        assert F[m]//gcd(F[n],F[m])>=F[n]
print("Exact reduced-ratio checks:",128*127//2)

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def prime_sample(start,count):
    p=start+1
    out=[]
    while len(out)<count:
        if prime(p):out.append(p)
        p+=1
    return out

def local_coefficients(q,ns,R):
    K=len(ns)
    M=q//(16*R)
    t0=q//4
    assert M>=1 and 0<t0<=t0+2*(M-1)<q
    W=[min(j+1,2*M-1-j) for j in range(2*M-1)]
    assert sum(W)==M*M
    total=Counter()
    diag=Fraction(0)
    hits=0
    nonhit_counts=[]
    def variance(C,K0):
        # C is the complex coefficient numerator, with denominator M^2.
        D=Counter()
        for k,c in C.items():
            assert 0<k<q
            D[k]+=c
            D[q-k]+=c
        # Coefficients of Re(S)-K0[ q | b ] + K0/q at k!=0.
        const=2*K0*M*M
        ss=q*q*sum(d*d for d in D.values())-2*q*const*sum(D.values())+(q-1)*const*const
        assert ss>=0
        den=(2*M*M*q)**2
        # Independent dense evaluation of the same exact sum on small moduli.
        if q<10000:
            assert ss==sum((q*D[k]-const)**2 for k in range(1,q))
        return Fraction(ss,den)
    for n in ns:
        z=F[n]%q
        if z==0:
            hits+=1; continue
        C=Counter({((t0+j)*z)%q:w for j,w in enumerate(W)})
        assert sum(C.values())==M*M and 0 not in C
        diag+=variance(C,1)
        total.update(C)
        nonhit_counts.append(C)
    assert sum(total.values())==(K-hits)*M*M
    centered_nonhit=variance(total,K-hits)
    V=variance(total,K)
    return hits,V,diag,centered_nonhit

print("SAMPLED_LOCAL_ENERGIES N K qcount R J mu sumV sumDiag centeredNonhit")
for N,qn in ((32,24),(64,24),(128,12)):
    anchors=[p-1 for p in range(N//2,N+1) if prime(p)]
    X=isqrt(N**5)
    qs=prime_sample(X,qn)
    assert qs[-1]<=N**3
    for R in (2,4):
        J=0;V=Fraction(0);D=Fraction(0);C=Fraction(0)
        for q in qs:
            h,v,d,c=local_coefficients(q,anchors,R)
            J+=h;V+=v;D+=d;C+=c
        mu=len(anchors)*sum((Fraction(1,q) for q in qs),Fraction(0))
        print(N,len(anchors),len(qs),R,J,float(mu),float(V),float(D),float(C))

# Some finite checks of prime mass for nonzero signed linear combinations.
cases=0;positive=0
N=32
ns=[p-1 for p in range(N//2,N+1) if prime(p)]
X=isqrt(N**5)
qs=prime_sample(X,100)
for n,m in combinations(ns,2):
    for s in (-4,-3,-2,-1,1,2,3,4):
        for t in (-4,-3,-2,-1,1,2,3,4):
            W=s*F[m]-t*F[n]
            assert W!=0
            prod=1;cnt=0
            for q in qs:
                if W%q==0: prod*=q;cnt+=1
            assert abs(W)%prod==0 and X**cnt<=abs(W)
            cases+=1;positive+=cnt
print("Signed prime-mass checks:",cases,"tested prime divisibilities:",positive)

# Actual high-band hit counts in the completed, exact cubic dataset.
print("HIGH_BAND_HITS N K J distinct_q")
for N in (64,128,256,512,1024,2048):
    low=isqrt(N**5)
    high=N**3
    anchors=[p-1 for p in range(N//2,N+1) if prime(p)]
    for k in sorted({min(x,len(anchors)) for x in (1,4,8,16,32,len(anchors))}):
        rows=set(anchors[:k])
        hits={(n,q) for n,q in data if n in rows and low<q<=high}
        assert len({(n+1)*q for n,q in hits})==len(hits)
        print(N,k,len(hits),len({q for n,q in hits}))
