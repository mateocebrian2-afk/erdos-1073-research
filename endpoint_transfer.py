"""Small exact checks for the two transfer statements in ENDPOINT.md."""
from collections import Counter
from math import isqrt
from cancellation import load,character

def recover(s):
    q,m,chi=character(s)
    K=isqrt(q)
    H=(2*K+1)//3
    # Logs to base omega of the successive ratios D_j / D_(j-1).
    ratios=[None]+[chi(m+j) for j in range(1,H+1)]
    c=(-ratios[3])%3
    b=(ratios[1]+c)%3
    def small(t):
        v=0
        while t%3==0:
            t//=3
            v+=c
        w=1 if t%3==1 else 0
        j=((1+w)*t+1)//3
        assert 1<=j<=H
        return (v+ratios[j]+c-w*b)%3
    logs=[None]+[small(a) for a in range(1,K+1)]
    value=0
    for a in range(1,m+1):
        for d in range(1,K+1):
            t=d*a%q
            t=min(t,q-t)
            if t<=K:
                value+=logs[t]-logs[d]
                break
        else: raise AssertionError(a)
    return value%3

# Eisenstein integers modulo 27.
D=27
roots=[(1,0),(0,1),(-1,-1)]
def add(*a):
    return tuple(sum(t)%D for t in zip(*a))
def scale(n,a):
    return (n*a[0]%D,n*a[1]%D)
def mul(a,b):
    x,y=a
    u,v=b
    return ((x*u-y*v)%D,(x*v+y*u-y*v)%D)
def norm(a):
    x,y=a
    return (x*x+y*y-x*y)%D
def unit(t,v,w,c):
    return add(t,scale(-3,v),scale(9,add(w,v,scale(-1,mul(c,v)),scale(int(c==roots[0]),t))))

def perturb(s,z):
    q,m,chi=character(s)
    # Sieve primes and fill in the original multiplicative function.
    top=9*m//8
    prime=bytearray([1])*(top+1)
    original=bytearray(top+1)
    for r in range(2,top+1):
        if not prime[r]: continue
        prime[r*r::r]=bytes(len(range(r*r,top+1,r)))
        u=chi(r)
        a=r
        while a<=top:
            for i in range(a,top+1,a): original[i]=(original[i]+u)%3
            a*=r
    assert sum(original[1:m+1])%3==z
    def sums(f):
        v=[[0]*3 for _ in range(3)]
        for a in range(1,m+1):
            i=f[a]
            v[0][i]+=1
            v[1][i]+=a
            v[2][i]+=a*a
        return [((x-w)%D,(y-w)%D) for x,y,w in v]
    t,l,w=sums(original)
    c=roots[original[3]]
    g=unit(t,add(scale(m,t),scale(-1,l)),w,c)
    assert (norm(t)-norm(g))%9==3
    # Select primes of one colour per group.
    groups=[]
    for lo,hi,b in [(9*m//16,(7*m-1)//8,1),(9*m//16,(7*m-1)//8,26),(9*m//32,(7*m-1)//24,1)]:
        rr=[r for r in range(lo+1,hi+1) if r%D==b and prime[r]]
        u=Counter(original[r] for r in rr).most_common(1)[0][0]
        group=[r for r in rr if original[r]==u]
        assert len(group)>=52
        groups.append(group)
    def column(r):
        return [add(*(scale((j*r)**k,roots[original[j]]) for j in range(1,m//r+1))) for k in range(3)]
    def solve(alpha):
        rhs=[add(mul(alpha,x),scale(-1,x)) for x in (t,l,w)]
        a=[list(row)+[y] for row,y in zip(zip(*(column(group[0]) for group in groups)),rhs)]
        # Eliminate over the local ring.
        for i in range(3):
            j=next(j for j in range(i,3) if norm(a[j][i])%3)
            a[i],a[j]=a[j],a[i]
            x,y=a[i][i]
            inv=scale(pow(norm((x,y)),-1,D),(x-y,-y))
            a[i]=[mul(inv,v) for v in a[i]]
            for j in range(3):
                if i==j: continue
                a[j]=[add(v,scale(-1,mul(a[j][i],w))) for v,w in zip(a[j],a[i])]
        return [row[-1] for row in a]
    for e in [1,2]:
        alpha=roots[e]
        f=original.copy()
        changed=0
        for group,delta in zip(groups,solve(alpha)):
            u=original[group[0]]
            x,y=[add(roots[(u+k)%3],scale(-1,roots[u])) for k in [1,2]]
            n1,n2=next((v,w) for v in range(D) for w in range(D)
                     if add(scale(v,x),scale(w,y))==delta)
            for i,r in enumerate(group[:n1+n2]):
                changed+=1
                assert r*r>top
                for a in range(r,top+1,r): f[a]=(f[a]+(1 if i<n1 else 2))%3
        assert changed<=156 and f[:9*m//32+1]==original[:9*m//32+1]
        assert f[(7*m+7)//8:]==original[(7*m+7)//8:]
        assert sum(f[1:m+1])%3==(z-e)%3
        t1,l1,w1=sums(f)
        assert [t1,l1,w1]==[mul(alpha,x) for x in (t,l,w)]
        g1=unit(t1,add(scale(m,t1),scale(-1,l1)),w1,c)
        assert g1==mul(alpha,g) and norm(g1)==norm(g) and norm(t1)==norm(t)
        print('s, q, changed primes, old and new label exponents, norm residues',s,q,changed,z,(z-e)%3,norm(t),norm(g))

if __name__=='__main__':
    data={s:z for s,p,z in load()}
    test=[s for s in data if (27*s*s+1)//4<30000]
    for s in test: assert recover(s)==data[s]
    print('Exact endpoint recoveries',len(test))
    perturb(1635,data[1635])
