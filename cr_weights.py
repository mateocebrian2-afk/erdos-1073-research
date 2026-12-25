"""Generate rigorously bounded integer Taylor coefficients and the prime scan."""
from math import isqrt
from fractions import Fraction as R
import sys

Q = 1 << 60
B = 128
def weights():
    # Fixed-point intervals enclosing pi, exp and the integrated Gaussian.
    # An alternating expansion at zero is fine for one small table.
    H = 10**95
    def atan(d):
        a = sum(R((-1)**i, (2*i+1)*d**(2*i+1)) for i in range(90))
        return a, a + R(1,181*d**181)
    a,b = atan(5)
    c,d = atan(239)
    lo,hi = 16*a-4*d,16*b-4*c
    p = int(lo*H)
    assert 3*H < p and hi*H < p+1 < 4*H
    assert 3141592653589793238 < lo*10**18 < hi*10**18 < 3141592653589793239
    for j in range(4*B+1):
        # t_k = (-pi*x^2)^k/k!, x=j/B. Sum the first 260 terms.
        l = h = H
        el = eh = il = ih = 0
        for k in range(260):
            el += l
            eh += h
            il += l//(2*k+1)
            ih -= (-h)//(2*k+1)
            den = H*B**2*(k+1)
            v = [-y*z*j*j for y in (l,h) for z in (p,p+1)]
            l,h = min(v)//den, -((-max(v))//den)
        assert 0 <= h < 10**62
        # Both next terms positive, decreasing thereafter.
        eh += h
        ih += h
        fl,fh = H+(-2*j*ih)//B, H-(2*j*il)//B
        E = [(el,eh)]
        F = [(fl,fh)]
        for k in range(1,12):
            u,v = E[-1]
            F.append(((-2*v)//(B*k),-((2*u)//(B*k))))
            r,t = E[-2] if k>1 else (0,0)
            vs = [-2*y*z for y in (p,p+1) for z in (j*u+r,j*v+t)]
            den = H*B*B*k
            E.append((min(vs)//den,-((-max(vs))//den)))
        row = []
        for u,v in E+F:
            z = (u*Q+H//2)//H
            assert (z-1)*H <= u*Q <= v*Q <= (z+1)*H and abs(z) <= Q
            row.append(z)
        assert sum(abs(v) for v in row[:12]) < 2*Q
        assert sum(abs(v) for v in row[12:]) < 2*Q
        print(*row)

def primes(n):
    sieve = bytearray([1])*(n+1)
    for i in range(2,n+1):
        if sieve[i]:
            yield i
            sieve[i*i::i] = bytes(len(range(i*i,n+1,i)))

def scan(limit):
    # Directly sieve both polynomials in s = 2t+1 by finding their roots.
    # For modest scan sizes use sympy only for modular square roots.
    from sympy.ntheory import sqrt_mod
    L = (limit+1)//2
    P,Qq = bytearray([1])*L,bytearray([1])*L
    for r in primes(isqrt((27*limit**2+1)//4)):
        if r < 5: continue
        for a,den,out in [(9,2,P),(27,4,Qq)]:
            if pow(-a,(r-1)//2,r)!=1: continue
            z = int(sqrt_mod(-a,r))*pow(a,-1,r)%r
            assert (a*z*z+1)%r == 0
            for sign in (-1,1):
                start = ((sign*z-1)*((r+1)//2))%r
                if (a*(2*start+1)**2+1)//den == r: start+=r
                out[start::r] = bytes(len(range(start,L,r)))
    for i in range(L):
        if Qq[i]: yield 2*i+1, P[i]

def job(s):
    D = 3*((27*s*s+1)//4)
    t = isqrt((1<<176)//D)
    return s,t>>64,t%2**64,isqrt(16*D)

if __name__ == '__main__':
    if sys.argv[1]=='weights': weights()
    elif sys.argv[1]=='jobs':
        for s in sys.stdin: print(*job(int(s)))
    elif sys.argv[1]=='scan':
        for s,flag in scan(int(sys.argv[2])): print(s,flag)
