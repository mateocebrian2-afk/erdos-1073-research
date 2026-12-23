"""Numerical check of the three classical congruences used in the eighth-index lemma (SPECIAL_INDICES.md),
for all primes p = 8f+1 below 2e5, with p = a^2+b^2 (a = 1 mod 4) and p = c^2+2d^2 (c = 1 mod 4):
  binom(4f,2f) = 2a,  binom(4f,f) = (-1)^f 2c,  binom(3f,f) = +-2a   (mod p).  Usage: python3 octic_binomials.py"""
from math import isqrt
def primes(N):
    s=bytearray([1])*(N+1); s[0]=s[1]=0
    for i in range(2,isqrt(N)+1):
        if s[i]: s[i*i::i]=bytearray(len(s[i*i::i]))
    return [i for i in range(N+1) if s[i]]
def rep(p,k):
    for y in range(1,isqrt(p//k)+1):
        r=p-k*y*y; x=isqrt(r)
        if x*x==r: return x,y
from collections import Counter
stats=Counter(); n=0
for p in primes(200000):
    if p%8!=1: continue
    f=(p-1)//8
    G={}; g=1
    for i in range(1,4*f+1):
        g=g*i%p
        if i in (f,2*f,3*f,4*f): G[i//f]=g
    inv=lambda v: pow(v,p-2,p)
    B1=G[4]*inv(G[2]*G[2])%p          # binom(4f,2f)
    B2=G[4]*inv(G[1]*G[3])%p          # binom(4f,f)
    B3=G[3]*inv(G[1]*G[2])%p          # binom(3f,f)
    a,b=rep(p,1)
    if a%2==0: a,b=b,a
    c,d=rep(p,2)
    a4 = a if a%4==1 else -a          # normalize a = 1 mod 4
    c4 = c if c%4==1 else -c          # normalize c = 1 mod 4
    def which(B):
        out=[]
        for name,val in (("2a",2*a4),("2c",2*c4),("2b",2*b),("2d",2*d)):
            if B%p==val%p: out.append("+"+name)
            if B%p==(-val)%p: out.append("-"+name)
        i=G[4]  # sqrt(-1)
        for name,val in (("2a i",2*a4*i),("2c i",2*c4*i)):
            if B%p==val%p: out.append("+"+name)
            if B%p==(-val)%p: out.append("-"+name)
        return ",".join(out) or "none"
    n+=1
    stats[("binom(4f,2f)",which(B1))]+=1
    stats[("binom(4f,f)",which(B2),"f%2="+str(f%2))]+=1
    stats[("binom(3f,f)",which(B3),"f%2="+str(f%2))]+=1
print("primes:",n)
for k,v in sorted(stats.items()): print(v,k)
