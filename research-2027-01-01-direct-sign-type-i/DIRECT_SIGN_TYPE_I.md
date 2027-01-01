# One-anchor signed filter and factorial Type I sums

Erdős #1073 — follow-up to PR #45. This removes the Goldbach
pair restriction entirely, increases the principal reference,
and proves uniform factorial Type I and unbalanced Type II estimates. It does NOT prove the signed aggregate or solve #1073.

## 1. Keep the actual sign instead of requiring a reflected prime

Use the Chen two-factor family of PR #45, on its unbounded
dyadic scales X: q∈(X,2X], q≡3 mod 4, m=(q−1)/2 squarefree
with one or two prime factors >q^(3/11), and Q≫X/log² X such
moduli. This uses the generalized Chen–Friedlander–Iwaniec
theorem as explicitly restated in Garcia et al.,
https://doi.org/10.1016/j.jnt.2019.08.003, Theorem 6.

Instead of near-equal Goldbach pairs, take **every prime anchor**
p∈(X/2,X]. Then p<q and n=p−1 lies in an interval of length
asymp X strictly below every q. The prime number theorem gives
K∼X/(2 log X) anchors, independently of q. We want q | (p−1)!+1;
p already divides this integer by Wilson. Distinct (p,q) give
distinct squarefree products pq≤2X².

Let G_q=F_q^×/{±1}, whose order is m, and let R be the primitive
score on G_q from PR #45: for an element of order h, R=mu(h)/phi(h).
Let J_m be the normalized quadratic signed kernel of PR #45
(the exact linear indicator for one-factor m). It equals 1 on
quotient identity, is zero on full order in the two-factor case,
and equals −1/(phi(m)−1) on its two nonidentity prime orders.
All false scores are nonpositive.

Write lambda_q for the quadratic character modulo q. Since
q≡3 mod 4, lambda_q(−1)=−1. For a nonzero v in F_q^× put

  D_q(v) = (1+lambda_q(v))/2 * J_m(R([v])).

Evaluate at the real phase v=−(p−1)! mod q (not an adjustable
shift). At v=1 this has value 1 (the exact desired witness).
At v=−1 it has value 0, even though its quotient class is the
identity. At any other v it is nonpositive, since the sign
gate is 0 or 1. In particular we need neither a second prime
anchor nor any hypothesis about the midpoint factorial sign.
For one-factor m it is the exact indicator of v=1.

## 2. Positive Fourier weights and a larger principal reference

Let J_m(R([v]))=Σ_{chi even} W_m(chi) chi(v), using the positive
normalized weights of PR #45 on characters of the quotient.
Multiplying by the sign gate simply duplicates each coefficient:
W_m(chi)/2 on chi and W_m(chi)/2 on lambda_q chi. The latter
are odd characters, so these two sets partition the whole
character group. All coefficients are nonnegative, sum to 1,
and the principal coefficient is W_m(0)/2∼1/(2m)=1/(q−1).
Evaluating at v=−n! gives the exact formerly missing phase:
chi(−n!)=chi(−1) chi(n!). This does not average or choose the
sign; the quadratic character of −1 is used exactly.

Therefore the signed direct statistic
  V_dir=Σ_{q in Qgood(X)} Σ_{X/2<p≤X prime} D_q(−(p−1)!)
has principal term
  M_dir=K Σ_q W_m(0)/2 ≫ X/log³X.
This replaces the narrower H/log⁴X (H≈X^(4/7+0.001)) reference
of PR #45, without using any Goldbach theorem. It is also
O(X/log³X) by the dimension-two upper sieve on rough m and
prime 2m+1 (the uniform root-count argument of PR #43, with
fixed sieve cutoff X^c below X^(3/11)). Only the lower bound is
needed for the following comparison.

## 3. Negative tail on the real phase is still smaller

Let P_dir be the actual number of direct prime-pair witnesses.
As in PR #45, the only false nonzero contributions in the
two-factor case are from quotient orders ell_1 or ell_2.
Use Theorem 1 of Garaev–Luca–Shparlinski,
*Character Sums and Congruences with n!*,
https://arxiv.org/abs/math/0403422, on the full integer interval
of n=p−1 before imposing primality. For any nonprincipal
character modulo q∼X and interval length N≍X strictly below q,

  |Σ chi(n!)| ≪ N^(3/4) q^(1/8) (log q)^(1/4)
                ≪ X^(7/8) (log X)^(1/4).

Character orthogonality for a subgroup of index d≥X^(3/11)
in G therefore bounds membership on that integer interval by
N/d+O(X^(7/8)(log X)^(1/4)). The prime-anchor subset cannot
increase this nonnegative count. The false value per such
term is at most O(1/phi(m))=O(1/X) in magnitude, and there
are at most 2X moduli. Consequently

  0 ≤ P_dir−V_dir ≪ X^(7/8)(log X)^(1/4)
                   = o(M_dir).

This is a larger, completely genuine target family, with
an explicit relative power saving (e.g. O(M_dir X^(-1/9))
for sufficiently large X). It does not show V_dir positive.
A lower bound V_dir≥X^(1/400) on unbounded Chen scales would
refute #1073 with exponent 1/800.

## 4. Type I sums on genuine factorials

The direct anchor removes the second prime indicator and makes
prime-weighted factorial character sums natural. We establish
the Type I part of a possible Vaughan decomposition.

Let q∈(X,2X], chi a nonprincipal character mod q, d a positive
integer with d<q, and J an interval of M positive integers t
with 1≤dt≤X. Then

  |Σ_{t∈J} chi((dt−1)!)|
      ≪ M^(3/4) d^(1/4) q^(1/8) (log q)^(1/4).       (1)

