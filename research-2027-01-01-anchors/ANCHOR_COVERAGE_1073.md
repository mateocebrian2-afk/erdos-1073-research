# Weighted low-prime anchors and a one-point upper-band target

1 January 2027. Partial research. The objective remains an unconditional
refutation of [Erdős #1073](https://www.erdosproblems.com/1073).
No claim is made that the unbounded asymptotic incidence lower bound has
been proved. The completed cubic experiment is reported separately in
the [pinned verified results](../research-2027-01-01-triples/cubic-results/CUBIC_RESULTS.md).

## 1. Fix the low labels before examining the upper interval

Let N be a positive index cutoff, Y<Q two prime cutoffs,
P the set of primes p<=Y which divide at least one n!+1 with 1<=n<=N.
Assign every p in P one actual witness f(p) before testing any q>Y.
For example choose f(p)=p-1 if p<=N+1 (Wilson); otherwise the earliest
witness. This rule uses only the low-band scan. Define

    a(n) = #{p in P : f(p)=n},
    h(n) = #{prime q in (Y,Q] : q | n!+1},
    J = sum_{n<=N} a(n) h(n).

**Theorem.** A(YQ+1) >= J.

For every p in P and q in the high band dividing f(p)!+1,
take the product p*q. The factors are coprime, so the product divides
f(p)!+1. It is squarefree composite and at most YQ. The smaller
factor p uniquely determines the low label and its assigned row, and
the larger factor q determines the other label. Thus every incidence
counted by J gives a different integer. The number of these pairs is
exactly sum_p h(f(p))=J. Repetitions of high labels between rows do not
cost anything; neither does assigning several different low anchors
to the same row. The theorem needs no short-gap control or multiplicity
estimate for the high labels.

This includes Wilson-only anchors as the special case Y=N+1
and f(p)=p-1. It extends that familiar case to all known low-band
labels, including at rows where n+1 is composite. A row-based matching
(first choose distinct anchors at distinct rows) is also feasible but
unnecessarily restrictive: the argument only needs one chosen row per
low label, not one low label per row.

If optimizing after the full data has been obtained, the maximum
within this one-row-per-anchor method is simply

    J_opt = sum_{p in P} max_{n : p | n!+1, 1<=n<=N} h(n).

The choices are independent for different p. The fixed, low-band-only
rule is more appropriate for an analytic first-moment target. It is
not an assertion that the two bands are statistically independent.
Both counts are lower bounds; enumerating every cross-band pair
supported by any row can give a larger count still.

The theorem `AnchorCoverage1073.anchoredWeightedCount` proves
the finite cardinality and numerical bound in Lean: a finset of
low labels, a chosen witness function, and a finset of high labels at
each index generate exactly the sum of the corresponding high-set
cardinalities in distinct admissible squarefree products. Lean
4.24.0 / mathlib v4.24.0 compiled it; axiom report:
propext, Classical.choice, Quot.sound. No sorryAx.

## 2. A concrete analytic target with asymmetric cutoff

Set Y=floor(N^(3/2)), Q=N^3. There are at least pi(N+1) anchors
for large N, by Wilson. (These primes occur in the low-band data and
the fixed rule preserves their Wilson row.) Put D_L=|P|=sum a(n).
The required quantity is now
the weighted first moment of high prime divisibilities on the fixed
low-anchor rows. Just

    J(N) >= N^(1/200)

on infinitely many unbounded N would give limsup
log(1+A(x))/log x >= 1/900, since YQ+1<=N^(9/2)+1.
This reaches the positive exponent 0.001 goal with room to spare.
There is no need to prove D(N,N^3)>N first or to control high-label
pair correlations. Proving the indicated first moment, however,
still requires an arithmetic lower bound about the fixed anchor rows.

An exact Fourier formulation makes the one-sided requirement explicit.
Write e_q(t)=exp(2*pi*i*t/q) and F_n=n!+1. Prime orthogonality gives

    J(N) = D_L sum_{Y<q<=Q, q prime} (1/q) + E(N),
    E(N) = sum_{Y<q<=Q, q prime} (1/q)
           sum_{h=1}^{q-1} sum_{n<=N} a(n) e_q(h F_n).

The expression E is real by conjugate symmetry.
By the prime reciprocal sum asymptotic, the first term is
D_L (log 2 + o(1)), at least of order N/log N.
It suffices to establish the **one-sided** margin

    E(N) >= -D_L sum_{Y<q<=Q, q prime} (1/q) + N^(1/200)

on an unbounded sequence. A uniform positive fractional saving from
full negative cancellation would be much stronger than necessary.
Orthogonality and Mertens' estimate supply only the main term;
they do not bound E from below beyond nonnegativity of J.
Known factorial value-set cardinality, large-factor results and
averaging over arbitrary multipliers do not establish this particular
one-sided bound at the fixed factorial target -1.

This is why the calculation below is a target-selection experiment
rather than the last step of a proof. Refuting the conjecture requires
a real estimate for E, or some different unconditional incidence
mechanism; a model of independent factorial residues cannot be
substituted for it.

## 3. Exact cubic-scale measurements

The two inputs are the [complete earlier rectangle](../research-2027-01-01-coverage/incidences.tsv)
(n<=4096,p<=2^30) and the [completed cubic rectangle](../research-2027-01-01-triples/cubic-results/cubic_incidences.tsv)
(n<=2048,p<=2^33). Their verified SHA256s are recorded in the source
folders. Combining them gives 5,272 distinct positive incidences,
4,343 distinct labels. `anchors.py` independently tests every label
by trial division and every incidence by direct modular factorials.

The following exact cubic scans use the **same fixed low-label rule**
(Wilson where available, otherwise earliest witness), Y=floor(N^(3/2)).

| N | full D(N,N³) | D−N | low anchors D_L | fixed weighted J | optimized J |
|---:|---:|---:|---:|---:|---:|
| 64 | 66 | 2 | 37 | 13 | 20 |
| 128 | 143 | 15 | 68 | 35 | 44 |
| 256 | 309 | 53 | 141 | 93 | 117 |
| 512 | 621 | 109 | 264 | 176 | 237 |
| 1024 | 1244 | 220 | 528 | 373 | 466 |
| 2048 | 2463 | 415 | 1037 | 735 | 899 |

For N=2048, the fixed scheme counts 735 distinct squarefree products
with p<=92,681<q<=8,589,934,592, all <=YQ; the optimized scheme
counts 899. Here Wilson-only anchors in this upper band give 223
products. Enumerating all cross-band pairs gives 1,099, but requires
knowing all witnesses instead of fixing one per low prime label.
The fixed ratio J/D_L at successive scales is approximately
0.351, 0.515, 0.660, 0.667, 0.706, 0.709. The last two ratios are
close to log 2, the asymptotic main-term normalization, **not a proof
of that behavior**. For q>N² the observed distinct-label counts
18,42,96,220,444,808 equal their incidence counts exactly at these
six scales; this finite observation is not a general multiplicity
theorem.

Files `low_label_assignment.tsv`, `label_anchor_fixed.tsv` and
`label_anchor_optimized.tsv` give the exact deterministic anchors
and the two certificates (n,p,q,pq). The first assignment table is
(p,n). Other cutoffs and row-matching comparisons are in anchors.log.
The low-label optimization has no inter-label capacity constraint,
so choosing the largest available high-set cardinality per label
is optimal for that specific one-witness method. It does not claim
to enumerate all admissible products.

## 4. A stronger, bounded-interval certificate

The union of the two rectangles gives 3,386 distinct squarefree
semiprime products, all explicitly witnessed in `union_pairs.tsv`.
Some witnesses use labels from both rectangles in the same row.
By strict product-endpoint counting with exact integer powers:

    A(x) >= x^(1/5)   for every real 2^42 <= x <= 2^58;
    A(x) >= x^(7/40)  for every real 2^42 <= x <= 2^66.

For the second interval, A(2^42)>=2612 and A(2^66)>=3386
by this certificate; the first interval has A(2^58)>=3342.
For each endpoint t of a listed product, count strictly smaller
listed products, and compare the integer powers count^5>=t or
count^40>=t^7 respectively. Include both interval endpoints. This
suffices because the count is constant between consecutive product
endpoints, with the strict count at the right endpoint equaling
the count immediately before it. The checker verifies all 776
points in the larger interval and all corresponding points in the
smaller interval. This is a true lower bound on a **bounded real
interval**, not a positive asymptotic exponent.

Reproduction: from this folder, copy the earlier rectangle to
`prior.tsv` and copy the cubic-results directory to `cubic/`,
then `python3 anchors.py`. The two input paths are referenced
above. The logs and emitted certificate hashes are included.
No priority claim or independent human review is asserted.
