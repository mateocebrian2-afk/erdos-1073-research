# Local multiplicative independence at growing coefficient height

Erdős #1073 — follow-up to PR #50, returning to the distinct
prime-label criterion of PR #21. Inspired by Convariance,
*Distinct prime divisors of polynomially shifted factorials*,
[December 2026 preprint](https://hexagonmath.org/pdf/2612.01395v1).
That preprint uses a global phase and a Taylor truncation with
denominator (kn)! to get an almost-full matching above N.
We instead work inside a single short block and use a common
factorial-power denominator. This gives a new quantitative
local result **without deleted indices or a phase selection**.
It does not bound the factors above by a fixed power of N.

## 1. Uniform local bounded-height independence

For N≥256 and integers H,J with H≥1, J≥2, 16 J H≤N, let

    I={N-H+1,...,N}, R_n=(n!+1)/n!.

**Theorem.** For integer coefficients e_n with
|e_n|≤N^(J−1), a relation prod_{n∈I} R_n^e_n=1 implies
all e_n=0. In particular J may grow with N and H.

Proof. Take real logarithms of the positive rationals.
For j=J−1,J put

    S_j = Σ_{n∈I} e_n Σ_{k=1}^j (−1)^(k+1)/(k(n!)^k),
    D_j = j! (N!)^j.

Each denominator k(n!)^k divides D_j since k|j! and
(n!)^k|(N!)^j. Hence D_j S_j is integral. By the relation
S_j equals minus the omitted, absolutely convergent logarithm
tail. As n!≥2, the geometric bound for the tail gives

    |D_j S_j| ≤ 2H N^(J−1) j! (N!)^j / ((N−H)!)^(j+1)
              ≤ 2H N^(J−1+j+jH) / (N−H)!.

We have JH≤N/16 and J≤N/16, so the numerator is at most
2 N^(3N/16). Since H≤N/32, the last floor(N/2) factors
of (N−H)! are each at least sqrt(N) for N≥256.
Consequently (N−H)!≥N^(N/4−1/2), and
|D_j S_j|≤2 N^(−N/16+1/2)<1. Both integer partial sums
must vanish.

Subtracting S_{J−1} from S_J isolates exactly one order:

    Σ_{n∈I} e_n/(n!)^J = 0.

If r is the smallest nonzero index, divide by (r!)^(−J).
The sum of absolute values of all later terms is at most

    N^(J−1) Σ_{d≥1} (N−H)^(−J d)
      = N^(J−1)/((N−H)^J−1) < 1.

Indeed Bernoulli gives (N−H)^J≥(1−JH/N)N^J≥(15/16)N^J.
The first coefficient has modulus at least 1, contradiction.

The use of (N!)^j rather than (jN)! is the crucial economy:
inside a narrow block, it permits the isolation of two
consecutive Taylor truncations even when J grows, and there
are no level-separation phase losses.

## 2. Full multiplicative independence in square-root blocks

**Corollary.** For N≥256 and 64H²≤N, the entire set
{R_n:n∈I} is multiplicatively independent, with no restriction
on the height of the relation.

Take J=floor(N/(16H))≥4H. The prime-valuation matrix of
the R_n has finitely many integer rows and H columns,
and every entry has absolute value <N² (the numerator
and denominator are ≤N!+1). If its column rank r<H,
choose r independent columns, an additional dependent
column, and an invertible r×r minor of the independent
columns. Cramer's rule gives an integral nonzero relation
supported on these r+1 columns with absolute coefficients
at most r! (N²)^r≤N^(3r). The rank-zero case has a relation
of height 1. Since 3r≤3(H−1)≤J−1, this contradicts the theorem.
Hence the valuation columns have full rank, which is exactly
multiplicative independence.

This is an unconditional theorem about every such short block,
not a statistical assertion or finite factorial factorization.

## 3. Quantitative local prime-label supply

Let D(I)=number of distinct prime divisors of
prod_{N−H<j≤N} j, and for S⊆I, s=|S|≥1,
let D_{>N}(S) count distinct primes >N dividing any n!+1,
n∈S. Then

    (J+3)(D(I)+D_{>N}(S)) ≥ (J−1)(s−1)−2.                (1)

Proof. Set T=N^(J−1). All (T+1)^s products
prod_{n∈S} R_n^c_n, c_n∈{0,...,T}, are distinct by the theorem.
Choose the largest fiber with a fixed sum ∑c_n; there are at
most sT+1 possible sums, so its cardinality is at least
T^(s−1)/(2s)≥N^((J−1)(s−1)−2).

Multiply every product in this fiber by the same
((N−H)!)^(sum c_n). Each new denominator is supported on
prime divisors of the short interval product, and so is
every numerator prime ≤N: if p≤N divides n!+1 then p>n,
hence p is among the interval integers. All other numerator
prime labels belong to D_{>N}(S).

Each varying valuation coordinate has at most
2sT(2N log_2 N+1)+1≤N^(J+3) possible values,
by the elementary numerator/denominator height upper bounds.
The product of these coordinate capacities proves (1).

In particular for all S simultaneously,

    s−D_{>N}(S) ≤ D(I)+1+4s/(J+3).

Adjoin ceil(D(I)+1+4H/(J+3)) universal dummy labels to
apply Hall's theorem. A matching to distinct primes >N
then covers all but that many rows of I, with no deletions
selected in advance. In the full-rank range of §2 the
stronger deficiency D(I)+1 holds by dimension of the
sum-zero exponent subspace.

For consecutive blocks of H=floor(X/(log X)^2) covering
(X,2X], choose J=floor(N/(16H)), N the individual
right endpoint. Then 4H/(J+3)=O(H/log²X). Summed over the
blocks, the denominator support costs at most

    O(X/log X) + X Σ_{H<p≤2X} 1/p + O(π(2X))
      = O(X loglog X/log X)

by Mertens' estimate for the reciprocal-prime sum (the
incomplete last block can be discarded). Thus the separate
blockwise matchings cover all but O(X loglog X/log X) rows.
This is LOCAL: the same prime may be used in different
blocks. The earlier global asymptotic matching is not
replaced by a claimed quantitative global one.

