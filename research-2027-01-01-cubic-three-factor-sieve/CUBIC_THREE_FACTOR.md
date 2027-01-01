# A cubic signed kernel after excluding four-factor moduli

Erdős #1073 — partial improvement to PR #39, from a critical review
of PRs #39 and #42. Neither the conjecture nor the signed lower
bound is proved. This is a new sufficient cubic moment in place of
the sixth moment; the reduction uses classical explicit sieve inputs.

## 1. Retain the prime supply with at most three prime factors

Fix a sufficiently small positive epsilon<1/1000 (chosen below),
theta=1/4−epsilon, z=X^theta. Consider primes X<q≤2X,
q≡3 mod 4, with m=(q−1)/2 having all prime factors ≥z.
For large X, Omega(m)≤4.

**Lower sieve bound with its dependence on epsilon.** Sieve out
prime divisors of m below z. For odd squarefree d, the condition
d|m and q≡3 mod 4 specifies exactly one reduced residue class
modulo 4d. Sieve density at each odd prime ell is 1/(ell−1),
at 2 it is zero. Bombieri–Vinogradov supplies a level
D=X^(1/2−epsilon) for these moduli, with logarithmically saving
total remainder of arbitrarily fixed order. The dimension-one
product is asymptotic to a positive constant over log z, by
Mertens' theorem (the ratio to the usual prime product converges).
The lower linear sieve function for 2<s<3 is

  f(s)=2 exp(gamma_E) log(s−1)/s,
  s=(1/2−epsilon)/(1/4−epsilon)=2+epsilon/(1/4−epsilon).

In particular f(s)≥c epsilon for a uniform positive c if epsilon
is small enough. The standard lower sieve error tends to zero
for every fixed epsilon. Thus the number of such q is at least
c1 epsilon X/log²X for an absolute c1>0, for X sufficiently large
depending on epsilon. No uniform error in a variable epsilon
is needed: first choose epsilon, then let X→∞.

A primary modern statement of this input is Matomäki and
Zuniga-Alterman, *Weighted sieves with switching*, Lemma 2.5
and (2.5), DOI https://doi.org/10.1017/S0305004125000258.
Its density convention is g(d)/d; here g(ell)=ell/(ell−1).
The level-of-distribution condition follows directly from the
usual Bombieri–Vinogradov theorem for dyadic intervals.

**Uniform upper bound for the four-factor subset.**
If m=ell_1 ell_2 ell_3 ell_4 with all ell_i≥z, then each ell_i lies
in [X^(1/4−epsilon), X^(1/4+3epsilon)]. Put
a=ell_1 ell_2 ell_3 (repetitions allowed) and U=X/a.
We only need a with U≥z. For fixed a, the remaining prime
ell_4 lies in [z,U], and both ell_4 and 2a ell_4+1 must be prime.
An absolute upper bound is O(U/log²U), uniformly in a in this
range. Here is why the possible growth of a causes no issue:

Use a dimension-two Selberg upper sieve on the multiset of
polynomial values t(2at+1) for integers t≤U. Choose level D0=U^(1/8), and sieve by
all primes r<U^c0 for sufficiently small absolute c0>0
(with c0<1/2, in particular). Since U≤X^(1/4+3epsilon),
the sieving primes are <z for small epsilon. No such odd prime
divides a, so the root counts are exactly 2 modulo each odd
sieving prime, and 1 modulo 2. Both candidate primes
t≥z and 2at+1 are larger than the sieving cutoff. Thus all
candidates are counted by the sifted set. For squarefree d
composed of sieving primes, CRT gives density rho(d)/d,
rho(d)≤2^omega(d), and a remainder of absolute size at most
rho(d), independent of a. The sieve product has dimension two,
V≍1/log²U with absolute constants. For example apply the
explicit Selberg upper bound in Bharadwaj–Rodgers, *Large prime
factors of well-distributed sequences*, Theorem 15,
DOI https://doi.org/10.4153/S0008439526101982.
Take c0 small enough for its fixed dimension parameter. The
weighted remainder Σ_{d<D0} tau_3(d)|r_d| is ≤Σ_{d<D0}d³
=O(D0⁴)=O(U^(1/2)), since for squarefree d,
tau_3(d) rho(d)≤6^omega(d)≤d³.
This proves the claimed uniform upper bound, and log U≥theta log X.

Sum over the three ordered choices of ell_i. Mertens' prime
reciprocal sum gives, for fixed epsilon,
Σ_{z≤ell≤X^(1/4+3epsilon)} 1/ell
=log((1/4+3epsilon)/(1/4−epsilon))+o(1)=O(epsilon)
with an absolute constant for small epsilon and sufficiently
large X. Hence the number of four-factor moduli is at most

  C1 X/log²X (Σ 1/ell)^3 ≤ C2 epsilon³ X/log²X.

Since c1 epsilon dominates C2 epsilon³ as epsilon→0, one can
choose a sufficiently small fixed epsilon<1/1000 so that deleting
all four-factor moduli retains ≫_epsilon X/log²X primes q.
No numerical value of the effective constants is asserted.

