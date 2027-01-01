from math import isqrt
N,Q=512,262144
s=bytearray(b'\x01')*(Q+1);s[:2]=b'\0\0'
for p in range(2,isqrt(Q)+1):
    if s[p]:s[p*p:Q+1:p]=b'\0'*((Q-p*p)//p+1)
rowp={p-1:p for p in range(2,N+1) if s[p]}
out=set()
for q in range(2,Q+1):
    if not s[q]: continue
    f=1
    for n in range(1,min(q-1,N-1)+1):
        f=f*n%q
        p=rowp.get(n)
        if p is not None and p<q and f==q-1:out.add((p,q,p*q))
# Dividing out the Wilson label p means q=p is included only when p^2 divides.
for p in rowp.values():
    f=1
    for n in range(2,p):f=f*n%(p*p)
    if f==p*p-1:out.add((p,p,p*p))
small={tuple(map(int,l.split())) for l in open('small_hits.tsv')}
assert out==small
large={tuple(map(int,l.split())) for l in open('wilson_hits.tsv') if int(l.split()[0])<=N and int(l.split()[1])<=Q}
assert large==small
print("Independent small complete scan matches:",len(small),"quotient incidences")
