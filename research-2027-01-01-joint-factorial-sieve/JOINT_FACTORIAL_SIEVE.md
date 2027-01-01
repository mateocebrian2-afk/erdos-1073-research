# Joint factorial-character large-sieve bound over distinct prime moduli

Partial analytic progress toward Erdős #1073. This estimates a true
joint distribution of factorial residues across varying primes. It
does **not** estimate the mass at the prescribed joint target -1.

## Setup and theorem

Let X≥3, Qset={q prime : X<q≤2X}, Q=|Qset|, and I a consecutive
interval of N integers from [1,floor(X)]. Fix k with 1≤k≤Q.
Choose an ordered tuple of k distinct primes q_1,...,q_k uniformly
from Qset, and independently choose all multiplicative characters
chi_j modulo q_j uniformly, including principal characters. Let
a_{qtuple}(n) be arbitrary complex weights independent of the
characters and satisfying |a_{qtuple}(n)|≤b_n for a fixed nonnegative
envelope b_n. Let B0=sum_{n∈I} b_n², and
S(qtuple,chi)=sum_{n∈I} a_{qtuple}(n) prod_j chi_j(n!).

For an integer H with 1≤H≤min(N,Q), partition I into consecutive
blocks of length at most H, and let M be the maximum number of
nonzero envelope entries in one such block. Then

E_{qtuple,chi} |S|² ≤ ceil(N/H) [1+M(H/Q)^k] B0.       (1)

In particular, M≤H; taking H=min(N,floor(Q^{k/(k+1)})) gives

E |S|² ≪ (1+N/Q^{k/(k+1)}) B0                         (2)

with an absolute constant, even for k varying as specified.
This is a quadratic-form bound, not a random-residue assumption.

### Proof
For n≠m, with n>m, let R_{n,m}=prod_{l=m+1}^n l−1, which is positive
for n>m≥1. All q∈Qset are larger than n. Hence q divides n!−m!
exactly when q divides R_{n,m}. As 0<R_{n,m}<X^{n−m}, at most n−m
distinct primes >X can divide R_{n,m}. Write r_{n,m} for their count.
(For n=m set r_{n,n}=Q.)

For a single block J, character orthogonality using the true
factorial values gives

E_chi |S_J|² =
sum_{n,m∈J} a_{qtuple}(n) conj(a_{qtuple}(m))
       prod_{j=1}^k 1_{q_j | n!−m!}.

On averaging over ordered tuples, the probability of joint equality
is (r_{n,m})_k/(Q)_k, exactly, where (r)_k denotes the falling
factorial, zero when r<k. If r≤Q this is ≤(r/Q)^k: if r≥k, each
factor (r-j)/(Q-j)≤r/Q for 0≤j<k. The bound also holds when r<k.

Thus triangle inequality and Cauchy–Schwarz give
E |S_J|² ≤ sum_{n∈J} b_n² + (H/Q)^k (sum_{n∈J} b_n)²
≤ [1+M(H/Q)^k] sum_{n∈J} b_n².
The diagonal contribution used probability one. Sum block sums via
|sum_J S_J|² ≤ ceil(N/H) sum_J |S_J|² and take expectations.
This proves (1); (2) follows by the indicated choice of H.
The proof permits genuine modulus-dependent anchor restrictions in
the weights, provided the common envelope assumption is met.

The assertion about the quotient of falling factorials is
verified in Lean in the accompanying file (with finite algebra);
the character orthogonality, prime-factor bound and asymptotic
corollaries are stated and proved here, not claimed Lean-formalized.

## Prime anchors, two-prime correlations

Take I=[ceil(X/2),floor(X)−1] and b_n=1_{n+1 prime}, so B0=K∼X/(2log X).
By the prime number theorem Q∼X/log X. The usual Brun–Titchmarsh
bound for primes in an interval of length H≫X^c, with fixed c>0,
gives M≪H/log X. For fixed k≥1 and the choice
H=floor((Q^k log X)^{1/(k+1)}), valid for sufficiently large X,
equation (1) gives

E |S|² ≪_k X^{1+1/(k+1)} / (log X)^{2/(k+1)}.       (3)

For k=2, the joint character average is therefore bounded by
O(X^{4/3}/log^{2/3} X), i.e. RMS O(X^{2/3}/log^{1/3} X), a
polynomial saving over the trivial K≈X/log X.

Restricting to tuples with all characters nonprincipal increases
the upper bound by at most (1−1/(X−1))^{-k}, since squared
magnitudes are nonnegative. For fixed k, restriction to characters
of full order q_j−1 costs at most O_k((log log X)^k), by the standard
lower bound phi(m)/m≫1/log log m. However that does not change the
nature of the fixed-target barrier.

