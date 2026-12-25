"""Finite checks for ROUGH_BRANCHES.md. Python 3.10+, standard library."""
from collections import Counter
from fractions import Fraction as F
from math import isqrt, prod


def log_bounds(x):
    z=(x-1)/(x+1)
    assert 0<=z<=F(1,2)
    a=2*sum(z**i/i for i in range(1,45,2))
    return a,a+2*z**45/(45*(1-z*z))


def constant():
    # Integral of log(1+t)/(2+t) on [0,1].
    # Use log(1+t) = log(3/2)+log(1+(2t-1)/3).
    # With x=2t-1, dt/(2+t)=dx/(5+x).
    l,h=log_bounds(F(3,2))
    v=[l]+[F((-1)**(j+1),j*3**j) for j in range(1,31)]
    w=[F((-1)**j,5**(j+1)) for j in range(31)]
    integral=sum(a*b*F(2,i+j+1) for i,a in enumerate(v)
                 for j,b in enumerate(w) if (i+j)%2==0)
    # Both series have absolute sum <1. Bound both tails on [-1,1].
    err=2*(h-l+F(3,2*31*3**31)+F(1,4*5**31))
    a,b=log_bounds(F(3))
    lower,upper=1+a+integral-err,1+b+integral+err
    assert F('2.2458329656273')<lower<upper<F('2.2458329656274')
    assert 1-4*upper/9>F('0.001852')
    print('C between 2.2458329656273 and 2.2458329656274, 1-4C/9 > 0.001852')


def least_factors(limit):
    sp=list(range(limit+1))
    for p in range(2,isqrt(limit)+1):
        if sp[p]==p:
            for n in range(p*p,limit+1,p):
                sp[n]=min(sp[n],p)
    return sp


def sieve_identity(sp):
    # Check stopped inclusion-exclusion for all n at a small cutoff.
    y,z=7,19
    for n in range(1,30001):
        x=n
        small=[]
        while x>1:
            p=sp[x]
            if p<=z and (not small or small[-1]!=p):
                small.append(p)
            x//=p
        total=0
        for mask in range(1<<len(small)):
            subset=[p for j,p in enumerate(small) if mask>>j&1]
            d=prod(subset)
            if d<y or (d//subset[-1]<y and subset[-1]==small[-1]):
                total+=(-1)**len(subset)
        assert total==int(n==1 or sp[n]>z)
    print('stopped sieve checks',30000)


def check(q,sp):
    m=(q-1)//3
    assert m%2==0 and m%3!=0
    f=[1]*q
    for i in range(1,q):
        f[i]=i*f[i-1]%q
    L=pow(pow(f[m],3,q),-1,q)
    if 2*L>q:
        L-=q
    assert L%3==1 and 4*q-L*L==27*isqrt((4*q-L*L)//27)**2
    R=S=1
    inv3=pow(3,-1,q)
    # Use the actual cubes to label the kernel, then either consistent orientation.
    roots=[1]
    for g in range(2,q):
        u=pow(g,m,q)
        if u!=1:
            roots.extend((u,u*u%q))
            break
    def colour(x):
        return roots.index(pow(x,m,q))
    prime,rough=Counter(),Counter()
    w=half=joint=raw_half=0
    for j in range(2,m,2):
        p=2*m+1+j
        R=R*(3*j-5)*(3*j-2)*inv3*inv3%q
        S=S*(3*(j//2)-1)*inv3%q
        if p%4!=3 or sp[p]**4<=q:
            continue
        x,y=f[p-1],f[(p-1)//2]
        assert (x*f[m]+R)%q==0 and y==S*f[m]%q
        a,b=colour(x),colour(y)
        rough[a,b]+=1
        if sp[p]!=p:
            continue
        prime[a,b]+=1
        good_w=a==0 and (L*R**3-1)%q==0
        good_h=b==0 and (S**3+L)%q==0
        assert good_w==(x==q-1) and good_h==(y==q-1)
        if good_w or good_h:
            h=prod_mod((p-1)//2,p)
            assert h*h%p==1
            if good_w:
                assert prod_mod(p-1,p)==p-1
            w+=good_w
            raw_half+=good_h
            half+=good_h and h==p-1
            joint+=good_w and good_h and h==p-1
    return prime,rough,w,raw_half,half,joint


def prod_mod(k,p):
    x=1
    for i in range(2,k+1):
        x=x*i%p
    return x


def show(label,c):
    print(label,'cells',*[c[i,j] for i in range(3) for j in range(3)],
          'total',sum(c.values()),'either',sum(v for (i,j),v in c.items() if not i or not j))


def dilations():
    q=128047
    m=(q-1)//3
    assert pow(2,m,q)!=1
    v=[1]*q
    for i in range(1,q):
        v[i]=v[i-1]*i%q
    tests=0
    for d in range(5,60,2):
        for e in range(1,d,2):
            for h in (1,3,7):
                assert 4*h*d*d<q
                l=401
                for a in range(3):
                    for b in range(3):
                        if not (a or b):
                            continue
                        j0=2 if a else 1
                        assert all((e*j0-d*j)%q for j in range(4*h*e))
                        for r in (d,e):
                            def f(t):
                                return v[t-1]**a*v[(t-1)//2]**b%q
                            ratio=f(r*(l+4*h))*pow(f(r*l),-1,q)%q
                            constant=pow(2,-2*h*r*b,q)
                            for j in range(4*h*r):
                                constant=constant*pow(r*l+j,a+b*(j%2),q)%q
                            assert constant==ratio
                        tests+=1
    print('dilation ratio and unmatched root checks',tests)


def main():
    constant()
    sp=least_factors(1100000)
    sieve_identity(sp)
    dilations()
    P,T=Counter(),Counter()
    totals=[0]*4
    qs=[q for q in range(1000,20001) if q%9 in (4,7) and sp[q]==q]
    for q in qs:
        p,r,*vals=check(q,sp)
        P.update(p)
        T.update(r)
        totals=[x+y for x,y in zip(totals,vals)]
    print('q in [1000,20000] with q mod 9 in {4,7}',len(qs))
    show('prime',P)
    show('rough',T)
    print('exact W, exact half at q, exact half both, overlap',*totals)
    print('distinct genuine products',totals[0]+totals[2]-totals[3])
    # Independent scan of witnesses with a running factorial modulo q.
    direct=set()
    for q in qs:
        t=1
        for n in range(1,q-1):
            t=t*n%q
            if t!=q-1:
                continue
            for p in (n+1,2*n+1):
                if (2*((q-1)//3)+1<p<q and p%4==3 and sp[p]==p
                        and prod_mod(n,p*q)==p*q-1):
                    direct.add(p*q)
    assert len(direct)==totals[0]+totals[2]-totals[3]==23
    print('direct products',*sorted(direct))
    for low in (32000,64000,128000,256000,512000,1024000):
        q=next(q for q in range(low,low+1000) if q%9 in (4,7) and sp[q]==q)
        p,r,*vals=check(q,sp)
        print('q',q,'W, half at q, half both, overlap',*vals)
        show('prime',p)
        show('rough',r)


if __name__=='__main__':
    main()
