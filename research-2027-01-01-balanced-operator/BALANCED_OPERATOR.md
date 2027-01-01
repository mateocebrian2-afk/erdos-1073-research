# Balanced factorial Type II: a uniform averaged operator bound

Erdős #1073 — follow-up to PR #46. The individual balanced
Type II character sum is still difficult. However, an operator-norm
estimate averaged over prime moduli and characters does not require
Weil estimates for rational functions of growing degree, and is
uniform even when the bilinear weights depend on the character.
This is a magnitude estimate, not the desired signed projection.

## 1. Rectangular factorial ratios never collapse

Let d1<d2 and t1<t2 be positive integers, with d2*t2≤X.
For the factorials F(n)=(n−1)!, consider

  R = F(d1 t1) F(d2 t2) / (F(d1 t2) F(d2 t1)).

It has the representation A/B where
  A=prod_{j=d1 t2}^{d2 t2−1} j,
  B=prod_{j=d1 t1}^{d2 t1−1} j.
The starting point of the first product is strictly larger,
and its number of terms is (d2−d1)t2, strictly larger than
(d2−d1)t1. The corresponding terms are larger and additional
terms are positive integers. Hence A>B≥1 and R is not 1.
For any prime q>X the factorials and products are nonzero mod q;
the rectangular congruence R≡1 mod q is equivalent to q|A−B.
Since 0<A−B<X^((d2−d1)t2), at most (d2−d1)t2 distinct
primes >X can satisfy it. By interchanging the roles of d,t,
we get the improved bound

  number of prime q>X with R≡1
    ≤ min((d2−d1)t2,(t2−t1)d2).                     (1)

No estimates for incomplete character sums of high-degree
polynomials are used. Lean verifies the strict product
inequality for every ordered rectangle.

## 2. Fourth-power trace bound for a local matrix

Let Qset be any set of Q primes in (X,2X], and give each
q∈Qset equal weight, followed by uniform choice of all
multiplicative characters chi modulo q. For dyadic intervals
d~D, t~M, DM≍X, let A(q,chi) be the matrix with entry

  A_{d,t}=chi((dt−1)!) if X/2<dt≤X;
  A_{d,t}=0 otherwise.

The mask may in fact be any fixed entry mask supported in dt≤X.
For a block of at most U consecutive rows and V consecutive
columns, trace positivity gives

  ||A_block||_op^4 ≤ tr((A_block A_block^*)²).

Expanding the trace gives the sum of character cross ratios
over d1,d2,t1,t2 whose four entries are present.
Averaging characters by exact orthogonality gives 1 if the
factorial rectangle ratio is 1 mod q, and 0 otherwise.
Rectangles with d1=d2 or t1=t2 contribute at most UV(U+V);
there are at most U²V² other rectangles. By (1), the average
over q of the indicator for an ordered nondegenerate rectangle
is at most min(2UM,2VD)/Q (or 1, if that is smaller).

We obtain the exact upper bound, regardless of masks,

  E ||A_block||_op^4
  ≤ UV(U+V) + U²V² min(1,2UM/Q,2VD/Q).             (2)

The use of the trace avoids selecting vectors before the
averaging, and is essential for uniformity in weights.

## 3. Uniform averaged balanced Type II theorem

Define
  B*(q,chi) = sup_{|alpha_d|,|beta_t|≤1}
               |Σ_{d~D,t~M} alpha_d beta_t A_{d,t}|.
The supremum permits arbitrary q- and chi-dependent complex
weights. In a block with U×V entries, Cauchy–Schwarz bounds the
bilinear form by sqrt(UV) times the operator norm. Thus (2)
implies the L^4 bound on the block supremum

  ||B*_block||_{L^4} ≤ UV [1/U+1/V+
                                min(1,2UM/Q,2VD/Q)]^(1/4).

Let T=min(D,M)≥2, L=floor(sqrt(T)), partition each dyadic
interval into consecutive blocks of widths U=ceil(D/L),
V=ceil(M/L), with a possibly shorter last block, for which
the same full-size upper bound is valid. There are ≤L² blocks
(up to harmless absolute constants for rounding) and
Σ of the nominal block areas is O(DM)=O(X). The triangle
inequality for the supremum and Minkowski in L^4 yield

  ||B*||_{L^4}
  ≪ X [ T^(-1/2) + X/(Q sqrt(T)) ]^(1/4).          (3)

