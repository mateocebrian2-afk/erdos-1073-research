from pathlib import Path
from collections import Counter
import bisect,argparse
base=Path(__file__).parent
P=argparse.ArgumentParser()
P.add_argument('--external',type=Path,default=base.parent/'research-2027-01-01-reflected-collisions')
P.add_argument('--wilson',type=Path,default=base.parent/'research-2027-01-01-wilson'/'wilson_combined.tsv')
P.add_argument('--center',type=Path,default=base.parent/'research-2027-01-01-half-center'/'center_pairs.tsv')
args=P.parse_args()
a=[tuple(map(int,l.split())) for l in (base/'midpoint_signs.tsv').read_text().splitlines()]
c=[tuple(map(int,l.split())) for l in (base/'classes.tsv').read_text().splitlines()]
assert len(a)==len(c)==6998
assert all(x[:-1]==y[:-2] and x[-1]==y[-1]==int(y[-2]%4==1) for x,y in zip(a,c))
old=set(int(l.split()[0]) for l in (args.external/'verified_external.tsv').read_text().splitlines())|set(int(l.split()[-1]) for l in args.wilson.read_text().splitlines())|set(int(l.split()[-1]) for l in args.center.read_text().splitlines())|set(int(l.split()[0]) for l in (args.external/'new_reflections.tsv').read_text().splitlines())
actual=[x for x in a if x[-1]]
new=[x for x in actual if x[0] not in old]
assert len(set(x[0] for x in actual))==len(actual)
assert all(x[0]>10**12 for x in new)
assert len(actual)==3534 and len(new)==2242
cls={r[0]:r[-2] for r in c}
print('candidate signs agree exactly',len(a),'actual',len(actual),'new',len(new),'largest new',max(new),'class number',cls[max(new)[0]],'new distinct prime labels',len(set(p for r in new for p in r[2:4])))
for k,l in [(1,4),(1,3),(2,5),(1,2),(2,3),(3,4),(4,5)]:
 hits=[r for r in new if r[4]**l<=r[2]**k]
 print(f'a<=p^{k}/{l}',len(hits),max((r[0] for r in hits),default=0))
for lo,hi in [(10**12,10**13),(10**13,10**14),(10**14,10**15),(10**15,10**16),(10**16,10**17),(10**17,10**18),(10**18,10**19)]:
 print('product band',lo,hi,sum(lo<x[0]<=hi for x in new))
union=sorted(old|{x[0] for x in new})
print('union',len(union),'prior',len(old),'largest',union[-1])
for lo,hi,A,B in [(10**4,2**60,1,4),(2**42,2**66,5,22),(2**42,2**75,1,5)]:
 events=[lo,hi]+[v for v in union if lo<v<hi]
 assert all(bisect.bisect_left(union,t)**B>=t**A for t in events)
 print('exact finite interval',lo,hi,'power',A,B,'events',len(events),'high count',bisect.bisect_left(union,hi))
with (base/'new_midpoint_pairs.tsv').open('w') as f:
 for r in new:f.write(' '.join(map(str,(*r[:-1],cls[r[0]])))+'\n')
