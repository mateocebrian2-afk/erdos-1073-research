"""Further checks for SPIN9.md, written by the round-7 referee (an adversarial
Claude instance; see REVIEW.md, round 7) and kept here unchanged except for the
import path. Uses spin9_z9.py.

(P2c) Proposition 2 for mu, nu = 1 mod 27 sharing a prime ideal.
(P3)  Proposition 3: the kernel xi -> (xi / s5(mu) s2(mu)^2)_3 is principal when
      (mu) = b d^3 with b in Z[omega], and takes all three values for random mu
      whose norm is not a cube.
(P4r) Proposition 4: for real beta (s8 beta = beta), [a + beta] = 0 for non-units.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# ---- prop2_common ----
# Prop 2 with mu, nu sharing a prime ideal (not covered by T5), mu,nu = 1 mod 27 (kappa = 1)
import random
from spin9_z9 import *
random.seed(2026)
def rnd1(sz):
    v=[27*random.randint(-sz,sz) for _ in range(6)]; v[0]+=1; return v
def ideal_set(f): return set((P[0], repr(P[1])) for P,_ in f)
ok=n=nz=0; tries=0
while n<60 and tries<5000:
    tries+=1
    x=rnd1(1); y=rnd1(1); z=rnd1(1)
    if min(abs(norm(x)),abs(norm(y)),abs(norm(z)))<2: continue
    mu=mul(x,y); nu=mul(x,z)          # common factor x; mu,nu = 1 mod 27
    try:
        fmu,fnu,fmn=factor_ideal(mu),factor_ideal(nu),factor_ideal(mul(mu,nu))
    except ValueError: continue
    smn=spin(mul(mu,nu),fmn); sm=spin(mu,fmu); sn=spin(nu,fnu)
    f8=factor_ideal(sig(mu,8)); cop8=not(ideal_set(f8)&ideal_set(fnu))
    g=mul(sig(mu,5),mul(sig(mu,2),sig(mu,2))); k=sym9_ideal(g,fnu)
    if (not cop8) or k is None or sm is None or sn is None:
        good=(smn is None)
    else:
        good=(smn is not None) and ((smn-sm-sn-3*k)%9==0); nz+=1
    n+=1; ok+=good
print("Prop 2 with a common prime factor: %d/%d agree (%d with nonzero prediction)"%(ok,n,nz))

# ---- prop3_princ ----
# Prop 3: xi -> (xi / s5(mu) s2(mu)^2)_3 is principal when (mu) = b d^3 with b from K; nonprincipal for mu of prime norm
import random
from spin9_z9 import *
random.seed(99)
def rnd(sz): return [random.randint(-sz,sz) for _ in range(6)]
def kernel_vals(mu, trials=40):
    g = mul(sig(mu,5), mul(sig(mu,2), sig(mu,2)))
    fg = factor_ideal(g)
    vals=set()
    for _ in range(trials):
        xi = rnd(30)
        if sum(xi)%3==0: continue
        k = sym9_ideal(xi, fg)
        if k is None: continue
        vals.add((3*k)%9)
    return vals
# principal case: mu = (element of K) * d^3
for t in range(5):
    while True:
        b = [random.randint(-5,5),0,0,random.randint(-5,5),0,0]   # in Z[omega]
        d = rnd(2)
        if sum(b)%3 and sum(d)%3 and abs(norm(b))>1 and abs(norm(d))>1: break
    mu = mul(b, mul(d, mul(d,d)))
    print("mu = b*d^3, N(b)=%d N(d)=%d: kernel values %s" % (abs(norm(b)), abs(norm(d)), sorted(kernel_vals(mu))))
# nonprincipal: random mu with norm not a cube
from sympy import integer_nthroot
for t in range(5):
    while True:
        mu = rnd(2)
        if sum(mu)%3 and abs(norm(mu))>1 and not integer_nthroot(abs(norm(mu)),3)[1]: break
    print("random mu, N=%d: kernel values %s" % (abs(norm(mu)), sorted(kernel_vals(mu))))

# ---- realbeta ----
import random
from spin9_z9 import *
random.seed(5)
bad=tot=0
for t in range(30):
    b1,b4=random.randint(-5,5),random.randint(-5,5)
    beta=[0,b1,-b1,0,b4,b4-b1]
    assert sub(sig(beta,8),beta)==[0]*6
    for a in range(-20,21):
        g=add(const(a),beta)
        if sum(g)%3==0 or abs(norm(g))<2: continue
        tot+=1
        s=spin(g)
        if s is not None: bad+=1
print("real beta: %d non-unit gamma, %d with nonzero spin (Prop 4 predicts 0)"%(tot,bad))
