# Elementary gcd dominance in short factorial blocks

Erdős #1073 — follow-up to PR #51. An unexpectedly direct
argument using common divisors strengthens the preceding
local independence theorem, and quantifies the necessary
abundance of very large prime factors if the conjecture
is true. No positive counting exponent is proved.

## 1. Common divisors and valuation dominance

Write M_n=n!+1 and R_n=M_n/n!. For n<m≤N,

    gcd(M_n,M_m) | ((n+1)(n+2)...m − 1),

because C M_n−M_m=C−1 for C=m!/n!.
In particular

    log gcd(M_n,M_m) ≤ (m−n) log N.                    (1)

This elementary fact has long been used for shifted factorials.
The application below is a different proof of local independence,
not a novelty claim about (1).

Let I={N-H+1,...,N}. For any n∈I,

    Σ_{m∈I, m≠n} log gcd(M_n,M_m)
        ≤ (H(H−1)/2) log N.                           (2)

Indeed the sum of distances is a(a+1)/2+b(b+1)/2 for
a+b=H−1 and is at most H(H−1)/2.

A simple valuation principle will be useful. For nonnegative
numbers a, b_i, w, if a≤Σ b_i+w then
a≤Σ min(a,b_i)+w: if some b_i≥a that term suffices,
and otherwise the sum of minima equals the original sum.

## 2. Stronger local independence without Taylor expansion

**Theorem.** For every fixed 0<c<sqrt(2), all sufficiently
large N and 1≤H≤c sqrt(N), the rationals
R_n for n∈I are multiplicatively independent.

Stronger statement: for each n there is a prime ℓ_n|M_n
such that

    v_{ℓ_n}(M_n) > Σ_{m∈I, m≠n} |v_{ℓ_n}(R_m)|.        (3)

Proof. Every prime p|M_n has p>n≥N−H+1>N/2.
We have v_p(R_n)=v_p(M_n)>0. Since gcd(M_m,m!)=1,
|v_p(R_m)|=v_p(M_m)+v_p(m!). And any contribution from
v_p(m!) is at most 1, occurs only if p≤m, and therefore
only from primes in (N−H,N].

If (3) fails for every p|M_n, apply the valuation principle
with a=v_p(M_n), b_m=v_p(M_m), w=Σ_{m≠n}v_p(m!).
Multiplying the resulting inequalities by log p and summing
over p|M_n, we obtain

    log M_n ≤ Σ_{m≠n} log gcd(M_n,M_m)
            + H Σ_{N−H<p≤N} log p.                   (4)

For H≤c sqrt(N), the denominator-prime contribution is
o(N log N). This uses only the elementary uniform sparsity
of primes in growing intervals: for each fixed product of
small primes P, sufficiently large primes avoid its multiples,
so the proportion in any interval of length W tends uniformly
to at most φ(P)/P. Let P grow using Euler's divergence
result. Applying this to the interval of length
floor(c sqrt(N))+1 gives o(sqrt(N)) prime candidates.
Then multiply by H and log N.

By Stirling, log M_n=(1+o(1))N log N uniformly in this block.
But (2) and (4) imply
log M_n≤(c²/2+o(1))N log N, contradiction when c<sqrt(2).
This proves (3) for every n.

The dominant primes ℓ_n are pairwise distinct, because one
coordinate cannot strictly dominate the sum of absolute
values of the other entries at two distinct positions.
If a multiplicative relation ∏R_n^e_n=1 exists with a
nonzero coefficient, choose n maximizing |e_n|. Its dominant
coordinate (3) violates the triangle inequality for the
valuation of the relation:

    |e_n| v_{ℓ_n}(M_n)
        ≤ Σ_{m≠n}|e_m| |v_{ℓ_n}(R_m)|
        ≤ |e_n| Σ_{m≠n}|v_{ℓ_n}(R_m)|,

strictly smaller than the left by (3). Contradiction.

This enlarges the guaranteed asymptotic block range of
PR #51 (H≤sqrt(N)/8) to any fixed constant below
sqrt(2) times sqrt(N), without logarithmic truncation.

## 3. Large-prime dominance under a polynomial cutoff

Fix K>1, Y=N^K. For all n∈I, write
M_n=a_n C_n where a_n is its full prime-power part on
primes ≤Y, so C_n contains only primes >Y.

Call a row *good* if a_n≤Y. For each such n, uniformly
in the same block range, log C_n≥log M_n−K log N
=(1+o(1))N log N.

