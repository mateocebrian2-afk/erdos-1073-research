"""Exact positive verifier and interval-sweep lower certificate.
Run in the repository after copying the stage folder next to short_hits.txt.
The GMP search is only used to discover rows; this verifier checks positives
with trial division and direct modular factorials, never floating point.
"""
from pathlib import Path
from math import isqrt
from fractions import Fraction
from functools import lru_cache

HERE=Path(__file__).resolve().parent
PRIOR=HERE.parent/'short_hits.txt'
if not PRIOR.exists():
    PRIOR=HERE/'prior_short_hits.txt'

@lru_cache(None)
def prime(p):
    return p>=2 and (p==2 or p%2!=0 and all(p%q for q in range(3,isqrt(p)+1,2)))

def factmod(n,p):
    x=1
    for i in range(1,n+1): x=x*i%p
    return x

def verify(file,X,Y,k):
    with open(HERE/file) as f:
        assert next(f).split()==['p','q','n','ep','eq']
        vals=[tuple(map(int,l.split())) for l in f if l.strip()]
    assert len(set(vals))==len(vals)
    for p,q,n,ep,eq in vals:
        assert p<q and X<q<=Y and n>=1 and p-1-n==ep and q-1-n==eq
        assert 0<=ep<eq and ep*ep<=k*k*p and eq*eq<=k*k*q
        assert prime(p) and prime(q)
        assert factmod(ep,p)==(-1)**ep%p and factmod(eq,q)==(-1)**eq%q
    print(file,'verified witness rows',len(vals),'distinct products',len({p*q for p,q,*_ in vals}))
    return vals

def sweep(rows,start,end,m,c=None):
    """t=2X; rows=(q,d). Test n^m >= t^2 over every real t in [start,end]."""
    points={start,end}
    for q,_ in rows:
        points.update(t for t in (q,2*q) if start<t<end)
    for j in range(start.bit_length()-1,end.bit_length()+1):
        if start<2**j<end:points.add(2**j)
    cuts=sorted(points)
    min_ratio=None; min_coeff=None
    for a,b in zip(cuts,cuts[1:]+[end]):
        n=sum(q<=a<2*q for q,d in rows)
        assert n**m>=b*b,(a,b,n,m)
        ratio=Fraction(n**m,b*b)
        if min_ratio is None or ratio<min_ratio[0]:min_ratio=(ratio,a,b,n)
        if c is not None:
            j=a.bit_length()-2
            coeff=Fraction(2*n*n*j**4,b)
            assert coeff>=c*c,(a,b,n,c)
            if min_coeff is None or coeff<min_coeff[0]:min_coeff=(coeff,a,b,n)
    print('continuous sweep:',start,end,'m',m,'segments',len(cuts),'minimum counts/interval',min_ratio[1:],
          'coefficient',c,'minimum coefficient squared',min_coeff)

def main():
    rows=[tuple(map(int,l.split())) for l in open(PRIOR) if l.strip() and l[0].isdigit()]
    assert len(rows)==len(set(rows))==621
    sample=verify('sample.tsv',2**20,2**21,4)
    middle=verify('middle.tsv',2**23,2**24,1)
    for file,vals,X,Y,k in [('sample.tsv',sample,2**20,2**21,4),('middle.tsv',middle,2**23,2**24,1)]:
        previous={(q-d,q) for q,d in rows if X<q<=Y and d*d<=k*k*q}
        actual={(p,q) for p,q,n,ep,eq in vals if ep==0}
        assert actual==previous
        print(file,'exact agreement with previous positive list',len(actual))
    extended=verify('extended.tsv',2**29,2**30,1)
    new={(q,q-p) for p,q,n,ep,eq in extended if ep==0}
    assert all(q>2**29 for q,d in new)
    short=[(q,d) for q,d in set(rows)|new if d*d<q]
    wide=sorted(set(rows)|new)
    for q,d in wide:
        assert 0<d and d*d<=16*q and prime(q) and prime(q-d) and d%2==0 and factmod(d,q)==1
    band=[(q,d) for q,d in short if d*d*(q.bit_length()-1)**4>=q]
    print('new Wilson pairs',len(new),'all narrow',len(short),'all band',len(band))
    print('largest new product',max((q*(q-d),q-d,q,d) for q,d in new))
    sweep(band,2**21,2**30,20,Fraction(23,20))
    sweep(wide,2**21,2**30,12)
    sweep(short,2**29,2**30,12)

if __name__=='__main__':main()
