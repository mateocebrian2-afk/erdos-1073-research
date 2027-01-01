# A distinct-prime coverage criterion for refuting Erdős 1073

2027-01-01. Research note; **the problem remains open**. Neither the finite
certificate nor the conditional implication below settles the asymptotic problem.

## 1. Reduction without estimating prime pairs

Write A(x) for the number of composite integers m < x dividing n!+1 for
some positive integer n. For N,Q positive integers, let

* P(N,Q) = {prime p <= Q : p divides n!+1 for at least one 1 <= n <= N};
* D(N,Q) = |P(N,Q)|;
* f(p) the least such witness (defined globally for all primes by Wilson,
  with f(2)=1). This is the least-index statistic of Erdős problem 1072.
* R(N,Q) = |{f(p): p in P(N,Q)}|.

**Proposition.** A(Q^2+1) >= D(N,Q)-R(N,Q) >= D(N,Q)-N.
More generally, any finite set P of primes <= Q and *one actual factorial
witness* f(p) per label gives at least |P|-|f(P)| distinct squarefree
semiprimes <= Q^2. The witnesses need not be least or bounded by N.

Proof: partition P by the chosen witness n. In each nonempty fiber choose
the smallest prime a; for each other prime b in the fiber take ab.
Coprimality gives ab | n!+1. These products are distinct: a<b, and unique
prime factorization identifies both factors from ab; in particular each
nonrepresentative b produces a different product. There is one product
for each nonrepresentative, exactly |P|-|f(P)|. If all witnesses lie
in [1,N], then |f(P)|<=N. Q^2+1 handles the strict inequality in the
original definition. QED.

Pairing within each fiber also produces at least
(|P|-|f(P)|)/2 products whose prime factors are all mutually distinct
across products, since floor(k/2) >= (k-1)/2.
All unordered pairs within each fiber, and across rows sharing two labels,
may yield more; the proposition deliberately only uses one witness per label.

**Sufficient asymptotic target.** Fix K>1 and delta>0. If for infinitely
many unbounded integer N,

    D(N, floor(N^K)) >= N + N^delta,

then A(x) >= N^delta at x=floor(N^K)^2+1. Consequently
limsup log(1+A(x))/log x >= delta/(2K)>0, refuting the conjecture
A(x)<=x^{o(1)}. The same implication holds if the weaker-in-form
surplus D-R >= N^delta is established (no need for D>N).
For any real exponent smaller than delta/(2K), the claimed power bound
holds along those x eventually.

Compare the earlier incidence-count criterion [PIGEONHOLE.md](../PIGEONHOLE.md):
the incidence I counts repeated primes, and converting incidence surplus into
distinct products incurred a multiplicity loss of size roughly N^{2/3}.
Here the input is D (not I), so the conclusion has no multiplicity loss.
These different input statistics cannot be interchanged. The new route
requires establishing coverage of distinct labels, not just incidence.

## 2. Analytic frontier

An exact single-prime formulation is

    D(N,Q) = omega(gcd(product_{n=1}^N (n!+1), product_{p<=Q, p prime} p)),

where omega counts distinct prime factors. This follows directly by Euclid's
lemma. Thus one can target the small-prime support of a product, or the
distribution of least factorial witness f(p), rather than pair correlations.

For example, if for constants beta>alpha>0, along unbounded Q,

    #{p <= Q : f(p) <= floor(alpha Q/log Q)} >= beta Q/log Q,

then the finite proposition gives A(Q^2+1) >= (beta-alpha)Q/log Q
(up to rounding), and a limsup exponent at least 1/2. This is a purely
conditional implication; no such lower bound is proved here. Proving
f(p)=o(p) for most primes, without a rate, does not imply it.

An independent random-residue heuristic for p>N, when N/p is small,
suggests D(N,N^K) approximately N log K, ignoring lower-order behavior
and Wilson's guaranteed witnesses. This is **not** a theorem, and the
dependence among factorial residues is precisely the difficulty.
With K>e this predicts a linear surplus, which would be more than enough.
The empirically positive surplus at N=4096, K=2.5 proves nothing at
unbounded scales.