We can additionally discard every nonsquarefree m. Indeed,
if d is a repeated prime divisor, d≥z and d≤sqrt(X), so the
number of such m≤X is bounded by
Σ_{z≤d≤sqrt(X), d integer} floor(X/d²)=O(X/z).
This is o(X/log²X). The resulting moduli therefore have
squarefree m with 1≤omega(m)≤3 and all prime factors ≥z,
with ≫_epsilon X/log²X supply.

## 2. Prime anchors and exact phase

Let eta=4/7+1/1000 and H=ceil(4X^eta). Use the Baker–Harman
binary estimate audited in PR #39: for all but O_A(X/log^A X)
even s in the target range there are ≫H/log²X representations
as two primes within H of s/2. For q as above put s=q+1
and m=(q−1)/2. Since m+1 is even and the represented primes
are large and odd, each unordered pair yields exactly one
odd k>0 with p=m-k+1 and r=m+k+1 prime and k≤H.
Taking A>2 eliminates negligible exceptional q. Thus

  T=Σ_q |K_q| ≫_epsilon XH/log⁴X,  T≪XH.

Keep the exact central phase u_k=(2k−1)!!/2^k in the odd cyclic
group F_q^×/{±1} of order m, as in PR #38/#39. If h is its
order then R=mu(h)/phi(h), and h=1 exactly means a genuine
success, with one of p,r a prime anchor for the admissible
product with q. Let P_c denote the number of successes on
the new restricted family.

## 3. Cubic signed filter

Let ell_min and L be the smallest and largest prime divisors of m,
a=(ell_min−1)^(-2)≤(z−1)^(-2), b=1/(L−1). Define the normalized real cubic

  F_m(x)=x (x−a)(x+b) / ((1−a)(1+b)).

For sufficiently large X the denominator is positive and tends
to 1, and F_m(1)=1 exactly.
As m is squarefree with at most three prime factors, we can
classify all h>1:

* h prime: R=−rho, rho=1/(h−1)≥b, hence R(R−a)(R+b)
  =rho(rho+a)(b−rho)≤0.
* h has two prime factors: 0<R≤a, so F_m(R)≤0.
* h has three prime factors: necessarily h=m. Here
  rho=1/phi(m)≪1/X, and b≪X^(−1/3) since L≥m^(1/3)
  and all prime divisors grow. Even if F_m(−rho)>0,
  F_m(−rho)≪rho(rho+a)b≪X^(−4/3−2theta).

Thus the exact cubic statistic V=Σ_{q,k∈K_q} F_m(R_q(u_k))
satisfies the one-sided bound

  V≤P_c+O(X^(eta−1/3−2theta)) = P_c+O(X^(−1/4)).

The exponent inequality follows from theta>0.249 and
eta=4/7+0.001; no magnitude estimate on the negative
prime-order contribution is needed. This is a one-sided filter,
**not** rounding in absolute value: V may be substantially
negative. A lower bound V≥X^(1/400) on unbounded scales would
give P_c≫X^(1/400), hence refute #1073 with exponent 1/800.
No such lower bound is proved here.

## 4. Fourier coefficients and the residual actual target

Write R(j)=phi(m)^(-1)Σ_{(t,m)=1} e(tj/m). For s=1,2,3,
the exact coefficient of R^s at t is
  w_s(t)=m^(-1) prod_{ell|m}(1+(-1)^s c_ell(t)/(ell−1)^s),
where c_ell(t)=ell−1 if ell|t, and −1 otherwise.
This is the same local recurrence and CRT calculation in PR #39;
for s=1 it just gives the primitive-character indicator divided
by phi(m). In particular w_1(0)=0, and
w_3(t)=m^(-1)(1+O(z^(-2))),
w_2(t)=m^(-1)(1+O(z^(-1))),
0≤w_1(t)≪1/m.

Expanding F_m(R)= [R³+(b−a)R²−abR]/((1−a)(1+b))
gives the exact Fourier weights
  W_m(t)=[w_3(t)+(b−a)w_2(t)−ab w_1(t)]/((1−a)(1+b)).
Despite the negative linear coefficient, all these weights are
positive for sufficiently large X:
  W_m(t)=m^(-1)(1+O(z^(-2))) uniformly in t,
because b=O(z^(-1)), a=O(z^(-2)), and the denominator is
1+b−a−ab. The weights sum to 1 from F_m(1)=1.
Consequently the principal reference M_cubic=Σ_q |K_q| W_m(0)
is ≫H/log⁴X. The exact unresolved task is
Σ_q Σ_{t≠0} W_m(t) Σ_{k∈K_q} chi_t(u_k)
≥ −M_cubic+X^(1/400).

This reduces the degree of the signed character polynomial
from six to three using a verified prime-supply argument.
It does NOT itself bound that signed sum. PR #42 is a true
multi-modulus mean-square bound, but it does not apply directly
to the fixed signed phase: products of characters here are in
one field, and magnitude-only averages cannot distinguish phase.
No stronger conclusion about the conjecture is claimed.

## Verification scope
The sieve and Baker–Harman inputs are explicitly classical;
the supply and cubic estimate above are written analytic proofs,
not fully formalized in Lean. Lean checks the sign algebra,
positive denominator/normalization, upper bound for the triple
case, expansion, and exponent margin. The integer audit checks
the exact sign and local convolution coefficients on squarefree
odd m with up to three prime factors. A second audit checks the
actual central phase, exact orbit hits, and filter for small q.
Finite checks never imply the missing lower bound.
