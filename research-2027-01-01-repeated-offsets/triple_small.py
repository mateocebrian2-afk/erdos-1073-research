import sympy as s
from math import isqrt, prod
x=s.Symbol('x')
def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def bareiss(a):
    a=[list(map(int,r)) for r in a]; n=len(a); prev=1; sign=1
    for i in range(n-1):
        if not a[i][i]:
            j=next((j for j in range(i+1,n) if a[j][i]),None)
            if j is None:return 0
            a[i],a[j]=a[j],a[i];sign=-sign
        pivot=a[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                num=a[j][k]*pivot-a[j][i]*a[i][k]
                assert num%prev==0
                a[j][k]=num//prev
        for j in range(i+1,n):a[j][i]=0
        prev=pivot
    return sign*a[-1][-1]
tr=[];candidate=set()
for h in (2,4,6):
 for l in (2,4,6):
  if (h,l) not in [(2,2),(2,4),(4,2),(4,4),(2,6),(6,2)]:continue
  for u in (-1,1):
   for v in (-1,1):
    f=s.Poly(s.prod(2*x+2*j-1 for j in range(1,h+1))-u*2**h,x)
    g=s.Poly(s.prod(2*(x+h)+2*j-1 for j in range(1,l+1))-v*2**l,x)
    R=abs(int(s.resultant(f,g,x)));assert R
    fc=f.all_coeffs();gc=g.all_coeffs()
    mat=[[0]*i+fc+[0]*(l-1-i) for i in range(l)]+[[0]*i+gc+[0]*(h-1-i) for i in range(h)]
    assert abs(bareiss(mat))==R
    fac=s.factorint(R);assert all(prime(int(p)) for p in fac) and prod(int(p)**int(e) for p,e in fac.items())==R
    print(h,l,u,v,R,','.join(f'{p}^{e}' for p,e in fac.items()))
    for q in map(int,fac):
        if q%2==0:continue
        candidate.add(q)
        m=(q-1)//2
        Rk=1;T=1
        for k in range(1,max(1,m-h-l)):
            Rk=Rk*(2*k-1)%q;T=T*2%q
            if (m+k)%2 or (Rk*Rk-(-1)**(k+1)*T*T)%q:continue
            if int(f.eval(k))%q==0 and int(g.eval(k))%q==0:tr.append((q,k,h,l,u,v))
print('candidate primes',sorted(candidate))
print('all eligible triples',sorted(tr))
assert not tr
