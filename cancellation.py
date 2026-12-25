"""Reproduce the fixed-endpoint and shifted tests in CANCELLATION.md.
Only Python's standard library is needed. Run with assertions enabled.
"""
from collections import Counter
from math import factorial, isqrt
from fractions import Fraction
from pathlib import Path

def character(s):
    q = (27*s*s+1)//4
    m = (q-1)//3
    nu = (-(1+3*s)//2 * pow(3*s,-1,q)) % q
    assert nu != 1 and (nu*nu+nu+1)%q == 0
    roots = (1, nu, q-1-nu)
    def value(a):
        return roots.index(pow(a,m,q))
    return q,m,value

def load():
    rows = []
    for line in Path('cr_certified.tsv').read_text().splitlines()[1:]:
        s,p,x,y,success = map(int,line.split())
        if s==1:
            continue
        q,m,chi = character(s)
        # In cr_certified.tsv the least positive nonresidue maps to omega.
        # Conjugate the character if needed for the primary prime convention.
        orient = next(i for a in range(2,q) if (i:=chi(a)))
        z = (orient*y)%3
        assert (z==0)==success
        assert chi(3)==2*s%3
        if q<30000:
            assert chi(factorial(m))==z
        rows.append((s,p,z))
    assert rows==sorted(rows) and len(rows)==22787
    return rows

def energy(a):
    x,y,z = (a.count(i) for i in range(3))
    return x*x+y*y+z*z-x*y-y*z-z*x

def measure(a):
    M=len(a)
    counts=[a.count(j) for j in range(3)]
    window=[a[i:i+5] for i in range(M-4)]
    E=sum(energy(w) for w in window)
    # Twice the real part of each lag sum.
    lags=[sum(2 if x==y else -1 for x,y in zip(a,a[j:])) for j in range(1,5)]
    approx=sum((5-j)*v for j,v in enumerate(lags,1))
    assert abs(E-5*(M-4)-approx)<=sum(2*(5-j)*(4-j) for j in range(1,5))
    # Every window on <=2 labels has energy >=7.
    rainbow=sum(len(set(w))==3 for w in window)
    assert 7*(M-4)-E <= 6*rainbow <= 30*min(counts)
    cert=max(0,(7*(M-4)-E+29)//30)
    assert cert<=min(counts)
    print(M,counts,'sum norm',energy(a),'lags x2',lags,
          'E',E,'mean',round(E/(M-4),5),'lower',cert,'rainbow',rainbow)

def shifted(rows,H):
    counts=[[0,0,0] for _ in range(H)]
    total=0
    for s,p,z in rows:
        q,m,chi=character(s)
        u=chi(3)
        seq=[z]
        for j in range(1,H):
            seq.append((seq[-1]+chi(3*j-1)-u)%3)
        assert seq[-1]==(z+sum(chi(m+j) for j in range(1,H)))%3
        total+=energy(seq)
        for h,v in enumerate(seq):
            counts[h][v]+=1
    print('H',H,'sum over s of row energies',total,'M*H',len(rows)*H)
    print('h, multiplicities and square of absolute character sum')
    for h,(x,y,z) in enumerate(counts):
        print(h,x,y,z,x*x+y*y+z*z-x*y-y*z-z*x)

def check_local():
    # Directly enumerate the Mobius transform over F_l or F_l[sqrt(-3)].
    # Work in the latter ring, including when it splits.
    def power(x,n,l):
        def mul(x,y):
            a,b=x
            c,d=y
            return (a*c-3*b*d)%l,(a*d+b*c)%l
        v=(1,0)
        while n:
            if n&1: v=mul(v,x)
            x=mul(x,x)
            n//=2
        return v
    checked=0
    correlations=0
    for l in range(5,1000,2):
        if any(l%i==0 for i in range(2,isqrt(l)+1)):continue
        n=l-1 if l%3==1 else l+1
        hist=Counter()
        table={}
        for s in range(l):
            Q=(1+27*s*s)%l
            if not Q:continue
            u=pow(Q,-1,l)
            r=((1-27*s*s)*u%l,6*s*u%l)
            y=power(r,n//3,l)
            hist[y]+=1
            if (9*s*s+1)%l:
                table[s]=y
        assert len(hist)==3 and hist[(1,0)]==n//3-1
        assert sorted(hist.values())==[n//3-1,n//3,n//3]
        # Test all nonzero local displacements. The assignment of the
        # two nontrivial labels does not change the norm of the sum.
        labels={x:j for j,x in enumerate(hist)}
        a={s:labels[z] for s,z in table.items()}
        for shift in range(1,l):
            seq=[(v-a[(s+shift)%l])%3 for s,v in a.items() if (s+shift)%l in a]
            # Loose bound implied by three twists of a genus <=2 cover.
            assert energy(seq)<=(4*isqrt(l)+35)**2
            correlations+=1
        checked+=1
    print('local checks',checked,'shift checks',correlations)

def sharpness():
    def corr(word,k):
        m=len(word)
        return Fraction(sum(2 if x==word[(i+k)%m] else -1 for i,x in enumerate(word)),2*m)
    r3=[(corr('01',k)+2*corr('0011',k))/3 for k in range(1,4)]
    r4=[(corr('11000',k)+corr('10100',k))/2 for k in range(1,5)]
    assert r3==[0]*3 and r4==[Fraction(1,10)]*4
    print('two-label mixtures',r3,r4)

if __name__=='__main__':
    sharpness()
    check_local()
    data=load()
    pairs=[r for r in data if r[1]]
    print('q > 7, q < 610000000000')
    measure([z for s,p,z in data if 27*s*s+1<2440000000000])
    print('q > 7, pairs with pq < 10^25')
    measure([z for _,_,z in pairs])
    for X in (20000,40000,80000,160000,320000,378739):
        print('dyadic', X, 2*X)
        measure([z for s,p,z in pairs if X<s<=2*X])
    print('s > 700001')
    measure([z for s,p,z in pairs if s>700001])
    shifted(pairs,16)