If weights are the modulus-independent prime anchor indicators, the
average over characters for a fixed tuple equals exactly the
collision energy E(qtuple) of the real joint residue vectors
((n!) mod q_1,...,(n!) mod q_k) as n+1 ranges over these primes.
By Markov at least half the ordered prime tuples have energy at
most twice (3). Cauchy–Schwarz then gives that their number of
distinct joint residue vectors is at least K²/E(qtuple), namely

  ≫_k X^{k/(k+1)}/(log X)^{2k/(k+1)}.

In particular for at least half of prime pairs, the true joint
factorial map on prime anchors occupies ≫X^{2/3}/log^{4/3} X
different residue vectors.

For a growing number of moduli, choose k≥ceil(log_2 Q), k≤Q,
and H=min(N,floor(Q/2)). Then H(H/Q)^k≤1, and (1) gives
E|S|²≪(1+N/Q)B0. For prime anchors this is O(X); for at least
half of such k-tuples it implies at least ≫X/log² X distinct
joint residue vectors. This is within one logarithmic factor of
the number of available prime anchors. It does not improve the
lower bound on the mass at any prescribed joint residue.

## Almost injective exact joint residue maps inside the target factor band

The same proof works with any finite band of Q primes all larger
than X: only the inequality r_{n,m}≤|n−m| was used. In particular
take q in (Y,2Y] with Y=c X^C, fixed c>0 and C>1.
For the prime anchors of the preceding section, use a single
block H=N if Q≥N (true for large X). Without any Cauchy loss,
the exact collision expectation satisfies

K ≤ E_{qtuple} E(qtuple) ≤ K+K(K−1)(X/Q)^k,

where K is the prime anchor count. Since Q≫X^C/log X, the surplus
divided by K is O(X^{1−k(C−1)} (log X)^{k−1}), which tends to
zero whenever C>1+1/k. If D(qtuple) is the distinct vector count,
then K−D(qtuple)≤(E(qtuple)−K)/2, because for each fibre of
size u≥1, u(u−1)≥2(u−1). Thus for a proportion 1−o(1) of
ordered prime tuples, D=(1−o(1))K.

**Concrete target-band corollary.** For C=3/2, c=1/8, k=3,
every prime q in the band (X^{3/2}/8, X^{3/2}/4] lies in
(p,p^{3/2}] for any prime anchor p=n+1 in [X/2,X], for
all sufficiently large X. Here Q≫X^{3/2}/log X and

E_{qtuple}[E(qtuple)−K] ≪ X^{1/2} log X.

By Markov, except for O(X^{-1/4} log X) of the ordered distinct
prime triples in this band, at most O(X^{3/4}) anchors are lost
to collisions. Hence the real joint residue map is almost
injective on the prime anchors in precisely the polynomial
factor band relevant to the cofactor attack. It is still possible
that (-1,-1,-1) is absent from every such tuple, and a fortiori
this does not prove a positive abundance of semiprime witnesses.

## Scope of classical inputs and exact remaining obstruction
Garaev–Luca–Shparlinski (2004/2005), Theorem 1,
https://arxiv.org/abs/math/0403422, obtains individual character
bounds in one prime field via shifted factorial ratios. Grebennikov
et al. (2024), https://doi.org/10.4171/RMI/1422, estimate one-field
factorial ratio/product sets by polynomial images. The later
Garaev–Pardo preprint https://arxiv.org/abs/2508.12127 improves
multi-factorial representations. Hu's preprint
https://arxiv.org/abs/2608.01781 proves a one-field value-set lower
bound via incidences. These results concern individual character
sums or support of value sets, not the simultaneous prescribed
residue at varying prime anchors. The multi-modulus estimate above
uses instead exact joint character orthogonality, prime-factor size,
and a block decomposition. The use of these elementary tools is
not claimed to be novel in the general modular literature.

For q_j~X and prime anchors n+1~X, the expected mass of one exact
joint residue in a uniform model is K/prod(q_j−1), of order
X^{1−k}/log X. The available RMS bounds are vastly larger than
this main term. In particular (1)–(3) do not force even one hit
at (-1,...,-1), despite certifying a large support for joint
vectors. This is a true mean-square saving for unshifted factorials,
not a solution of #1073. The next necessary input is signed
cancellation of the character projection at -1 rather than
another support estimate.

## Verification
The exact integer audit computes falling-factorial average
collision numerators through the modular factorial values, verifies
them directly by enumerating ordered distinct prime tuples in
small cases, and checks the block bound. The audit includes
signed weights and modulus-dependent weights within the same
common envelope. Finite tests are not evidence of the missing
fixed-target lower bound.
