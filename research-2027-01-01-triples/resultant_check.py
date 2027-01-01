from collections import defaultdict,Counter
from math import isqrt,log
from pathlib import Path
import sympy as sp

H=32
x=sp.Symbol("x")
F=[sp.Poly(1,x,domain=sp.ZZ)]
for h in range(1,2*H+1): F.append(F[-1]*sp.Poly(x+h,x,domain=sp.ZZ))
R={}
with open("resultants.tsv","w") as out:
    for h in range(1,H+1):
        a=F[h]-1
        g=sp.Poly(1,x,domain=sp.ZZ)
        for k in range(1,H+1):
            g=g*sp.Poly(x+h+k,x,domain=sp.ZZ)
            b=g-1
            r=int(sp.resultant(a,b))
            assert r!=0
            assert abs(r)<= (2*(3*H+1)**k)**h
            if h<=8 and k<=8:
                # Independent integer determinant of explicit Sylvester matrix
                mat=[]
                aa=list(map(int,a.all_coeffs()));bb=list(map(int,b.all_coeffs()))
                for i in range(k): mat.append([0]*i+aa+[0]*(k-i-1))
                for i in range(h): mat.append([0]*i+bb+[0]*(h-i-1))
                assert abs(int(sp.Matrix(mat).det(method="bareiss")))==abs(r)
            R[h,k]=r
            out.write(f"{h}\t{k}\t{r}\n")
print("Nonzero resultants:",len(R),"; independent exact determinant cross-checks: 64")
print("Max resultant bit length:",max(abs(r).bit_length() for r in R.values()))

def triple_counts(rows):
    by=defaultdict(set)
    for n,p in rows:
        assert n<p
        by[p].add(n)
    counts=Counter()
    for p,ns in by.items():
        for n in ns:
            for h in range(1,H+1):
                if n+h in ns:
                    for k in range(1,H+1):
                        if n+h+k in ns:
                            counts[p,h,k]+=1
    for (p,h,k),t in counts.items():
        assert abs(R[h,k])%p**t==0,(p,h,k,t)
    return sum(counts.values()),len(counts),max(counts.values(),default=0)

small=[]
for p in sp.primerange(2,10001):
    f=1
    for n in range(1,p):
        f=f*n%p
        if f==p-1: small.append((n,p))
print("Exhaustive primes<=10000, short triples / types / max root count:",triple_counts(small))
prior=[tuple(map(int,l.split())) for l in open("prior.tsv")]
print("Prior complete scan, short triples / types / max root count:",triple_counts(prior))
print("Prior scan restricted p>4096:",triple_counts([(n,p) for n,p in prior if p>4096]))

for N in (512,1024,2048,4096):
    for H0 in (8,16,32):
        blocks=defaultdict(lambda:defaultdict(set))
        for n,p in prior:
            if n<=N and p>N: blocks[(n-1)//H0][p].add(n)
        vals=[]
        for j in range((N+H0-1)//H0):
            labels=blocks[j]
            I=sum(map(len,labels.values()))
            rows=set().union(*labels.values()) if labels else set()
            bad=any(len(v)>2 for v in labels.values())
            vals.append((I-len(rows),I-H0,bad))
        print("BLOCKS",N,H0,len(vals),"bad",sum(v[2] for v in vals),
              "positive occupied-row surplus",sum(v[0]>0 for v in vals),
              "positive full-row surplus",sum(v[1]>0 for v in vals),
              "max occupied-row surplus in good block",max(v[0] for v in vals if not v[2]))
