# Direct polynomial-cutoff Wilson cofactor counts

1 January 2027. Partial research. We return to actual zero residues
of factorials rather than tightening a symmetric multiplier variance
bound. Erdős [#1073](https://www.erdosproblems.com/1073) remains open.

## 1. Why the previous multiplier hurdle is not an independent target

In the [PR #24 high-band note](../research-2027-01-01-high-band/HIGH_BAND_CANCELLATION_1073.md),
write J for the actual sparse-anchor hit count, M=N^(1/200), and H
for the multiplier range. The sufficient sign test gives J>=M/2.
Conversely, if J>=2M, its own mean-square estimate puts all but
o(H N^(-1/1000)) multipliers within M/2 of J. The proportion of
permitted integers is at least

    1 - sum_{N^(5/2)<q<=N^3, q prime} 1/q
      = 1 - log(6/5) + o(1) > 0,

by the union bound and Mertens. Thus on a positive proportion of b
the proposed margin occurs, far more than the required H N^(-1/1000).
The two tests are equivalent up to constants. Improving the already
small symmetric exception set does not lower-bound J. In the sparse
choice floor(N^0.008), there is only one anchor until N reaches
2^125; experiments with 32 anchors do not validate that asymptotic
choice.

So we prioritize the direct factorial divisibility count. We also
broaden it beyond the high-band restriction, which would require
factors >N^(5/2) for indices near N. This restriction is not necessary
for a refutation, even inside the Wilson-associated subproblem.

## 2. A rigorous direct target and a consequence of the conjecture

For a prime p, write

    W(p) = ((p-1)!+1)/p.

Wilson's theorem gives the integer quotient. If q is prime and
q|W(p), then pq | (p-1)!+1, and q>=p: if q<p, it divides
(p-1)!, and cannot also divide (p-1)!+1. The equality q=p is
the Wilson-prime square case.

For a real K>1 define

    M_K(N) = #{(p,q): p,q prime, p<=N, p<=q<=p^K, q|W(p)};
    B_K(N) = #{p<=N prime : there exists such q}.

The sorted prime pair (p,q) is uniquely recoverable from pq,
including squares. Thus **without any multiplicity or variance loss**,

    A(N^(K+1)+1) >= M_K(N) >= B_K(N).                     (1)

For rational K=a/b>1 we check q^b<=p^a exactly, so the numerical
bound is (pq)^b<=N^(a+b). In particular, with K=3/2, just

    M_(3/2)(N) >= N^(1/400)

on an unbounded sequence suffices for limsup log(1+A(x))/log x
>= 1/1000, refuting the question. A positive fixed exponent in
B_(3/2) would be just as decisive. With K=2, positive relative
density of qualifying Wilson primes would give exponent 1/3;
far less than positive density is needed.

The contrapositive is informative: if the positive conjecture holds,
then for **each fixed K**, both M_K(N) and B_K(N) are N^{o(1)}.
Almost every prime p (apart from a subpolynomial count) then has
a Wilson quotient with no prime factor <=p^K. For p>3 the quotient
is >1. Thus the least prime factor must exceed every fixed power
of p in relative density. This is the actual roughness obstruction,
not a statement about multiplier signs.

Let C(x) count only the admissible Wilson-associated semiprimes
p*q<x with p<=q and q|W(p). For this subproblem (not necessarily
all of #1073), subpolynomial growth of C is equivalent to
M_K(N)=N^{o(1)} for every fixed K>1. One direction is (1) with
C in place of A. For the other, fix 0<eps<1/2. For p<=x^eps
there are fewer than p distinct primes q dividing W(p): their
product divides W(p)<p^p and each q>=p. Thus these pairs number
O(x^(2eps)). For x^eps<p<=sqrt(x) and pq<x one has
q < p^(1/eps-1); they are included in M_K(floor(sqrt(x))) for
any fixed integer K>=1/eps. Take eps arbitrarily small. This
equivalence does not exclude other possible refutation routes.

WilsonDirect1073.lean proves Wilson's quotient identity from mathlib,
the smallest-factor inequality, sorted prime-pair uniqueness including
squares, and both the integral and rational exponent bounds for a finite
set of incidences. Lean/mathlib v4.24.0: the printed axioms are only
propext, Classical.choice, Quot.sound. No sorryAx.

Related published [Lai largest-factor paper](https://doi.org/10.1017/S0004972725100543)
proves a lower bound on the greatest prime factor. The unrefereed
[Convariance preprint](https://hexagonmath.org/pdf/2612.01395v1)
claims an almost-complete assignment of distinct primes above N,
without an upper bound on the assigned primes. Neither provides an
upper polynomial cutoff for the least additional factor of W(p).
We do not rely on the preprint's correctness to derive (1).
The desired upper cutoff on a second factor, not just existence of a
large factor, remains the hard arithmetic step.

## 3. Two exact complete Wilson-quotient searches

The exact program wilson_scan.cpp sieves all primes <=Q, builds their
primorial by balanced product trees, streams the factorials for every
prime anchor p<=N, and divides (p-1)!+1 by p **exactly** before building
the quotient product tree. The gcd with the primorial gets all distinct
q<=Q in the quotient product. Block gcds recover the labels and verify
their product equals the gcd. Descending the quotient tree by child gcd
recovers every p,q; every residual is asserted to be 1. Unlike checking
(p-1)!+1 itself, this quotient method correctly counts q=p only when
the square really divides. No trial factorization completeness assumption
or probabilistic primality test is used.

Run:

    g++ -O3 -fopenmp wilson_scan.cpp -lgmpxx -lgmp -o wilson_scan
    OMP_NUM_THREADS=8 ./wilson_scan 16384 268435456 >wilson_hits.tsv 2>wilson_scan.log
    OMP_NUM_THREADS=8 ./wilson_scan 32768 5931641 >wilson_near_hits.tsv 2>wilson_near_scan.log

Both runs completed. The first is complete through q<=2^28,
covering every q<=p² for p<=16384. It sieved 14,630,843 primes
and enumerated 1,626 quotient incidences, 1,602 distinct quotient
prime labels. All 1,626 products p*q were independently checked
by direct modular factorial multiplication mod p*q and deterministic
trial division of both factors. The exact restriction to p<=4096
and q>p matches the earlier complete rectangle, with 572 incidences.
The squares in the full scan are exactly p=5,13,563.

The second search is complete through q<=5,931,641=floor(32768^(3/2)),
covering every q<=p^(3/2) for p<=32768. It sieved 408,493 primes and
enumerated 1,890 quotient incidences, 1,854 different additional labels.
Every incidence was independently checked by the same direct procedure.
Its restriction to p<=16384 agrees exactly with the restriction of the
first complete search: 1,184 incidences. This is not a p²-complete scan
for p>16384.

A separate small complete check at N=512,Q=262144 uses a direct prime
sieve and modular factorial recurrence for every q and every n<q up to
511, with the Wilson squares tested modulo p² separately. The direct
search and both product-tree restrictions agree exactly on 80 incidences.

## 4. Direct finite counts at normalized cutoffs

Numbers in B count distinct anchor primes p, numbers in M count
all distinct p,q semiprime pairs satisfying the indicated normalized
cutoff. The first two columns of the following table use both
completed searches when available.

| prime p range | number of primes | B_(3/2) | M_(3/2) | B_2 | M_2 |
|---|---:|---:|---:|---:|---:|
| (2048,4096] | 255 | 78 | 95 | 129 | 173 |
| (4096,8192] | 464 | 154 | 196 | 241 | 342 |
| (8192,16384] | 872 | 304 | 377 | 443 | 622 |
| (16384,32768] | 1612 | 524 | 655 | not scanned completely | not scanned completely |

Cumulative p<=16384: 1,900 prime anchors, B_2=958, M_2=1,348.
Cumulative p<=32768: 3,512 prime anchors, B_(3/2)=1,158,
M_(3/2)=1,452. At the top dyadic band, 315/1612 anchors even
have q<=p^(5/4), and 271/1612 have q<=p^(6/5). All cutoffs
were compared by integer powers, not floating-point approximations.
Among the 655 top-band p^(3/2) pairs, 111 have q<=2p and 544
have q>2p. Thus the broad moderate-factor interval provides many
more exact hits than restricting to a prime q very near p.

The p² qualifying fractions in the two largest completed p² bands
are 0.519397 and 0.508028; the last three p^(3/2) fractions
are 0.331897, 0.348624, 0.325062. These are compatible with a
heuristic independent-residue mean log K and approximate hit fraction
1-1/K, but are **not** asymptotic estimates. In particular these
finite counts do not exclude an arbitrarily distant change in behavior.

## 5. Verified union and continuous *finite* power bound

Combining all positive products from the earlier
[3,386-member union](../research-2027-01-01-anchors/union_pairs.tsv)
with the two Wilson searches gives 5,146 distinct witnessed
semiprimes (including the three squares), 1,760 extra relative to
that union. This is a union of lower certificates, not a complete
count of A(x). Exact integer exponent comparisons at every
product endpoint and at both interval endpoints verify

    A(x) >= x^(1/5)  for every real 2^42 <= x <= 2^61;
    A(x) >= x^(5/27) for every real 2^42 <= x <= 2^66.

Strict inequalities in the definition of A are respected by
bisect_left at each endpoint. Between endpoints, the count is
constant up to the next endpoint inclusive, so the right endpoint
dominates the power function there. The bound is finite; it does
not prove A(x)>=x^delta on any unbounded sequence.

Full outputs: wilson_hits.tsv and wilson_near_hits.tsv (p,q,pq);
normalized cutoff tables wilson_p2.tsv and wilson_near_p15.tsv
(p,least detected factor under the cutoff or 0,count); union
wilson_combined.tsv (n,p,q,pq). All logs, checking programs and
SHA256SUMS are included. Reproduce the analysis by pointing
analyze_wilson.py at the previous complete incidence dataset and
previous union from the linked folders, then analyze_near.py.
No novelty or human peer-review claim is made.