Proof. For an integer shift h within J, the ratio of the two
factorials is precisely
  ((d(t+h)−1)!)/((dt−1)!) = prod_{j=0}^{dh−1}(dt+j).
Since dh<q and d<q, the polynomial in t has dh distinct roots
over F_q. It is not a constant times a power of order ord(chi)>1.
The standard Weil estimate for its multiplicative character
and additive twists and completion of an interval give
  |Σ_{t,t+h∈J} chi(prod_{j=0}^{dh−1}(dt+j))|
       ≪ d h sqrt(q) log q.
This is the same proof mechanism as GLS Theorem 1 with
unit shifts replaced by step d. Van der Corput differencing
with integer B≤M gives
  |S|² ≪ M²/B + (M/B) Σ_{h<B} d h sqrt(q) log q
       ≪ M²/B + M d B sqrt(q) log q.
If M/(d sqrt(q) log q) is large, use B of order its square
root, rounded to an integer. In the complementary range the
trivial M bound already gives (1), with an absolute constant.
This establishes (1) uniformly in all permitted intervals.

In particular, for J a subinterval of [1,X/d], the bound
is O(X^(7/8) d^(-1/2) (log X)^(1/4)). Let fixed
0<delta<1/4 and D≤X^(1/4−delta). For any coefficients
alpha_d≪_epsilon d^epsilon (for each epsilon>0), take a
sufficiently small fixed epsilon depending on delta. Summing
(1) proves the uniform Type I bound

 |Σ_{d≤D} alpha_d Σ_{t∈J_d} chi((dt−1)!)|
     ≪_delta X^(1−delta/4),

where each J_d is any permitted interval. Indeed the main
power after summing d^(−1/2+epsilon) is at most
7/8+(1/4−delta)(1/2+epsilon)
=1−delta/2+O(epsilon), and logarithms are absorbed.
An inner factor log t can be allowed by partial summation.
This controls the small-divisor portion of the standard
Vaughan decomposition of a von Mangoldt-weighted sum
Σ_{n∈(X/2,X]} Λ(n) chi((n−1)!) (with the parameter product
chosen below X^(1/4−delta)). We do not claim a prime-sum bound.

### A genuine partial Type II saving

We can also treat the unbalanced Type II range. Suppose DM≍X,
both D,M grow at least as a fixed power of X, and one factor,
say M, satisfies M≤X^(1/4−delta). With coefficients
|alpha_d|, |beta_t|≤X^{o(1)}, consider
 B=Σ_{d∼D} alpha_d Σ_{t∼M, X/2<dt≤X} beta_t chi((dt−1)!).

Cauchy–Schwarz in d yields, up to X^{o(1)} factors,
 |B|² ≪ D (DM+Σ_{t1≠t2∼M}|C_{t1,t2}|),
where C is the sum over the intersection interval of permitted
d of chi((dt1−1)!/(dt2−1)!). On shifting d by h within this
interval, the character argument becomes the rational function
 prod_{j=0}^{ht1−1}(dt1+j) / prod_{j=0}^{ht2−1}(dt2+j).
Each polynomial has distinct roots modulo q because ht_i<q
and t_i<q. Since t1≠t2 and h>0, the root-set cardinalities
ht1, ht2 are different. After common roots cancel there is
still at least one simple zero or pole. Hence the rational
function is not a constant times a power of order ord(chi).
Weil and interval completion give O(h M sqrt(q) log q)
for each shift. Exactly the same differencing argument as
(1) yields, uniformly over the intersection interval,
 |C_{t1,t2}| ≪ D^(3/4) M^(1/4) q^(1/8) (log q)^(1/4)
               ≪ D X^(−delta/2) (log X)^(1/4),
since DM≍X and q≍X. Therefore
 |B|² ≪ X^{2+o(1)}(1/M+X^(−delta/2)).
If M≥X^sigma for some fixed sigma>0 this yields a genuine
power-saving Type II bound, with exponent saving
min(sigma/2,delta/4) up to X^{o(1)}.
By switching variables it also holds when D is the small factor.
This does not require the inner bilinear weights to be constant.

### Explicit remaining balanced Type II problem

The genuinely remaining bilinear terms (both factors larger than X^(1/4−delta)) have shape
  Σ_{d∼D} alpha_d Σ_{t∼M} beta_t chi((dt−1)!),
with both factors moderately large. Cauchy in one variable
leads to correlations
  chi((dt_1−1)!/(dt_2−1)!).
After shifting d by h, their ratios involve
  [prod_{j=0}^{h t_1−1}(dt_1+j)] /
  [prod_{j=0}^{h t_2−1}(dt_2+j)].
The degree can now be of order h(t_1+t_2), far larger than
the useful Type I degree when the t_i are large; cancellations
and nondegeneracy need separate treatment. Merely applying
the above Weil bound with a large degree provides no sufficient
bilinear estimate. No saving for that balanced Type II range is asserted here.

Even a prime-weighted *individual* character saving would
not by itself settle the signed aggregate (the principal
term per modulus is small). We ultimately need cancellation
over the actual q and character coefficients at the fixed
−1 phase, with the negative error smaller than M_dir by a
positive margin. This work supplies a concrete new analytic
subproblem rather than another degree reduction.

## Verification scope
Lean verifies the sign-gate algebra, exact true-target
normalization, coefficient expansion, and Type I exponent
arithmetic. The character sums, sieve supply and asymptotic
deductions are written arguments using named analytic inputs.
The finite audit checks the real sign gate for every residue
of small P2 moduli, Fourier coefficient duplication, actual
direct prime pairs and progression factorial ratio identities.
No fully formalized analytic proof or independent human review
is claimed.
