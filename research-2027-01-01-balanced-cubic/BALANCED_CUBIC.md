# Balanced three-factor moduli: control of the negative cubic tail

Erdős #1073 — follow-up to PR #43, targeting its negative contribution.
We prove a stronger signed separation of the true hit count from false
orders, while retaining the genuine prime supply. This does not yet
give a positive lower bound for the signed statistic.

## 1. Remove the narrow imbalanced three-factor region

Use the squarefree, X^theta-rough moduli m=(q−1)/2 from PR #43,
theta=1/4−epsilon. There are at least c1 epsilon X/log²X
before discarding the O(epsilon³ X/log²X) four-factor subset
and the o(X/log²X) repeated factors. Here epsilon>0 is fixed
sufficiently small and can be decreased before taking X→∞.

For m=ell_1 ell_2 ell_3 squarefree, ell_1<ell_2<ell_3,
add the balancing condition
  ell_1 ell_2 > X^(1/2+epsilon).

If it fails, both ell_1,ell_2 are in
[X^(1/4−epsilon), X^(1/4+2epsilon)]. Fix A=ell_1 ell_2
and count possible prime t=ell_3∈[z,U] where U=X/A,
with 2At+1 prime. The uniform dimension-two Selberg bound
proved in PR #43 applies unchanged: U≤X^(1/2+2epsilon);
its sieve cutoff U^c0 for sufficiently small absolute c0 is
<z, so no sieving odd prime divides A, the polynomial root
counts are 2 at odd sieving primes and 1 at 2, and the CRT
remainders are uniform. The bound is O(U/log²U)
=O(X/(A log²X)), since U≥z for a candidate. Sum over the pair
of selected primes. The reciprocal-prime sum over the narrow
interval is O(epsilon) by Mertens' theorem, as X→∞ with fixed
epsilon. Therefore the cost of the new exclusion is
O(epsilon² X/log²X). With epsilon sufficiently small, the
lower bound c1 epsilon still dominates both exclusions
C3 epsilon²+C2 epsilon³. We retain ≫_epsilon X/log²X moduli.

For one- or two-factor m we impose no further condition.
For three factors write
  A_q=1/(ell_1−1), B_q=1/(ell_2−1), C_q=1/(ell_3−1),
  a=A_q B_q.
Then the new balance implies
  a≪ X^(−1/2−epsilon), ell_3≪ X^(1/2−epsilon),
  a C_q = 1/phi(m) ≍1/X.
For two factors a=1/phi(m)≍1/X.

The only cited sieve inputs are those in PR #43 (dimension-one
linear sieve with Bombieri–Vinogradov, and uniform dimension-two
upper sieve); notably no hypothesis on primes of special form
beyond these classical theorems is added. Prime supply and
central anchor orbits K_q are as in PR #43, with H=ceil(4X^eta),
eta=4/7+1/1000, and T=Σ|K_q|≫_epsilon XH/log⁴X.

## 2. A new cubic annihilating the dominant prime-order terms

For at least two prime factors set u=A_q, v=B_q and a=uv.
Define
  G_m(x) = (x+u)(x+v)(x−a) / ((1+u)(1+v)(1−a)).
Denote the denominator by D_m; D_m≥1/2 for all sufficiently
large X. For one prime factor ell_1 define instead
  G_m(x) = x(x+1/(ell_1−1))/(1+1/(ell_1−1)).

Use the actual PR #39 primitive score R=mu(h)/phi(h), where h is
the order of u_k=(2k−1)!!/2^k in F_q^×/{±1}. As before R=1
if and only if the central orbit is successful.

For one- and two-factor moduli, G_m(R) is EXACTLY the success
indicator: the nonidentity order scores for two-factor m
are −u,−v,uv, all roots of the cubic.

For three-factor moduli, let r=C_q, so 0<r≤v≤u and a≤v,u.
The two troublesome prime-order scores −u,−v are now roots.
The remaining prime-order score is −r. Every two-factor score
is positive and at most a; the triple-order score is −ar.
All these scores lie in [−v,a]. Therefore:
  G_m(1)=1 and G_m(R)≤0 for EVERY nonidentity order.
