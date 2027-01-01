from collections import defaultdict, Counter
from itertools import combinations
from pathlib import Path
import argparse, csv
base=Path(__file__).parent
P=argparse.ArgumentParser()
P.add_argument('--wilson',type=Path,default=base.parent/'research-2027-01-01-wilson'/'wilson_combined.tsv')
P.add_argument('--center',type=Path,default=base.parent/'research-2027-01-01-half-center'/'center_pairs.tsv')
args=P.parse_args()
# Only the external incidence catalog is used to generate new pairs.
src=defaultdict(dict)
source=base/'inc_1e12.txt'
rows=0
for l in source.read_text().splitlines():
 n,p,e=map(int,l.split()); assert n<p
 src[n][p]=(n,False); rows+=1
assert rows==251638
before=sum(map(len,src.values()))
assert before==rows
# Reflect odd positive witnesses; the reflection is an involution for fixed p.
for n,ps in list(src.items()):
 if not n%2:continue
 for p,(_,ref) in list(ps.items()):
  if ref or p%2==0:continue
  m=p-1-n
  assert m>0 and m%2
  if p not in src[m]:
   src[m][p]=(n,True)
added=sum(map(len,src.values()))-before
ex=[tuple(map(int,l.split()))for l in (base/'verified_external.tsv').read_text().splitlines()]
ext={r[0] for r in ex}
assert len(ex)==len(ext)==29985
own={int(l.split()[-1]) for l in args.wilson.read_text().splitlines()}|{int(l.split()[-1]) for l in args.center.read_text().splitlines()}
old=ext|own
assert {u for u in own if u<=10**12}<=ext
# Compare the earlier complete rectangle with the independently
# generated external catalog, at cutoffs fully contained in both.
near_file=args.wilson.parent/'wilson_near_hits.tsv'
direct={(p,q) for p,q,d in (tuple(map(int,l.split())) for l in near_file.read_text().splitlines()) if q*q<=p*p*p}
external_wilson={(r[2],r[3]) for r in ex if len(r)==4 and r[2]<=32768 and r[3]**2<=r[2]**3 and r[1]==r[2]-1}
assert direct==external_wilson and len(direct)==1452
print('exact direct Wilson overlap',len(direct),'all prior positives below cutoff',len(own&ext))
new={}
for m,ps in sorted(src.items()):
 for p,q in combinations(sorted(ps),2):
  a,ra=ps[p];b,rb=ps[q]
  if (ra or rb) and p*q not in old:
    # Each input is either at m or reflected to m, with a precise original witness.
    assert (a==m and not ra) or (ra and a%2==1 and p-1-a==m)
    assert (b==m and not rb) or (rb and b%2==1 and q-1-b==m)
    new.setdefault(p*q,(m,p,q,a,b,int(ra),int(rb)))
with (base/'new_reflections.tsv').open('w')as f:
 for u,t in sorted(new.items()):f.write(' '.join(map(str,(u,*t)))+'\n')
print('external incidences',rows,'added reflected incidences',added)
print('external positives',len(ext),'prior positives',len(own),'intersection',len(ext&own),'old union',len(old))
print('new reflected semiprimes',len(new),'both reflected',sum(t[-2] and t[-1] for t in new.values()),'only one reflected',sum(t[-2]!=t[-1] for t in new.values()))
print('new distinct prime labels',len({p for t in new.values() for p in t[1:3]}))
print('largest',max(new),new[max(new)],'sum of large witness lengths',sum(t[0]for t in new.values()))
assert all(u>10**12 for u in new)
assert len(new)==226
union=sorted(old|set(new))
print('union',len(union),'largest',union[-1])
# An exact power-law lower certificate using only these positive products.
# At every event t, count of products STRICTLY below t is used; between events
# the count is constant and t^a increases.
from bisect import bisect_left
def cert(lo,hi,a,b):
 starts=[lo,hi]+[u for u in union if lo<u<hi]
 worst=min(starts,key=lambda t:bisect_left(union,t)**b/t**a) # reporting only
 failures=[t for t in starts if bisect_left(union,t)**b<t**a]
 print('interval',lo,hi,'power',a,b,'events',len(starts),'pass',not failures,'worst_event',worst,'count',bisect_left(union,worst))
 return not failures
assert cert(10**4,2**59,1,4)
assert cert(2**42,2**66,9,40)
# Additional detail on the external sample. Classification based on its
# supplied witness only; no uniqueness claim is made here.
for lo,hi in [(0,10**8),(10**8,10**9),(10**9,10**10),(10**10,10**11),(10**11,10**12)]:
 bb=[r for r in ex if lo<r[0]<=hi]
 sem=[r for r in bb if len(r)==4]
 w=[r for r in sem if r[2]<r[3] and r[1]==r[2]-1]
 halfp=[r for r in sem if r[2]<r[3] and 2*r[1]+1==r[2]]
 halfq=[r for r in sem if r[2]<r[3] and 2*r[1]+1==r[3]]
 print('band',lo,hi,'all',len(bb),'semiprime',len(sem),'Wilson',len(w),'half-p',len(halfp),'half-q',len(halfq),'odd-witness',sum(r[1]%2 for r in sem))
