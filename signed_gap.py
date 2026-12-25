"""Rosser coefficients, continuous sweep and complementary divisor sums. Python 3.11+."""
from collections import defaultdict, Counter
from decimal import Decimal as R, getcontext
from math import prod, isqrt
from scalar_check import factors, rows

getcontext().prec=55
LO,HI=2**19,2**23
A=list(rows('gap23.txt'))
assert len(A)==len(set(A))==15660 and A[:2186]==list(rows('gap.txt'))
B=[]
for q,u,d in A:
    assert q==d+u and d%2==0 and q%9 in (4,7) and u%4==3
    assert d*d>=q>3*d+1 and 1000<=q<=HI
    f=factors(u)
    if len(f)%2 and len(f)==len(set(f)):
        B.append((q,u,f))
assert {(q,u) for q,u,f in B if len(f)==1}=={
    (q,p) for q,p,k,r,s in rows('scalar_hits.tsv') if k==1 and r==0 and (q-p)**2>=q}

def divisors(f):
    v=[1]
    for l in f:
        v.extend([l*t for t in v])
    return v

def data():
    # Key all events by Y^99. A support event takes effect just to the right.
    terms={1:(0,0,1,R(1))}
    t=3
    while t**20<HI**11:
        f=factors(t)[::-1]
        if len(set(f))==len(f):
            v=f[0]**200
            if len(f)>1:
                v=max(v,f[1]**720)
            for i in range(1,len(f),2):
                v=max(v,(prod(f[:i])*f[i]**3)**180)
            if v<HI**99:
                terms[t]=(v,f[0],(-1)**len(f),R(1)/prod(p+1 for p in f))
        t+=2
    return terms

def sweep():
    terms=data()
    changes=defaultdict(list)
    for q,u,f in B:
        for x,s in [(q,1),(2*q,-1)]:
            if x<=HI:
                changes[x**99].append((s,divisors(f)))
    keys={2**(j*99) for j in range(19,24)}
    for v,p,mu,g in terms.values():
        keys.update((v,p**720))
    keys.update(changes)
    logp={p:R(p).ln() for _,p,_,_ in terms.values() if p}
    switch={p:p**720 for p in logp}
    starts=sorted((v,t) for t,(v,p,mu,g) in terms.items())
    T=0
    N=Counter()
    active=[]
    maxima=[(R(0),0)]*2
    print('Y T terms M E L1 M+E ceil prime_count')
    # sweep both one-sided limits at every knot
    pts=sorted(x for x in keys if LO**99<=x<=HI**99)
    for x in sorted(k for k in changes if k<LO**99):
        for s,ds in changes[x]:
            T+=s
            for t in ds:N[t]+=s
    def measure(x,right=True):
        ly=R(x).ln()/99
        w={0:R(1)}
        M=E=L=R(0)
        for t,p,mu,g in active:
            if p not in w:
                w[p]=R(1) if switch[p]<x+int(right) else min(R(1),max(R(0),(99-200*logp[p]/ly)/97))
            c=mu*w[p]
            m=T*g
            M+=c*m
            e=c*(N[t]-m)
            E+=e
            L+=abs(e)
        assert min(M,L)>1
        for i,v in enumerate([abs(E)/M,abs(E)/L]):
            maxima[i]=max(maxima[i],(v,ly))
        return M,E,L
    for i,x in enumerate(pts):
        if i:measure(x,False)
        for s,ds in changes.get(x,()):
            T+=s
            for t in ds:N[t]+=s
        while len(active)<len(starts) and starts[len(active)][0]<=x:
            v,t=starts[len(active)]
            _,p,mu,g=terms[t]
            active.append((t,p,mu,g))
        M,E,L=measure(x)
        if x.bit_count()==1:
            Y=1<<((x.bit_length()-1)//99)
            assert x==Y**99
            group=[(u,f) for q,u,f in B if Y//2<q<=Y]
            assert T==len(group)
            check_pointwise(Y,group,active,M+E)
            print(Y,T,len(active),*[f'{z:.7f}' for z in (M,E,L,M+E)],
                  int((M+E-R('1e-25')).to_integral_value(rounding='ROUND_CEILING')),
                  sum(len(f)==1 for u,f in group))
    print('knots',len(pts))
    for label,(v,ly) in zip(['abs(E)/M','abs(E)/L1'],maxima):
        print('max',label,f'{v:.10f}','near',f'{ly.exp():.4f}')
    return maxima

def check_pointwise(Y,group,active,total):
    # Rebuild the table independently by the recursive prefix rule.
    P=[p for p in range(3,isqrt(Y)+1,2) if p**200<Y**99 and factors(p)==[p]]
    S=[p for p in P if p**80<Y**11]
    c={}
    def rec(t,primes,upper,w):
        assert t not in c and t**20<Y**11
        c[t]=w
        for i,p in enumerate(primes):
            if upper and (t*p**3)**20>=Y**11:break
            rec(t*p,primes[:i],not upper,-w)
    rec(1,S,False,R(1))
    ly=R(Y).ln()
    for p in P[len(S):]:
        rec(p,S,True,-(99-200*R(p).ln()/ly)/97)
    assert c.keys()=={t for t,p,mu,g in active}
    actual=R(0)
    for u,f in group:
        v=sum(c.get(t,0) for t in divisors(f))
        direct=R(0)
        if f[0]**80>=Y**11:
            direct=1-sum((99-200*R(p).ln()/ly)/97 for p in f if p**200<Y**99)
        assert v<=direct+R('1e-35') and direct<=int(len(f)==1)+R('1e-35')
        actual+=v
    assert abs(actual-total)<R('1e-30')

def paired():
    print('Y T reference/T signed/T unsigned/T signed/unsigned')
    for j in range(19,24):
        Y=1<<j
        group=sorted((u,f) for q,u,f in B if Y//2<q<=Y)
        V=defaultdict(list)
        for u,f in group:
            for t in divisors(f):
                if t*t<u:V[t].append(u)
        T=len(group)
        logs={u:R(u).ln() for u,f in group}
        ref=err=l1=R(0)
        count=0
        acc=R(0)
        for t in range(isqrt(Y) | 1,0,-2):
            h=factors(t)
            if len(h)!=len(set(h)):continue
            while count<T and group[-count-1][0]>t*t:
                acc+=logs[group[-count-1][0]]
                count+=1
            base=2*R(t).ln()
            m=(acc-count*base)/prod(p+1 for p in h)
            e=sum(logs[u]-base for u in V[t])-m
            ref+=(-1)**len(h)*m
            err+=(-1)**len(h)*e
            l1+=abs(e)
        assert abs(ref+err-sum(logs[u] for u,f in group if len(f)==1))<R('1e-30')
        print(Y,T,*[f'{z:.8f}' for z in (ref/T,err/T,l1/T,err/l1)])

if __name__=='__main__':
    maxima=sweep()
    assert maxima[0][0]<R("0.177")-R("1e-20") and maxima[1][0]<R("0.235")-R("1e-20")
    paired()