Related sources: [Erdős 1073](https://www.erdosproblems.com/1073),
[Erdős 1072](https://www.erdosproblems.com/1072),
[Hardy and Subbarao, 2002](https://www.math.ualberta.ca/~subbarao/documents/2002_Pillai.pdf),
[Lai, largest prime factor results](https://doi.org/10.1017/S0004972725100543).
Large-prime-factor statements alone do not ensure small-prime coverage;
a divisor might be much larger than the polynomial cutoff. The literature
review found no proof of the required unbounded-scale lower bound.
No priority or novelty claim is made for this elementary reduction.

## 3. Exact computation

Run `g++ -O3 -fopenmp coverage.cpp -lgmpxx -lgmp -o coverage`,
then `OMP_NUM_THREADS=8 ./coverage 4096 1073741824 > incidences.tsv`.
The program sieves every prime <=Q, builds their primorial M with balanced
multiplication, builds the full balanced product tree of n!+1, and finds
G=gcd(M, tree root). It recovers exactly the active primes via block gcds
and checks that their product equals G. Descending the factorial tree,
it intersects each child with the parent's gcd (without deleting factors
from siblings), then recovers each row's exact prime labels; each leftover
must equal one. No probabilistic primality or heuristic factoring.

For the main run: N=4096, Q=2^30, K=2.5.
54,400,028 primes were sieved, 13,282 prime blocks, primorial bit length
1,549,044,843. The gcd has bit length 77,876. We found

* 5,106 incidences (all independently rechecked by direct modular
  factorial recurrence and deterministic trial division of each distinct prime);
* 4,177 distinct prime labels: D-N=81;
* 2,604 occupied least-witness rows: D-R=1,573 distinct star products,
  including 1,211 pairwise prime-disjoint products obtainable by local pairing;
* 3,123 distinct squarefree semiprimes using all prime pairs sharing a row.
  Hence A(2^60+1)>=3123 by explicit positive witnesses alone.

Data: `incidences.tsv` (n,p), `star_witnesses.tsv` and `all_pairs.tsv`
(n,p,q,pq). The full pair collection is deduplicated by the unordered
prime pair; every pair is supported by a checked row. The largest star
product is 590667006485329663. The counts need not include admissible
products with n>N or prime factor >Q, or nonsquarefree products.
They are **lower bounds**, not exact A(x). For different N,Q see analysis.tsv.
The maximum-matching deficiency is an alternative sufficient count: by
alternating paths from unmatched labels, find a subset S of prime labels
whose complete neighbor set has size |S|-deficiency, and apply the same
proposition. It is not a stronger lower bound than arbitrary chosen
witness assignment: each occupied assigned row supplies one distinct
matched label, so R<=maximum matching size. It is recorded only as an
independent diagnostic, not as the main target.

Small independent completeness test: run `./coverage 512 1048576 >
check_small.tsv`, then `python check_small.py`. The independent
direct sieve + modular recurrence agrees exactly with both the small
product-tree result and the restriction of the full scan: 611 incidences.

The direct verification of positive certificates does not depend on the
completeness claim. All finite observations are computational, not proof
of infinitely many N with a power surplus.

## 4. Formalization

`Coverage1073.lean` proves the finite combinatorial-arithmetic implication
for arbitrary finite sets of prime labels, one actual factorial witness per
label, and the squarefree factorization and numerical bound of each product.
The analytic asymptotic condition is not assumed to be established.

Both `DistinctCoverage1073.coverageSurplus` and
`DistinctCoverage1073.coverageBound` compiled with Lean 4.24.0 and
mathlib v4.24.0 (f897ebcf72cd16f89ab4577d0c826cd14afaafc7).
Their complete axiom reports are [propext, Classical.choice, Quot.sound];
no sorryAx. The second theorem formally derives the N-index bound.
See lean_check.log.
