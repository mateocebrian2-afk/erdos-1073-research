"""Small-field checks for the reciprocal projection in FIXED_MODES.md."""
from cmath import exp, pi
from itertools import product
from collections import Counter

def check(q,K,H):
    X=range(1,q-1)
    units=range(1,q)
    def y(x):
        return (-x*pow(1+x,-1,q))%q
    ratios=Counter((z*pow(x,-1,q)%q,y(z)*pow(y(x),-1,q)%q)
                   for x in X for z in X if x!=z)
    assert max(ratios.values())==1
    def w(x):
        return max(0,K-min(x%q,(-x)%q))
    T=[w(x) for x in range(q)]
    # Use the normalized convolution of two tents to test smoothing.
    V=[sum(T[r]*T[(x-r)%q] for r in range(q)) for x in range(q)]
    W=[v/V[0] for v in V]
    E=[exp(2j*pi*h/q) for h in range(q)]
    C=[sum(W[x]*E[-(h*x%q)] for x in range(q))/q for h in range(q)]
    assert all(abs(c.imag)<1e-10 and c.real>-1e-10 for c in C)
    L=[sum(C[h]*E[h*x%q] for h in range(-H,H+1)) for x in range(q)]
    J=[sum(C[h]*E[h*x%q] for h in range(H+1,q-H)) for x in range(q)]
    assert max(abs(u-v-z) for u,v,z in zip(W,L,J))<1e-10
    freq=Counter()
    f=1
    for d in units:
        f=f*d%q
        freq[f-1]+=1
    # Test the off-diagonal second moment against the product of L2 norms.
    def correlations(A):
        return [sum(abs(A[t]*A[t*r%q]) for t in units)/(q-1) for r in units]
    def norm(A):
        return sum(abs(t)**2 for t in A)**0.5
    coords=[(x,y(x),n) for x,n in freq.items() if x]
    for F,G in ((L,W),(W,L),(L,L)):
        moment=sum(abs(sum(n*F[b*x%q]*G[c*z%q] for x,z,n in coords))**2
                   for b,c in product(units,repeat=2))/(q-1)**2
        upper=2*sum(n*n for x,z,n in coords)*norm(correlations(F))*norm(correlations(G))
        assert moment<=upper+1e-9
    good=0
    for b,c in product(units,repeat=2):
        if any(V[b*x%q]*V[c*y(x)%q] for x in X):continue
        good+=1
        def Z(F,G):
            return sum(n*F[b*x%q]*G[c*z%q] for x,z,n in coords)
        assert abs(Z(J,J)+Z(L,W)+Z(W,L)-Z(L,L))<1e-8
    assert (q-1)**2-good <= (q-2)*(4*K-4)**2
    print(q,K,H,'off-diagonal ratios',len(ratios),'clean',good,'of',(q-1)**2)

for args in [(31,2,3),(53,2,4),(79,3,7),(107,3,9)]:
    check(*args)
