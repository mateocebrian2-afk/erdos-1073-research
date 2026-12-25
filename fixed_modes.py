"""Fixed-target checks. Run after fixed_modes.cpp with the default bound."""
from collections import Counter, defaultdict
from math import fsum
from scalar_check import rows

A=[]
with open('fixed_modes.txt') as f:
    next(f)
    for line in f:
        v=line.split()
        assert len(v)==13
        A.append((*map(int,v[:7]),list(map(float,v[7:]))))
assert len(A)==27278 and A==sorted(A)
assert Counter({q:h for q,k,b,n,h,x,y,v in A if h})==Counter(
    q for q,p,j,r,s in rows('scalar_hits.tsv') if j==1 and not r and q<=2**20 and (q-p)**2>=q)

# Truncate each rational column separately to 18 digits after the decimal.
# At most 27278 rows are active at any time. All comparisons use integers.
scale=10**18
pad=10**5
lo=2**18
hi=2**20
events=defaultdict(list)
for q,k,b,n,h,x,y,v in A:
    row=[n*k*k*scale//(q*q),x*scale//q,y*scale//q,n*scale//q,h*scale]
    events[q].append(row)
    events[2*q].append([-t for t in row])
values=[0]*5
ratios=[]
for z in sorted(set(events)|{lo,hi}):
    if z>hi:break
    for row in events[z]:
        for j,t in enumerate(row):values[j]+=t
    if z>=lo:
        m,l,r,u,p=values
        assert min(m,u)>pad
        axes=abs(l-m)+abs(r-m)
        mixed=p-l-r+m
        assert 1000*(axes+4*pad)<24*(m-pad)
        assert mixed-3*pad>13*(m+pad)
        assert 1000*p>873*(u+pad)
        ratios.append((z,axes/m,mixed/m,p/u))
print('knots',len(ratios),'from',lo,'to',hi)
for name,j,op in [('axes/M',1,max),('mixed/M',2,min),('hits/U',3,min)]:
    worst=op(ratios,key=lambda row:row[j])
    print(name,worst[0],format(worst[j],'.10f'))
print('Y pairs hits M axis1 axis2 mixed U E E1 E8 E64 Esqrt Eeighth Equarter')
for j in range(13,21):
    Y=2**j
    G=[row for row in A if Y//2<row[0]<=Y]
    N=sum(row[3] for row in G)
    P=sum(row[4] for row in G)
    M=fsum(n*k*k/(q*q) for q,k,b,n,h,x,y,v in G)
    L=fsum(x/q for q,k,b,n,h,x,y,v in G)-M
    R=fsum(y/q for q,k,b,n,h,x,y,v in G)-M
    U=fsum(row[3]/row[0] for row in G)
    diag=[fsum(row[-1][i] for row in G) for i in range(6)]
    print(Y,N,P,*[format(t,'.6f') for t in [M,L,R,P-M-L-R,U,P-U,*diag]])
