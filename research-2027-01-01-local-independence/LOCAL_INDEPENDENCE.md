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

## 5. Formalization and verification scope

Lean verifies the elementary factorial-denominator
divisibility and factorial-ratio bound, the Bernoulli-type
power-loss inequality, the tail-exponent inequality,
the integer truncation step, the cardinality-exponent
rearrangement, and the rank height inequality.
The analytic logarithm/tail argument, Cramer's-rule rank
argument, Hall matching and Mertens estimates are written
mathematical proofs, not fully Lean-formalized.

The exact integer audit checks 192 truncated-tail numerator
inequalities, 1110 denominator divisibilities, 96 dominance
inequalities and 39 rank-height instances. No finite data are
used as proof of the general assertion. No human peer review
or novelty relative to the entire literature is claimed.