## 4. What this does and does not establish about a cutoff

With Y>N, decompose
D_{>N}(S)=D_{(N,Y]}(S)+D_{>Y}(S). Equation (1) now gives
an explicit lower bound for polynomial-scale labels, but
only after subtracting the distinct-prime count D_{>Y}(S).
The available product height yields merely

    D_{>Y}(S) ≤ s log(N!+1) / log Y.

For Y=N^K with fixed K this upper bound is O(sN/K),
far larger than s. Thus even full local multiplicative
independence cannot remove the huge prime labels by this
height argument. One abstract comparison matrix can have
one independent valuation column for each row, each at a
different prime >N^K, with valuation one. It has full rank
and bounded valuation size; it satisfies the relevant
cardinality constraints. It is not a model of the actual
factorial identities, but shows why rank/height alone
cannot force the desired polynomial cutoff.

The PR #21 target remains unproved: >N+N^δ distinct prime
labels ≤N^K among n!+1, n≤N. If established for fixed
K,δ>0 on unbounded scales, assign each prime one witness
and use the pigeonhole principle to get at least N^δ
distinct squarefree semiprimes below N^(2K)+1.
The concrete missing input is a bound on the contribution
of very large prime labels, or some separate mechanism
that forces enough labels in the polynomial band.
The local theorem supplies an improved independence tool,
not a proof of that input or of Erdős #1073.

## 4a. New cutoff-conditioned cofactor independence

There is nevertheless a useful strengthening in exactly the
direction of the cutoff problem. Fix K>0, Y=N^K, and assume
for a subset S={n_1<...<n_s} of I, s≥2, that

    n_i!+1 = a_i c_i,

where a_i is the full prime-power part supported on primes
≤Y, and a_i≤N^K (so all prime factors of c_i exceed Y).
Set T=floor(N/(64(1+2K)H)) and assume T≥1.
For any exponent vector d=(d_1,...,d_{s−1}) with |d_i|≤T,

    prod_{i=1}^{s−1} (c_i/c_{i+1})^d_i=1

implies d=0. Thus the adjacent cofactor ratios inherit a
bounded-height independence even after all polynomial-size
prime factors have been deleted, under the stated small-part
hypothesis.

