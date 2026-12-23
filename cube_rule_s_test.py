"""Does the cube root ((q-1)/3)! mod q (level-0 Jacobi primes q=(27s^2+1)/4) follow cubic characters of
expressions in s (as+b, (3s+-1)/2, (9s^2+1)/2, ...) or of small primes?  Solves the linear system over F_3.
Usage: python3 cube_rule_s_test.py   (reads jf_12000.txt)"""
import itertools, sys
rows=[list(map(int,l.split())) for l in open('jf_12000.txt')]
def cls_exp(v,q,s):
    t=pow(3*s%q,q-2,q); i2=(q+1)//2
    wp=((q-1+t)%q)*i2%q; wm=((q-1+q-t)%q)*i2%q
    return 0 if v==1 else 1 if v==wp else 2 if v==wm else None
cands={}
def add(name,f): cands[name]=f
for a,b in [(1,1),(1,-1),(3,1),(3,-1),(2,1),(2,-1),(1,2),(1,-2),(6,1),(6,-1),(9,1),(9,-1),(27,1),(27,-1),(1,3),(1,-3),(4,1),(4,-1),(3,2),(3,-2)]:
    add(f"{a}s{b:+d}",lambda s,a=a,b=b:a*s+b)
add("s",lambda s:s)
for pr in [2,3,5,7,11,13]: add(str(pr),lambda s,pr=pr:pr)
add("(3s+1)/2",lambda s:(3*s+1)//2); add("(3s-1)/2",lambda s:(3*s-1)//2)
add("(s+1)/2",lambda s:(s+1)//2); add("(s-1)/2",lambda s:(s-1)//2)
add("(9s^2+1)/2",lambda s:(9*s*s+1)//2)
names=list(cands)
E=[];Y=[]
for s,q,pp,F,*_ in rows:
    row=[]
    ok=True
    for n in names:
        a=cands[n](s)%q
        if a==0: ok=False;break
        c=cls_exp(pow(a,(q-1)//3,q),q,s)
        if c is None: ok=False;break
        row.append(c)
    if ok: E.append(row); Y.append(F)
print(len(E),"primes,",len(names),"candidates")
# single-candidate agreement: best affine map F = u*c + v mod 3
for j,n in enumerate(names):
    best=max(sum((u*r[j]+v)%3==y for r,y in zip(E,Y)) for u in range(3) for v in range(3))
    if best>0.45*len(E): print("  candidate",n,"agreement",best,"/",len(E))
# full linear system over F_3: F = sum c_j x_j + d
import random
def solve(rowsA,ys):
    m=len(rowsA[0])+1
    M=[r+[1,y] for r,y in zip(rowsA,ys)]
    piv=0; rank=0
    for col in range(m):
        pr=None
        for i in range(rank,len(M)):
            if M[i][col]%3: pr=i;break
        if pr is None: continue
        M[rank],M[pr]=M[pr],M[rank]
        inv=1 if M[rank][col]%3==1 else 2
        M[rank]=[(x*inv)%3 for x in M[rank]]
        for i in range(len(M)):
            if i!=rank and M[i][col]%3:
                f=M[i][col]; M[i]=[(a-f*b)%3 for a,b in zip(M[i],M[rank])]
        rank+=1
    incons=sum(1 for r in M if all(x%3==0 for x in r[:-1]) and r[-1]%3)
    return rank,incons
print("full system (all candidates + constant): rank, inconsistent rows =",solve(E,Y))
# control: random labels
random.seed(1); Yr=[random.randrange(3) for _ in Y]
print("control with random labels:",solve(E,Yr))
