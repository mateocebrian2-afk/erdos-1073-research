from pathlib import Path
from collections import defaultdict
from math import isqrt, gcd
import argparse
base=Path(__file__).parent
parser=argparse.ArgumentParser()
parser.add_argument('--previous', type=Path, default=base.parent/'research-2027-01-01-wilson')
args=parser.parse_args()
raw=[tuple(map(int,s.split()))for s in (base/'gmp_gcd.tsv').read_text().splitlines()]
assert (base/'gmp_gcd.tsv').read_bytes()==(base/'js_gcd.tsv').read_bytes()
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def ck(q,k):
    r=1
    for j in range(1,k+1):r=r*(2*j-1)%q
    return r*pow(pow(2,k,q),-1,q)%q
groups=defaultdict(set)
eligible=0
for k,h,s,q,M in raw:
    assert prime(q)
    P=1
    for j in range(k+1,k+h+1):P*=2*j-1
    assert P-s*2**h==M
    r=1
    for j in range(1,k+1):r=r*(2*j-1)%M
    assert gcd(r*r-(-1)**(k+1)*pow(2,2*k,M),M)==q
    m=(q-1)//2
    if k+h>=m or (m+k)%2:continue
    c=ck(q,k);d=ck(q,k+h)
    assert c*c%q==d*d%q==(-1)**(k+1)%q
    assert d==s*c%q
    groups[q].update((k,k+h));eligible+=1
forced=both=0;products=set()
for q,ks in sorted(groups.items()):
    m=(q-1)//2;ks=sorted(ks);c0=ck(q,ks[0]);pos=[];neg=[];wanted=set()
    for k in ks:
        c=ck(q,k);assert c in (c0,q-c0)
        a,b=m-k+1,m+k+1
        if prime(a) and prime(b):both+=1
        if prime(a):
            (pos if c==c0 else neg).append(a);wanted.add(a-1)
        if prime(b):
            (neg if c==c0 else pos).append(b);wanted.add(b-1)
    f=1
    if wanted:
        for i in range(1,max(wanted)+1):
            f=f*i%q
            if i in wanted and f==q-1:products.add((i+1,q))
    actual={p for p,r in products if r==q}
    assert actual==set(pos) or actual==set(neg)
    forced+=min(len(pos),len(neg))
    print(q,ks,'sign sets',pos,neg,'forced',min(len(pos),len(neg)),'actual',sorted(actual))
old=set(int(s.split()[-1]) for s in (args.previous/'wilson_combined.tsv').read_text().splitlines())
print('raw',len(raw),'eligible',eligible,'prime labels',len(groups),'forced joint',forced,'forced both-prime',both,'actual',len(products),'new',sum(p*q not in old for p,q in products))
assert(len(raw),eligible,len(groups),forced,both,len(products))==(47,14,10,5,4,6)
assert all(p*q in old for p,q in products)
