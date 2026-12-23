"""Bateman-Horn prediction for the Jacobi-Wilson family and comparison with jf_12000.txt.
s = 2t+1, p = (9s^2+1)/2 = 18t^2+18t+5, q = (27s^2+1)/4 = 27t^2+27t+7."""
import math
N=2*10**6
sieve=bytearray([1])*(N+1); sieve[0]=sieve[1]=0
for i in range(2,int(N**.5)+1):
    if sieve[i]: sieve[i*i::i]=bytearray(len(sieve[i*i::i]))
primes=[i for i in range(N+1) if sieve[i]]
def chi4(l): return 0 if l%2==0 else (1 if l%4==1 else -1)
def chi3(l): return 0 if l%3==0 else (1 if l%3==1 else -1)
def omega(l):
    if l in (2,3): return 0
    return 2+chi4(l)+chi3(l)
# accelerated Bateman-Horn constant
C=1/((math.pi/4)*(math.pi/(3*math.sqrt(3))))
for l in primes:
    C*=(1-omega(l)/l)/(1-1/l)**2/((1-chi4(l)/l)*(1-chi3(l)/l))
print("Bateman-Horn constant C = %.5f"%C)
rows=[list(map(int,l.split())) for l in open('jf_12000.txt')]
both={r[0]:r for r in rows if r[2]==1}
F1={s for s,r in both.items() if r[3]==0}
for S in (1000,2000,4000,8000,12000):
    pred=sum(C/(math.log(18*t*t+18*t+5)*math.log(27*t*t+27*t+7)) for t in range(0,(S-1)//2+1))
    obs=sum(1 for s in both if s<=S); obs1=sum(1 for s in F1 if s<=S)
    print("s<=%5d: p,q both prime: obs %4d, BH %7.1f, ratio %.3f | with F=1: obs %3d, BH/3 %6.1f"%(S,obs,pred,obs/pred,obs1,pred/3))
mem=sorted(((9*s*s+1)//2*((27*s*s+1)//4),s) for s in F1)
print("members u=pq (F=1):",len(mem))
for u,s in mem[:20]: print("  s=%d p=%d q=%d u=%d"%(s,(9*s*s+1)//2,(27*s*s+1)//4,u))
open('jacobi_members.txt','w').write("".join("%d %d %d %d\n"%(u,s,(9*s*s+1)//2,(27*s*s+1)//4) for u,s in mem))