**Theorem.** Each good n has a prime p_n>Y with

    v_{p_n}(C_n) > Σ_{m∈I, m≠n} v_{p_n}(C_m).           (5)

Proof: If (5) fails for all p|C_n, the valuation
principle with w=0 gives

    log C_n ≤ Σ_{m≠n} log gcd(C_n,C_m)
            ≤ (H(H−1)/2) log N,

by (1)–(2), impossible. Distinct good rows give distinct
dominant primes (5). In particular all these cofactor
vectors are independent, with dominance even against
cofactors of the bad rows. No assumption on how many
large prime factors they contain is made.

This strengthens the cutoff-conditioned local rank
consequence in PR #51 at the square-root scale.

There is a stronger logarithmic form. For a good row n define its
excess cofactor E_n by giving each p the nonnegative exponent

    max(v_p(C_n) − Σ_{m≠n} v_p(C_m), 0).

Then the E_n are pairwise coprime and supported on primes >Y.
The elementary inequality min(a,Σb_i)≤Σ min(a,b_i) gives

    log E_n ≥ log C_n − Σ_{m≠n} log gcd(C_n,C_m)
            ≥ (1−c²/2+o(1))N log N.

Thus the dominant label is not just one isolated valuation:
on each good row an entire disjoint excess cofactor must have
nearly factorial-scale logarithmic height (for fixed c<sqrt(2)).
This makes especially clear why the existence of many large
independent labels is compatible with ordinary product heights.

## 4. An unconditional local dichotomy

Let B be the number of bad rows a_n>Y. Each has at least
two prime factors ≤Y, counted with multiplicity, hence has
a composite divisor u≤Y² (if only one such factor, the full
small part would be at most Y).

For any such u, select a prime divisor p. In I, witnesses
for p|n!+1 have p>n≥N−H+1>H. Order the witness indices.
For a gap d≤D between consecutive witnesses the earlier
index is a root of the nonzero degree-d polynomial
prod_{j=1}^d(X+j)−1 over F_p. There are at most d different
earlier witnesses of gap d, since H<p. The number of gaps
larger than D is at most H/D. So a fixed u has at most

    R(H,D) = 1+H/D+D(D+1)/2

witnesses in I. With D=ceil(H^(1/3)), R=O(H^(2/3)).
Union over the possible composite divisors gives
B≤R(H,D) A(Y²+1).

By the preceding theorem, D_{>Y}(I), the number of
distinct prime factors >Y in the entire block, is at least
H−B. Thus for every such block, unconditionally,

    D_{>N^K}(I) + R(H,D) A(N^(2K)+1) ≥ H.                (6)

Consequences:

* Under A(x)=x^o(1), for H asymptotic to c sqrt(N) with
  0<c<sqrt(2), B=N^o(1) H^(2/3)=o(H).
  Hence every such block has (1−o(1))H mutually distinct
  enormous prime coordinates, each dominating all other
  rows' valuations. This is a stronger necessary
  condition than the proportional lower bound in PR #51.

* If for some fixed K>1, δ>0 and infinitely many such
  blocks one could show D_{>N^K}(I)≤(1−δ)H, (6) would imply
  A(N^(2K)+1)≫ H^(1/3)≫N^(1/6), giving a positive exponent
  1/(12K) relative to x. This is only a sufficient
  condition; no such upper bound is established.

Why this does NOT refute #1073: huge prime labels without
extra constraints are compatible with the elementary gcd
separation. In fact (5) naturally demands almost disjoint
large-factor support in good short blocks. Height alone and
known lower bounds for large prime factors do not conflict
with this. To force a polynomial-size prime surplus still
requires additional arithmetic controlling medium-sized
prime divisors. We should not infer a contradiction merely
from the existence of many enormous primes.

## Verification

The Lean file verifies the generic common-divisor
identity and its factorial application, the capped
valuation inequality, the strict row-dominance obstruction to
a nonzero linear relation, distinctness of two dominant
coordinates, and the distance quadratic bound.

The factorial-height asymptotics, elementary uniform
prime sparsity, prime valuation/log argument, and gap counting
are written number-theoretic proofs, not fully Lean-formalized.
The exact audit checks 2370 pairwise gcd divisibilities,
100 direct ratio dominance size bounds and 400 cofactor
dominance size bounds for K=2,3,5,10 at small blocks.
No finite sample is used as proof. No novelty or
human-review claim, and no global solution.
