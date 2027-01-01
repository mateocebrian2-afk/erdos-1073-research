# Chen two-factor supply and an optimal-degree quadratic signed kernel

Erdős #1073 — follow-up to PR #44. We use a stronger published
linear-form sieve result, discard squareful moduli, and reduce the
signed filter to degree two, with an explicit negative-tail power
saving. The positive-power lower bound is not established.

## 1. Two-factor moduli from a published form of Chen's theorem

Input: the generalized Chen theorem of Friedlander–Iwaniec,
*Opera de Cribro*, Theorem 25.11, **as explicitly restated in
Theorem 6 of Garcia, Luca, Shi and Udell**, Journal of Number
Theory 208 (2020), 400–417,
https://doi.org/10.1016/j.jnt.2019.08.003 .
We inspected the latter published theorem statement, not the
original textbook page. It says that for fixed pairwise coprime
integers a,c≥1 and b≠0 with 2|abc, the equations ap+b=cs
with p≤t prime and s a product of at most two primes, each
larger than t^(3/11), have ≫_{a,b,c} t/log²t solutions.
The positive constant in their formulation is explicit, though
not needed here. This is the unconditional theorem in §3 of
that paper, not the conditional twin-prime theorems elsewhere.

Apply it with (a,b,c)=(1,−1,2). All hypotheses hold, and
q−1=2m implies q≡3 mod 4 for large t because m is odd.
Let Qgood be the set of primes q such that m=(q−1)/2 is
squarefree, has one or two prime factors, and all its factors
exceed q^(3/11). The theorem and the O(sqrt(t)) possible squares
show
  # {q≤t : q∈Qgood} ≫ t/log²t.
This cumulative lower bound implies that for arbitrarily large
dyadic X (not claimed for every large X) the interval (X,2X]
contains ≫X/log²X members of Qgood. Indeed, if the number in
each sufficiently large dyadic interval were ≤c' X/log²X for
an arbitrarily small fixed c', summing the geometric sequence
of dyadic bounds would violate the cumulative lower bound.
More explicitly, Σ_{j≤J}2^j/j² ≪2^J/J², with an absolute
constant, so choose c' sufficiently small.

On that unbounded sequence of X, set eta=4/7+1/1000,
H=ceil(4X^eta). The audited Baker–Harman binary input of PR #39
applies on each such scale and removes O_A(X/log^A X) exceptions
for fixed A>2. As before, each surviving near-equal binary
prime representation of q+1 yields one odd k≤H with
p=m−k+1 and r=m+k+1 prime. The genuine total orbit supply is
T=Σ_q |K_q| ≫ XH/log⁴X on those scales.
No assertion of asymptotic density of Chen primes in all short
intervals is made.

## 2. Optimal-degree signed filter

Let u_k=(2k−1)!!/2^k in G=F_q^×/{±1}, whose order is m.
As in PR #39, R=mu(h)/phi(h) where h is the order of u_k.
R=1 exactly identifies real successful central orbits. Denote
their count on this Chen family by P.

If m is one prime, put r=1/(m−1) and J_m(x)=(x+r)/(1+r);
this is exactly the identity indicator on the two possible
scores 1 and −r.

If m=ell_1 ell_2 with distinct primes, set
u=1/(ell_1−1), v=1/(ell_2−1), a=uv=1/phi(m), s=u+v.
The possible scores are precisely 1, −u, −v and a.
Define

  J_m(x) = [(x+u)(x+v) − a(1+u)(1+v)]/
                 [(1+u)(1+v)(1−a)].

Then
  J_m(1)=1, J_m(a)=0,
  J_m(−u)=J_m(−v)=−a/(1−a)=−1/(phi(m)−1).
In particular no nonidentity score has positive contribution.
The only negative terms come from the two prime-order
subgroups, each of size at most m/ X^(3/11).

Degree two is minimal for a scalar polynomial in R on
a genuine two-factor modulus that has positive principal
Fourier coefficient, equals 1 at the identity, and is ≤0
at every false score. In fact if c x+d were such a linear
polynomial, then c+d=1 and ca+d≤0 for the positive score a∈(0,1).
If d≥0, ca+d=a+(1−a)d>0, a contradiction. So d<0; since R
has zero principal Fourier coefficient, that coefficient is
negative. The quadratic attains the minimal degree in this
precise restricted class (not a claim about all conceivable
character projections).

## 3. Individual character estimate for actual short odd products