Indeed 1/U+1/V≪L/T, and min(UM,VD)≪DM/L.
This is valid on every family of Q primes above X, including
the Chen family from PR #45/46; for that family
Q≫X/log² X on unbounded dyadic scales, so (3) gives

  ||B*||_{L^4(q,chi)} ≪ X T^(-1/8) (log X)^(1/2).

If T≥X^alpha with fixed alpha>0, the L^4 saving is
X^(−alpha/8+o(1)), uniformly for arbitrary bilinear weights.
At the balanced central point D,M≍sqrt(X), the bound is
O(X^(15/16)(log X)^(1/2)), versus the trivial O(X).
By Markov, the proportion of (q,chi) tuples with
B*>X^(1−alpha/16) is O(X^(−alpha/4) log² X).
In particular, for all but a proportion tending to zero of the
modulus-character pairs, the Type II bound is uniform over
every pair of bounded coefficient vectors. For coefficients
bounded by X^{o(1)}, the same power exponent up to o(1) follows.

A sharper asymmetric partition is available when D≥M.
Do not partition the shorter t interval at all: V≈M, and
U≈sqrt(Q/M), rounded to an integer, for the d blocks
(assuming Q≥M and Q≲DM, as in the intended ranges).
Then 1/U and UM/Q are both O(sqrt(M/Q)); the same Minkowski
argument gives
  ||B*||_4 ≪ X [1/M + sqrt(M/Q)]^(1/4).
For Q≫X/log²X and DM≍X this is
  ≪ X [1/M + D^(-1/2) log X]^(1/4).
Consequently when M=X^(alpha+o(1)), D=X^(1-alpha+o(1)),
0<alpha≤1/2, the averaged uniform saving is
min(alpha,(1−alpha)/2)/4 (up to o(1)), attaining 1/12
near the exponent pair (1/3,2/3) and retaining 1/16 at
(1/2,1/2). One may interchange rows and columns if M>D.

Conditioning on nonprincipal characters only, or a family
of characters of relative density bounded below, costs just
a constant in the averaged inequality because the trace and
fourth powers are nonnegative. This applies to both character
parities and, on the rough two-factor moduli, to full-order
characters in the odd quotient. The estimate does not assert
an individual bound uniform in every fixed q and chi.

## 4. Relation to PRs #42 and #46 and the signed obstruction

PR #42 already bounds the mean square for any FIXED coefficient
sequence on the factorial indices, by averaging collisions
of pairs of factorial values. It even gives a better exponent
in that different, fixed-weight problem. Equation (3) is a
uniform operator estimate after taking a supremum over all
bilinear coefficient choices, which does not follow from a
fixed-vector mean square by exchanging supremum and average.
The fourth-power rectangular trace is the additional input.

PR #46 proves individual Type I and unbalanced Type II
estimates by shifting a single variable. For both parameters
~sqrt(X) its polynomial degrees are too large for a useful
individual Weil estimate. The rectangular trace avoids that
loss **on average over q and chi** and thus covers the
balanced region in this averaged, uniform-in-weights sense.
The individual balanced bound is not claimed.

In the actual direct-sign formula of PR #46 the coefficients
of the character projection are positive and comparable to
1/q. Therefore the magnitude bound above transfers to this
weighted modulus-character average. Even at D,M~sqrt X it
only bounds the absolute contribution of such a balanced box
to the signed aggregate by approximately
Q X^(15/16) (log X)^(1/2). The principal reference is only
of order X/log³X; this is far too large to force a positive
margin. Moreover the trace and its averages are invariant
when the whole matrix for a given q,chi is multiplied by
a unimodular constant (phase). They cannot by themselves
pin down the absolute factorial phase at −1. The needed
signed cancellation remains an open step.

## Verification scope

The Lean file checks the strict monotonicity of consecutive
products, the nontrivial rectangle inequality, and the saving
exponent arithmetic. The trace argument and averaging are
written analytic proofs (standard matrix spectral inequality,
character orthogonality, prime-factor counting, Minkowski),
not fully Lean-formalized or independently peer-reviewed.
Integer audits verify both representations of the factorial
cross ratios, height/divisibility bounds and the exact modular
character-averaged rectangular counts on small masked matrices.
No positive asymptotic witness bound or solution is claimed.