Proof. Expand the relation to ∏c_i^e_i=1 where
e_1=d_1, e_i=d_i−d_{i−1}, e_s=−d_{s−1}. In particular
∑e_i=0 and |e_i|≤2T. With R_n=(n!+1)/n!, this implies

    ∏ R_{n_i}^e_i = (∏ a_i^e_i)/(∏ (n_i!)^e_i).

The factorial part telescopes as
∏(n_i!/n_{i+1}!)^d_i: the intervals between successive
n_i are disjoint, of total length at most H.
Its reduced numerator and denominator are each at most
N^(TH). The small-part products cost at most N^(2KTH).
Therefore the right side is a positive rational whose
reduced denominator ≤N^((1+2K)TH)≤N^(N/64).

On the other hand,
|log ∏ R_{n_i}^e_i|≤2TH/(N−H)!<1/2. Hence its distance
from 1 is at most 4TH/(N−H)!, strictly below N^(−N/64)
by the factorial lower bound in §1 (N≥256).
A rational of denominator ≤N^(N/64) at that distance
must be 1. The local independence theorem applies since
2T≤N^(J−1), so e_i=0 and hence d_i=0.

Consequently, regarding the c_i as vectors of prime
valuations, all (T+1)^(s−1) products of adjacent ratios with
exponents between 0 and T are distinct. For each prime
p>Y the absolute value of a corresponding valuation is
at most 2sT (N log N+log 2)/(K log N)=O_K(N²).
Thus the number of distinct primes above Y in these
cofactors is at least

    D_{>Y}(S) ≥ (s−1) log(T+1) / (2 log N+O_K(1)).      (2)

In particular with H=floor(N^α), 0<α<1 fixed,
and s=(1−o(1))H, this yields
D_{>Y}(S)≥((1−α)/2−o(1))H.

We can make (2) a necessary local consequence of a
hypothetical affirmative answer to Erdős #1073.
If some n!+1 has at least two prime factors ≤Y counted
with multiplicity, then it has a composite divisor
u≤Y². For each such u select a prime divisor p of u.
Since p>n for its witnesses, p>N−H>H. To count its
witnesses in I, order them and let D=ceil(H^(1/3)).
There are O(H/D) consecutive gaps >D. For any smaller
gap d, the earlier witness n is a root of the nonzero
degree-d polynomial prod_{j=1}^d(n+j)−1 over F_p.
Because H<p there are at most d such earlier witnesses.
Summing gives O(H^(2/3)) witnesses per composite u,
uniformly without a primality assumption on n+1.

If A(x)=x^o(1), the number of rows with two small
prime factors is therefore
O(H^(2/3) A(Y²+1))=o(H) for H=floor(N^α).
On all remaining rows the full small-prime part a_i
is at most Y. Equation (2) applies with s=(1−o(1))H,
giving the conditional conclusion:

> If the #1073 conjecture is true, for every fixed K>0
> and 0<α<1, every sufficiently large block ending at N of
> length floor(N^α) has at least ((1−α)/2−o(1)) floor(N^α)
> distinct prime divisors >N^K of its factorial-plus-one values.

(The block length condition of §1 is met by
J=floor(N/(16H)) for large N.) This is stronger than
merely forcing one huge factor in almost every row:
the enormous cofactor primes must provide a linear
number of distinct labels locally. It is not a
contradiction to any known large-factor theorem; no
upper bound on these enormous labels is available.
It sharpens the precise cutoff obstruction, rather than
assuming that multiplicative independence forces small primes.

## 5. Formalization and verification scope

Lean verifies the elementary factorial-denominator
divisibility and factorial-ratio bound, the Bernoulli-type
power-loss inequality, the tail-exponent inequality,
the integer truncation step, the cardinality-exponent
rearrangement, and the rank height inequality.
The analytic logarithm/tail argument, Cramer's-rule rank
argument, Hall matching, Mertens estimates and cutoff-conditioned
cofactor sparsity/independence deduction are written
mathematical proofs, not fully Lean-formalized.

The exact integer audit checks 192 truncated-tail numerator
inequalities, 1110 denominator divisibilities, 96 dominance
inequalities and 39 rank-height instances. No finite data are
used as proof of the general assertion. No human peer review
or novelty relative to the entire literature is claimed.
