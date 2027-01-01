from collections import defaultdict, Counter
from pathlib import Path
import math, argparse
base=Path(__file__).parent
parser=argparse.ArgumentParser()
parser.add_argument('--previous', type=Path, default=base.parent/'research-2027-01-01-wilson')
previous=parser.parse_args().previous
rows=[tuple(map(int,s.split())) for s in (base/'center_hits.tsv').read_text().splitlines()]
hits=defaultdict(list)
for q,k,a,b,pa,pb in rows:
    r=1
    for i in range(1,k+1):
        r=r*(2*i-1)%q
    c=r*pow(pow(2,k,q),-1,q)%q
    assert c*c%q==(1 if q%4==3 else q-1)
    hits[q].append((c,a,b,pa,pb,k))
M=0; improvements=[]
for q,rs in hits.items():
    c0=rs[0][0]; pos=set();neg=set()
    for c,a,b,pa,pb,k in rs:
        assert c in (c0,q-c0)
        if c==c0:
            if pa:pos.add(a)
            if pb:neg.add(b)
        else:
            if pb:pos.add(b)
            if pa:neg.add(a)
    assert not pos&neg
    add=min(len(pos),len(neg)); M+=add
    both=sum(r[3] and r[4] for r in rs)
    assert add>=both
    if add>both: improvements.append((q,add,both,sorted(pos),sorted(neg)))
print('sign-free lower bound',M,'individual both-prime',sum(pa and pb for q,k,a,b,pa,pb in rows))
print('multi-offset improvements',len(improvements),improvements)
print('distinct eligible q',len(hits),'multiple offsets',sum(len(rs)>1 for rs in hits.values()))
pairs=[tuple(map(int,s.split())) for s in (base/'center_pairs.tsv').read_text().splitlines()]
old=set(int(s.split()[-1]) for s in (previous/'wilson_combined.tsv').read_text().splitlines())
print('exact pairs',len(pairs),'new relative to prior union',sum(d not in old for p,q,d in pairs))
for lo,hi in [(0,2**12),(2**12,2**16),(2**16,2**20),(2**20,2**24)]:
    rr=[r for r in rows if lo<r[0]<=hi]
    print('band',lo,hi,'norm',len(rr),'prime anchor',sum(r[4] or r[5] for r in rr),'both',sum(r[4] and r[5] for r in rr),'actual',sum(lo<q<=hi for p,q,d in pairs))
print('max product',max(pairs,key=lambda r:r[2]))