There are no positive false values (unlike the small positive
error allowed in PR #43).

Moreover, for two-/three-factor orders, |R|≤a and
  |(R+u)(R+v)(R−a)| ≤ (2u)(2v)(2a)=8a².
For the largest prime order R=−r,
  0≤−(R+u)(R+v)(R−a) ≤ uv(r+uv)= ar+a² ≪ 1/X.
Here all bounds are for the unnormalized numerator;
division by D_m costs at most 2. The potentially large
negative values from the two small prime orders are exactly zero.

## 3. Count the remaining prime-order orbits without Fourier cancellation

Lemma. Suppose q>X, H<q and L|m, L≥1. Among 1≤k≤H,
the number M of short normalized odd products u_k lying in
the subgroup of order L in F_q^×/{±1} satisfies
  M≪1+(L H²)^(1/3).
This is an elementary polynomial-root and spacing argument.

For two such indices k and k+d, their ratio lies in the same
subgroup. Modulo the prime q, this implies that k is a root of
one of the two polynomial equations
  [prod_{j=1}^d (2k+2j−1)]^L = ±2^(dL).
Both polynomials have degree Ld, with leading coefficient
2^(Ld) nonzero modulo q. Thus for each fixed gap d there
are at most 2Ld possible starting indices in [1,H],
since H<q. This holds even if Ld≥q (the root bound may then
be weak but remains valid).

If M≥2, let J=M−1 and sort the membership indices. The J
consecutive gaps have total at most H. With D=ceil(2H/J),
at least J/2 of the gaps are ≤D. There are at most
Σ_{1≤d≤D}2Ld=L D(D+1)≤2LD² such consecutive gaps,
so J≤4LD². And D≤3H/J since J≤H. Multiplying gives
J³≤36LH². The case M≤1 is immediate. Prime anchor restrictions
only decrease the membership count.

For the retained three-factor moduli, L=ell_3≤X^(1/2−epsilon)
and therefore the count of largest-prime-order anchor orbits
is O(X^((1/2−epsilon+2eta)/3)) per q, even before imposing
primality. Since each corresponding false contribution is O(1/X),
and there are ≤2X moduli, the total possible magnitude from this
order is
  O(X^((1/2−epsilon+2eta)/3)).
The other false orders cost T O(a²)≤O(XH * X^(−1−2epsilon))
=O(H X^(−2epsilon)).

Put V_bal=Σ_{q,k∈K_q} G_m(R_q(u_k)); let P_bal count the actual
successful orbits on these retained moduli. Combining the above:

  0 ≤ P_bal − V_bal
    ≪ H X^(−2epsilon) + X^((1/2−epsilon+2eta)/3)
    ≪ H X^(−kappa),
  kappa=min(2epsilon, (eta−1/2+epsilon)/3)>0.

**All false terms are nonpositive and their aggregate absolute
size is o(H/log^A X) for every fixed A.** The previous cubic had
large potentially negative small-prime-order terms. Here they
are killed exactly, and the single dominant remaining order is
sparse by a deterministic polynomial-root argument.

This is relative approximation at the scale of the principal
reference, not absolute nearest-integer rounding. In particular
V_bal≥X^(1/400) on unbounded scales would imply P_bal≥X^(1/400)
and refute #1073. That positive lower bound is not established.

## 4. Fourier principal mass is preserved

For the three-factor and two-factor polynomial write
  (x+u)(x+v)(x−a) = x³+(u+v−a)x²+a(1−u−v)x−a².
Since u+v≤1 for sufficiently large q and a=uv, both nonconstant
lower coefficients are nonnegative. Let w_s(t) be the Fourier
weights of R^s, as in PR #39/#43. The new exact Fourier weights are
  W_bal(t)= [w_3(t)+(u+v−a)w_2(t)+a(1−u−v)w_1(t)
              −a² 1_{t=0}] / D_m.
For all t≠0 the numerator is positive because w_3(t)>0.
For t=0, w_3(0)=m^(-1)(1+O(z^(-2))) while a²≪X^(−1−2epsilon)
and m≍X. Thus the principal weight also stays positive and
is (1+o(1))/m. The one-factor case has only nonnegative
coefficients and analogous principal weight. All normalized
weights sum to 1 from G_m(1)=1.

Consequently M_bal=Σ_q |K_q| W_bal(0)≫H/log⁴X, and the negative
false contribution in section 3 is o(M_bal). The remaining
signed estimate is
  Σ_q Σ_{t≠0} W_bal(t) Σ_{k∈K_q} chi_t(u_k)
      ≥ −M_bal+X^(1/400).

The new bound on false orders implies only
V_bal≥−o(M_bal), not V_bal>0. This distinction matters; the
signed nonprincipal term could still cancel almost the entire
positive principal mass. PR #42's phase-invariant multi-modulus
norm estimate does not exclude this. No resolution is claimed.

## Verification scope
Lean checks the polynomial sign, exact roots, uniform magnitude
bounds, gap-to-cube arithmetic and exponent margin. The finite
audit verifies all abstract score cases and every actual tested
central phase, as well as deterministic subgroup-gap bounds.
The sieve inputs and polynomial root argument are given as
written proofs; they are not fully formalized in Lean and the
work has not been independently human-peer-reviewed.