For any nonprincipal multiplicative character chi modulo q
(in particular any nonprincipal character of G), we claim
uniformly for q∈(X,2X] and H as above:

 |Σ_{1≤k≤H} chi(u_k)| ≪ H^(3/4) q^(1/8) (log q)^(1/4).

The proof adapts the shift argument of Garaev–Luca–Shparlinski,
*Character Sums and Congruences with n!*, Theorem 1,
https://arxiv.org/abs/math/0403422 , to the normalized odd
products rather than ordinary factorials.

For 1≤d<D with D≤H and H<q/3 (true for large X),
chi(u_{k+d}) conj(chi(u_k))
=chi(prod_{j=1}^d(2k+2j−1)/2^d).
The polynomial is a product of d distinct linear factors in
F_q, so is not a constant times a power of order ord(chi)>1.
The classical Weil bound for the complete character sum and
its additive twists, followed by completion of an interval,
bounds this correlation over 1≤k≤H−d by O(d sqrt(q) log q).
The standard van der Corput differencing inequality gives
 |S|² ≪ H²/D + (H/D) Σ_{d<D} d sqrt(q) log q
       ≪ H²/D + H D sqrt(q) log q.
Take D≈(H/(sqrt(q) log q))^(1/2), which tends to infinity.
This proves the claim. It is an estimate on all k, not an
estimate on a prime-filtered character sum.

For any proper subgroup of G of index d≥X^(3/11), exact
character orthogonality gives a membership count on all k≤H
at most
  H/d + O(H^(3/4) q^(1/8) (log q)^(1/4))
  ≪ H X^(−1/60),
because eta/4−1/8>1/60 and the logarithmic factor is absorbed
for large X. Restricting to genuine prime-anchor k can only
decrease this nonnegative count.

Thus on each two-factor modulus at most O(H X^(−1/60)) anchors
have either of the two prime orders. Their individual negative
weight is 1/(phi(m)−1)≪1/X. If V_quad=Σ_{q,k∈K_q} J_m(R_q(u_k)),
we obtain the explicit signed comparison

  0 ≤ P−V_quad ≪ H X^(−1/60).

The one-factor moduli contribute no error. Unlike PR #44, the
power exponent here is explicit, and the degree is two instead
of three. The bound is relative at the scale of the principal
term, not an absolute nearest-integer rounding theorem.

## 4. Fourier principal mass and remaining sign target

For two-factor m the expanded numerator of J_m is
  x²+s x−a(s+a).
The normalized denominator is (1+s+a)(1−a).
Let w_j(t) be the Fourier coefficients of R^j, as in PR #39.
w_1(0)=0, w_2(0)=1/phi(m)=a. Hence the principal weight of J_m
is
  W_m(0)= a(1−s−a)/((1+s+a)(1−a))
        = (1−s−a)/(m(1−a)) ∼1/m.
For t≠0 the weight is [w_2(t)+s w_1(t)]/((1+s+a)(1−a))>0.
Thus all weights are positive for sufficiently large q and
sum to 1 from J_m(1)=1. For one-factor m the exact linear
indicator has uniform Fourier weights 1/m.

The principal reference M_quad=Σ |K_q| W_m(0) is ≫H/log⁴X
on the genuine Chen scales. The total negative false contribution
is o(M_quad). A lower bound V_quad≥X^(1/400) on unbounded Chen
scales would imply P≥X^(1/400), hence refute #1073 with exponent
1/800 as before. We still need the exact signed nonprincipal
aggregate ≥−M_quad+X^(1/400). The relative error comparison
and the individual bounds do NOT prove it: a zero-hit scenario
would have V_quad between −o(M_quad) and 0.

The exact cubic indicator on these very same two-factor moduli
also follows directly from PR #44. The point of the quadratic
is to lower the degree while keeping a positive principal
mass and a controlled, one-sided negative tail. The next
analytic issue is the signed target, not obtaining another
formal reduction of the polynomial degree.

## Verification scope
The Lean file checks the score identities, normalization,
principal positivity, linear-degree obstruction, and explicit
exponent inequality. The integer audit verifies the Fourier
coefficient counts and exact score classification for small
one-/two-factor odd m as well as true prime-anchor orbits.
Chen (as quoted in the published source), Baker–Harman and
the classical Weil bound are named external analytic inputs.
The dyadic extraction, character differencing and asymptotic
deductions are written proofs, not fully Lean-formalized or
human-peer-reviewed.
