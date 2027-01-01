"""Independent completeness check against the main scan at N=512,Q=2^20."""
from math import isqrt
N,Q=512,1048576
s=bytearray(b'\x01')*(Q+1);s[:2]=b'\0\0'
for p in range(2,isqrt(Q)+1):
    if s[p]: s[p*p:Q+1:p]=b'\0'*((Q-p*p)//p+1)
out=set()
for p in range(2,Q+1):
    if not s[p]: continue
    f=1
    for n in range(1,min(p-1,N)+1):
        f=f*n%p
        if f==p-1: out.add((n,p))
res={tuple(map(int,l.split())) for l in open('check_small.tsv')}
big={tuple(map(int,l.split())) for l in open('incidences.tsv') if int(l.split()[0])<=N and int(l.split()[1])<=Q}
assert out==res==big
print('Full independent sieve + factorial modular recurrence, three-way exact equality:',len(out),'incidences')
