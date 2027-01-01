# Label deletion and deficient subgraphs in the central Wilson graph

Erdős #1073 · 1 January 2027 · Partial result for review

This extends the [distinct-label-pair criterion of PR #19](https://github.com/mateocebrian2-afk/erdos-1073-research/pull/19). Instead of requiring two primes to have a **common** composite neighbor, we allow an arbitrary path through composites, a prime attached to a cycle, or a component with two independent cycles and **no prime vertices at all**. Repetitions of products and paths are handled by a label capacity, before computing signs.

The result is a structural necessary condition for a positive answer to Erdős and a new sufficient condition for a negative answer. It does not show the necessary polynomial growth on unbounded scales.

## 1. Arithmetic graph

Let X be a multiple of four. Vertices are odd integers in [X/2,X).
For u>v an edge may be included if r=u+v-1 is prime and

    r | D_k,    k=(u-v)/2,
    D_k=4^k+(-1)^k ((2k-1)!!)^2.

Its label is r, so X<r<2X (the odd endpoints are at least X/2+1).
Write f_w=(w-1)!. Doubling the 2k factors between v and u-1 and
reducing modulo r gives

    4^k f_u = (-1)^k ((2k-1)!!)^2 f_v (mod r).

The products f_v and 2 are invertible modulo r. Thus D_k=0
modulo r if and only if f_u+f_v=0 modulo r. Since u+v=r+1 and
the two factorial indices are even, Wilson's reflection also gives
f_u f_v=-1. Consequently their residues are +1 and -1 in some
order. Orient the edge towards the **negative** endpoint, which
is the one whose factorial plus one is divisible by r.

Let J be the number of edges joining two prime vertices. Such an
edge gives a valid composite p*r with p<X<r; this product determines
the edge by its two distinct prime factors. Therefore the J products
are different. Remove all those direct edges. In the following
theorems G is any subgraph of the remaining graph, including edges
between two composite vertices. It need not be the full graph.

Call a subgraph F **deficient** if

    number of edges of F > number of composite vertices of F.    (D)

This is the failure of the Hall condition for assigning its edges
injectively to incident composite vertices. Disconnected F are
allowed; a connected deficient component suffices.

## 2. A label-deletion theorem

Let L run over finite sets of labels of G. Delete *all* edges whose
labels lie in L, denoting the resulting graph by G-L. Define lambda(G)
to be the least |L| for which every connected component C of G-L
satisfies e(C)<=b(C), where e(C) counts edges and b(C) counts
composite vertices. Isolated vertices pose no obstruction.

**Theorem 1 (sign-free label deletion).**

    A(4X²) >= J + lambda(G).                                    (1)

**Proof.** Use the actual negative endpoints, not an arbitrary assumed
distribution. A residual edge negative at a prime vertex p gives
the valid product p*r. Any two residual edges with the same negative
composite vertex v and different labels r,s give rs|(v-1)!+1.
At one vertex the incident labels are different because r and v
determine the other endpoint. Let M be the set of all distinct
products obtained by these two rules in the residual graph.

Every product in M is strictly below 4X²; the first kind has a
prime factor below X and a label above X, and determines its edge.
It cannot occur among the J removed direct edges. The second kind
has both factors above X, and cannot occur among the first kind.
Thus |M|+J<=A(4X²).

Choose **one label per distinct product** in M, choosing r from p*r
and either r or s from rs. Let L be the set of the chosen labels,
so |L|<=|M|. In G-L there is no edge negative at a prime, for its
unique label would have been chosen. Nor can two surviving edges
have the same negative composite endpoint: their product rs is in
M, so at least one of their labels was chosen. The orientation of
surviving edges therefore assigns them injectively to incident
composite vertices. In every component C this gives e(C)<=b(C).
It follows that lambda(G)<=|L|<=|M|<=A(4X²)-J. ∎

In particular, under the positive Erdős answer, for every fixed ε>0
and all sufficiently large X the graph can be made to have this
structure by removing at most X^ε labels (constant factors absorbed
by a smaller ε). To refute the conjecture it is enough to prove
that **every** deletion of fewer than X^η labels leaves a deficient
subgraph, on an unbounded sequence, for some η>0. This gives
limsup log(1+A(x))/log x >= η/2. For the target exponent 0.001,
η=1/500 suffices.

### Why the condition is exact as a label condition

For a connected simple graph with t prime vertices and b composite
vertices there are at least b+t-1 edges. Hence e<=b forces t<=1.
If t=1 it must be a tree. If t=0 it is a tree or a unicyclic
component. (A single isolated vertex is a tree.) Conversely these
graphs admit an orientation assigning different edges to different
composite endpoints: root a tree at its one prime if it has one,
otherwise at any composite vertex, and orient outward; in an
all-composite unicyclic component orient the cycle cyclically and
the remaining trees outward from it.

Thus the deletion condition is equivalent to an orientation of G-L
avoiding all prime-negative edges and repeated negative composite
vertices. Moreover if such an orientation exists, extend it
arbitrarily to the deleted edges. Every guaranteed product under
this *abstract* sign assignment then contains a label from L.
This describes the exact least number of labels needed to meet
all products for some abstract sign assignment. It does not assert
that an arbitrary graph orientation occurs for actual factorials.

The minimal connected configurations to seek include:

- a path of any length between prime terminals, all internal
  vertices composite;
- a cycle joined by a path to a prime terminal;
- an all-composite connected bicyclic graph (e.g. two cycles joined
  by a path or a theta graph).

Each has one more edge than composite vertices, and therefore
ensures a product. In particular these configurations need not
contain a length-two prime-to-prime path: the previous U can be
zero while this criterion applies. All-composite trees and
all-composite single cycles alone cannot guarantee a product from
these sign-free rules.

## 3. Weighted obstruction certificates

Let F_i be any finite family of deficient subgraphs of G. Let L_i be
the set of **different** labels in F_i, and choose rational weights
w_i>=0 with the capacity condition

    for every label r,   sum_{i: r in L_i} w_i <= 1.

**Theorem 2 (fractional label packing).**

    A(4X²)-J >= ceil(sum_i w_i).                                (2)

Indeed the set L constructed in Theorem 1 must meet L_i for every
i: if it missed L_i the entire deficient F_i would survive
assigned injectively to its composite vertices. Consequently

    sum_i w_i <= sum_{r in L} sum_{i: r in L_i} w_i <= |L|.

Taking the ceiling proves (2). This also gives a lower bound on lambda(G) from the
weight of any feasible packing. It replaces control of *all*
overlap counts by a local check for each label. As a special case,
pairwise label-disjoint deficient subgraphs can all have weight one.
A family of X^(1/500) such configurations would give the desired
negative answer. No asymptotic lower bound for such a family is
asserted in this note.

This is the standard fractional packing dual of a hitting-set
relaxation, specialized to labels of the arithmetic graph. The
combinatorial structure has a broader scope than the length-two
label graph in PR #19; the two bounds can be used together by
taking their maximum. There is deliberately no assertion that the
fractional optimum equals the integer deletion number.

### A single overlap statistic for arbitrary witnesses

For N selected deficient subgraphs let c_r count the members whose
label set contains r (once per member). Put
K_label=sum_r binom(c_r,2). Then

    A(4X²)-J >= N²/(N+2K_label),     when N>0.                  (3)

Indeed choose weight w_i=1/max_{r∈L_i} c_r. This is feasible because
each of the c_r members has weight at most 1/c_r. By Cauchy,

    (sum_i w_i)(sum_i max_{r∈L_i} c_r) >= N².

As each L_i is nonempty, its maximum is at most
1+sum_{r∈L_i}(c_r-1). Summing gives at most
N+sum_r c_r(c_r-1)=N+2K_label. Apply (2).

This is useful for arbitrary paths and cycle obstructions; it does not
require bounding shared edges, center degrees, or repeated pairs as
separate terms. One can choose at most one obstruction per deficient
component to make the overlap test focus only on labels shared across
components. In particular N>=X^(1/500) and K_label=O(N) on arbitrarily
large scales imply the desired negative answer. For the actual
unweighted 124-member extracted family K_label=0; the half-integral
upgrade deliberately shares three labels but is certified directly
by their capacities. The missing lower bound on N (or the weighted
sum) is still a genuine arithmetic question.

### A capacity/rank interpretation

The bipartite incidence relation from edges to compound endpoints
defines a maximum matching size. On a connected component C that
matching size is min(e(C),b(C)): if e<=b use the tree/unicyclic
orientation above; if e>b and there is a prime vertex, orient a
spanning tree away from one prime, keeping the unique parent edge
for every composite; if e>b and there are no primes, use a
unicyclic spanning subgraph oriented cyclically and outward.
Hence the total matching deficit is

    D(G)=sum_C max(e(C)-b(C),0).

Deleting one edge can reduce the deficit by at most one (the
maximum matching size cannot increase on deletion). If each
label occurs at most M times in the particular graph or subgraph,
every label deletion removes at most M edges, giving

    A(4X²)-J >= ceil(D(G)/M).

This bound works with any selected subgraph obtained by discarding
high-multiplicity labels, not just the full graph. The weighted
obstruction certificate (2) is often much better. Together these
statements give concrete ways to seek robust excess over compounds
without assuming uniformity of the multiplicities.

## 3.1 An analytic obstruction to using only one-point counts

The following construction rules out a purely combinatorial inference
from the order of magnitude of the one-incidence prime counts.
It even respects the exact reflecting equation, both endpoints' parity,
their prime/composite classification, the short relative gap, and distinct
gap indices. It deliberately omits the congruence r|D_k; it is **not**
a model claimed to satisfy that congruence.

**Proposition (a sparse reflecting graph without collisions).** For all
sufficiently large multiples X of four there is a graph of
floor(X/(2000 log X)) completely disjoint prime-to-composite edges
p--v, with different prime labels r=p+v-1 in (X,2X) and different
positive even k=(p-v)/2 in [X/100,X/50]. Every label satisfies
r>24k. Its U, lambda and matching deficit all vanish.

**Proof.** Choose m=floor(X/(2000 log X)) different primes
r in [5X/4,7X/4] with r=1 mod 12. The prime number theorem in fixed
arithmetic progressions gives (1/8+o(1))X/log X such primes, so
m choices are available. For each r let c=(r+1)/2 and choose a
prime p in [c+X/100,c+X/50] with p=2 mod 3. There are
(1/200+o(1))X/log X choices, uniformly in r: the endpoints are
fixed-order multiples of X, and the interval has length X/100.
Both p and v=r+1-p=c-(p-c) are odd and belong to [X/2,X).
Since r=1 mod 3 and p=2 mod 3, v is divisible by 3 and is
composite for these large X. Since r=1 mod 4, c is odd; p is
odd as well, so k=p-c is even. By construction X/100<=k<=X/50
and r>24k.

Choose p successively. Every earlier edge can exclude at most one
choice by its prime endpoint, one by its compound endpoint (since
v=r+1-p), and one by the requirement to keep k different. Thus
fewer than 3m choices are lost: 3/2000<1/200. Uniformity of the
prime number estimates proves that a choice remains at every
step. The labels were distinct initially, the endpoints and k
values were made distinct, and the resulting graph is a matching.
Each component has one edge and one compound vertex, so D(G)=0
and lambda(G)=0; no compound has two prime neighbors, so U=0. ∎

This example contains polynomially many prime-to-composite edges
at the anticipated one-point scale, despite having no deficient
subgraph. Even a lower bound of this order on prime-labeled
divisibilities plus a prime endpoint, **by itself**, cannot close
the argument. The exact factorial congruences must provide
additional correlations or robust connectivity. This pinpoints
what cannot be obtained from the one-point divisor estimates of
CENTRAL_1073 by a counting argument alone.
For the fixed-modulus prime number theorem see
[Rudnick's notes on primes in arithmetic progressions](https://www.tau.ac.il/~rudnick/courses/sieves2015/fixed%20progressions.pdf).

## 4. Exact check on the earlier central data

We recovered the positive lists from the 30 December
CENTRAL_1073 source archive. We did not perform a new sweep of
divisor scales. We extracted a label-disjoint family by going
through connected components, looking for a path between primes
or the cycle configurations of §2, then removing all labels of
each chosen witness before continuing.

Across the 17 dyadic blocks 2^8 through 2^24, the extracted family
consists of 124 label-disjoint deficient subgraphs, 121 paths of
length two and **three paths of length three**, with 251 distinct
edges/labels. There were no prime-cycle or two-cycle witnesses
in this extracted family. This establishes that allowing longer
paths is not empty even in the existing data.

At X=2^22, one compound center v=2122651 has three incident
prime edges with labels 4778593, 5548771, 5659723. The first
two were selected as a path in the disjoint packing; the third
label was unused. Replace that path by all three two-edge paths
through the center with weight 1/2 each. Every label has total
weight exactly one in the upgraded triangle; the other witnesses
retain weight one. Thus the scaled integral weight sum is 249/2,
giving 125 additional products after rounding (or rounding in
each separate block and summing). The direct J=3408 edges give
a summed guarantee of 3533 products in the disjoint scale blocks.
The largest factor of every guaranteed product lies in that
block's (X,2X), so products cannot repeat across the blocks.

This matches, rather than exceeds, the previous component bound
on these finite data, but the new certificate does not require
subtracting a global count of repeated label pairs. We independently
rechecked all 3408 direct edges and the 252 distinct residual
positive edges in the weighted certificate: exact trial division
for primes, and direct modular odd-factorial multiplication for D_k.
No claim of a new positive edge or completeness of the earlier
scan is made. We also independently evaluated the endpoint factorial
residues on the three length-three paths in central_long_path_signs.cpp.
For example the path

    4533073 -- 4896391 -- 4685419 -- 5906893

with labels 9429463, 9581809, 10592311 certifies

    42,744,444,129,799 = 4533073 * 9429463 | 4533072!+1.

This is a concrete witness in the broader class; its product may already
have been among the preceding positive list.

## 5. Formalization and what remains

CentralObstructions1073.lean proves residualInjection, deficientHit,
productDeficientHit, weightedHitBound, weightedProductBound and
obstructionPacking in Lean 4.24.0 with mathlib v4.24.0. These are
the finite-set counting assertions underlying (1) and (2), from
the explicit local product hypotheses stated in §2. We use
integer-scaled rational weights; taking a common denominator
gives (2). The field-arithmetic sign and unique factorization
implications were already verified in the prior PR #19; the
arithmetic graph construction and the classification of connected
graphs are justified above, not claimed formalized by this file.
The compiler log records the checked axioms.

The next arithmetic objective is a lower bound for the robust
deficit: prove that removing X^η labels cannot destroy all these
obstructions. One can try to prove a polynomial number of
connectivity witnesses, possibly paths of length three between
prime vertices through distinct composites, rather than requiring
two incidences sharing a single composite center. The new
conditional target does not need control of H,K or repeated
label pairs. The unbounded-scale joint divisibility lower bound,
however, remains genuinely open. The earlier theorem that many
D_k have large prime factors gives isolated labels and does not
imply this robust graph property.

## Reproduction

The shipped certificates are sufficient to verify the positive
results without the large earlier raw lists:
```sh
python3 central_obstructions.py
python3 central_weighted.py
g++ -O3 -std=c++17 -fopenmp central_obstructions_verify.cpp -o central_obstructions_verify
OMP_NUM_THREADS=8 ./central_obstructions_verify prime_edges.tsv weighted_obstructions.tsv
g++ -O3 -std=c++17 central_long_path_signs.cpp -o central_long_path_signs
./central_long_path_signs < obstructions.tsv
```
For the greedy extraction from the earlier CENTRAL_1073_fuentes.zip
archive, use `python3 central_obstructions.py --extract archive.zip`
followed by `python3 central_weighted.py --extract archive.zip`.
The supplied outputs already contain the extracted rows.
For Lean use the same pinned toolchain and Mathlib checkout as PR #19:

```sh
export LEAN_PATH="$(cd "$MATHLIB" && lake env printenv LEAN_PATH)"
lean CentralObstructions1073.lean
```

Project directed by Mateo Cebrián Fraile; AI-assisted mathematical
development, formal checking and reproducible computations. Pending
independent human review. Erdős #1073 remains open. No priority claim.
