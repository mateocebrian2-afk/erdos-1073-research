"""Finite certificates for SCALAR.md. Python 3.11+, no third-party packages."""
from collections import Counter
from fractions import Fraction
from decimal import Decimal as D, localcontext
from math import isqrt, prod
from sys import argv


def factors(x):
    out=[]
    j=2
    while j*j<=x:
        while x%j==0:
            out.append(j)
            x//=j
        j+=1 if j==2 else 2
    if x>1:
        out.append(x)
    return out


def rows(name):
    with open(name) as f:
        next(f)
        for line in f:
            yield tuple(map(int,line.split()))


def weighted(W):
    a=[]
    for q,u,d in rows('gap.txt'):
        assert q==d+u and d%2==0 and q%9 in (4,7) and u%4==3
        assert d*d>=q>3*d+1 and 1000<=q<=2**20
        a.append((q,u,factors(u)))
    assert {(q,u) for q,u,f in a if len(f)==1}=={
        (q,p) for q,p in W if q<=2**20 and (q-p)**2>=q}
    print('Y gaps primes mu_negative sifted weight_lower absolute_error_ratio')
    for k in range(11,21):
        Y=1<<k
        seq=[f for q,u,f in a if Y//2<q<=Y]
        b=[f for f in seq if len(f)%2 and len(f)==len(set(f))]
        c=[f for f in b if min(f)**80>=Y**11]
        # w = 1 - (99*number - 200 log(product)/log Y)/97.
        # Enclose the logarithms at higher precision than the final rounding.
        with localcontext() as ctx:
            ctx.prec=50
            m=0
            for f in c:
                v=[l for l in f if l**200<Y**99]
                if not v:
                    m+=10**6
                    continue
                # Decimal.ln is correctly rounded. Subtract 1e-30 before
                # flooring to make a one-sided bound at millionth precision.
                w=1-(99*len(v)-200*D(prod(v)).ln()/D(Y).ln())/97
                assert len(f)>1 and w<D('1e-30')
                m+=int(((w-D('1e-30'))*10**6).to_integral_value(rounding='ROUND_FLOOR'))
        lower=(m+999999)//1000000
        actual=sum(len(f)==1 for f in seq)
        assert lower<=actual
        # D = Y^(11/20). Test the absolute error criterion with no floating point.
        D0=1
        while (D0+1)**20<=Y**11:
            D0+=1
        V=prod(Fraction(l,l+1) for l in range(3,D0+1,2)
               if l**80<Y**11 and factors(l)==[l])
        R=0
        for t in range(1,D0+1,2):
            h=factors(t)
            if len(h)!=len(set(h)):
                continue
            R+=abs(sum(prod(f)%t==0 for f in b)-Fraction(len(b),prod(l+1 for l in h)))
        print(Y,len(seq),actual,len(b),len(c),lower,round(float(R/(len(b)*V)),4))


def envelope(data,lo,hi):
    # For integers lo<=x<=hi, find the largest x/N(x)^2 and smallest N(x)
    # where N(x) counts distinct pairs at x<q<=2x.
    changes=Counter()
    for q,p in data:
        changes[(q+1)//2]+=1
        changes[q]-=1
    count=sum(v for x,v in changes.items() if x<=lo)
    worst,minimum=(0,1),len(data)
    worst_log=None
    points={t for t in changes if lo<t<=hi}
    points.update(1<<j for j in range(1,hi.bit_length()) if lo<(1<<j)<=hi)
    for x in sorted(points|{hi+1}):
        minimum=min(minimum,count)
        assert count>0
        if (x-1)*worst[1]**2>worst[0]*count**2:
            worst=x-1,count
        j=(x-1).bit_length()-1
        test=Fraction(count*j*j,x)
        if worst_log is None or test<worst_log[0]:
            worst_log=(test,x-1,count)
        count+=changes[x]
    x,n=worst
    assert n==sum(x<q<=2*x for q,p in data)
    return minimum,worst,worst_log


def main():
    bound=int(argv[1]) if len(argv)>1 else 2**23
    data=list(rows(argv[2] if len(argv)>2 else 'scalar_hits.tsv'))
    assert data==sorted(set(data))
    for q,p,k,r,s in data:
        assert 1000<=q<=bound and q%9 in (4,7) and (2*q+1)<3*p<3*q
        assert p%4==3 and k in (1,2) and r in (0,1,2)
        assert s in (-1,1) and (k==2 or s==-1)
    w={(q,p) for q,p,k,r,s in data if k==1 and not r}
    b={(q,p) for q,p,k,r,s in data if k==2 and not r and s==-1}
    print('scalar hits',len(data),'by (branch,root,sign)',sorted(Counter(t[2:] for t in data).items()))
    print('W',len(w),'B',len(b),'both',len(w&b),'distinct',len(w|b))
    print('maximum product and parameters',max((p*q,p,q,k) for q,p,k,r,s in data if r==0 and s<0))
    print('Y W_scalar B_scalar W_exact B_at_q B_exact distinct')
    for j in range(11,bound.bit_length()):
        Y=1<<j
        group=[t for t in data if Y//2<t[0]<=Y]
        print(Y,*[sum(k==j for q,p,k,r,s in group) for j in (1,2)],
              sum(k==1 and not r for q,p,k,r,s in group),
              sum(k==2 and not r for q,p,k,r,s in group),
              sum(k==2 and not r and s<0 for q,p,k,r,s in group),
              sum(Y//2<q<=Y for q,p in w|b))
    for name,pairs,denom in [('W',w,15),('B',b,30),('union',w|b,8)]:
        result=envelope(pairs,16384,bound//2)
        print(name,16384,bound//2,result)
        assert result[2][0]*denom>=1
    weighted(w)


if __name__=='__main__':
    main()
