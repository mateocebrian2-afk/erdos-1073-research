# A sharp unsigned distinct-label-pair criterion for Erdős #1073

1 January 2027 · Partial mathematical result for review
Project directed by Mateo Cebrián Fraile; AI-assisted mathematical development,
formal algebra and checks. No independent human verification or priority claim.
The problem remains open.

This continues the central Wilson graph in the 30 December research note
CENTRAL_1073. That note uses the count of all two-edge paths, with a penalty
for shared edges and repeated label pairs. We give **a different,
multiplicity-free criterion** and a sharp extremal bound requiring no
assumption about the repetition counts. We also identify an exact finite
optimization for the strongest guarantee from the path constraints alone.

## 1. The underlying arithmetic

Let X be a multiple of four, I=[X/2,X) restricted to odd integers, and
let u>v be vertices. Set r=u+v-1 and k=(u-v)/2. Put

    a_k=(2k-1)!!,  D_k=4^k+(-1)^k a_k²,  f_w=(w-1)!.

Include an edge between u and v labeled r when r is prime and r divides D_k.
All labels lie in (X,2X) (the endpoints are odd and at least X/2+1).
The product of the 2k integers from v through u-1, each doubled
and reduced modulo r, is the product of odd integers from -(2k-1) to
2k-1. Thus in Z/rZ,

    4^k f_u = (-1)^k a_k² f_v.

The definition of D_k, and invertibility of 2 and f_v, imply
f_u=-f_v. Also (u-1)+(v-1)=r-1 and both indices are even, so Wilson's
reflection gives f_u f_v=-1. Therefore the two residues are 1 and -1
in some order. The latter is called the negative endpoint.

Each edge with both endpoints prime produces a composite (a*r with a the
negative endpoint), and these products are distinct: a<X<r determines
the edge by r+1-a. Denote the number of such edges by J. Remove them.
Retain only prime-to-composite edges in the remaining graph, or take an
arbitrary subgraph of these edges.

For each composite center v let L_v be its incident prime labels.
The labels are distinct at a center because r determines the opposite
endpoint r+1-v. Let

    U = | union_v { unordered pairs {r,s} ⊆ L_v : r != s } |.

This is a count of **distinct pairs of labels**, not of paths.
Let G be the ordinary graph on prime labels with these U edges, and
τ(G) its minimum vertex cover size. All these objects are defined
without knowing any factorial signs.

## 2. Sharp triangular bound and vertex-cover bound

**Theorem.** With the notation above,

    A(4X²) - J >= max{ τ(G), ceil((sqrt(8U+1)-1)/2) }.          (T)

In particular, writing β=limsup log(1+A(x))/log x, if for some η>0
one has U >= X^η on an unbounded sequence of X, then β>=η/4.
This is enough to refute the Erdős conjecture. For the target β>=0.001,
it suffices that U>=X^(1/250) on such a sequence, with **no bounds at all**
assumed on the path overlaps H or K of CENTRAL_1073. Alternatively
τ(G)>=X^(1/500) suffices. A matching of that size suffices for the
vertex-cover criterion because every vertex cover meets every edge
of a matching. None of these asymptotic lower bounds is proved here.

**Proof.** Orient each retained edge to its negative endpoint, using
the true factorial signs. For a center v partition its labels into
a_v labels negative at the prime endpoint and b_v labels negative
at v itself; thus a_v+b_v=|L_v|. Put P=sum_v a_v. Each of the P
prime-negative edges gives a different composite ar with a<X<r.
It determines both the edge and its center. None has been counted
among the J products.

At center v every unordered pair of its b_v composite-negative labels
gives a product rs dividing (v-1)!+1. Let Q count the distinct such
products, deduplicated across centers. Their two prime factors are
both larger than X, so they are disjoint from the P and J products.
All products are strictly below 4X². In particular with m=P+Q,

    A(4X²) >= J+m.

Every one of the U unordered label pairs belongs to one of two classes:
it is one of the Q actually realized label products, or at every center
realizing it at least one of its two edges is prime-negative. In the
latter case count it at one such center. At v there are at most
a_v b_v + binom(a_v,2) distinct pairs with at least one prime-negative
edge. Counting more than once can only increase the upper bound. Hence

    U <= Q + sum_v [a_v b_v + binom(a_v,2)].                     (1)

At each center all binom(b_v,2) products are distinct, so
binom(b_v,2)<=Q and therefore b_v<=Q+1. Further
sum_v binom(a_v,2)<=binom(P,2). Applying both inequalities in (1),

    U <= Q + P(Q+1) + binom(P,2)
      <= binom(P+Q+1,2) = binom(m+1,2),

where the difference in the second inequality is binom(Q+1,2)-Q>=0
for integer Q>=0. This proves the triangular bound. The graph-only
bound as a function solely of U is sharp: a single center incident to
d labels has U=binom(d,2); assigning exactly one of its edges to the
center and d-1 to prime endpoints gives m=d-1 and equality.
This example is a combinatorial sign assignment, not a claim that
the required arithmetic edges exist for every d.

For the other bound, form a label set C by choosing the label of each of the P
prime-endpoint products and one arbitrary endpoint label of each of the Q
two-label products. Every edge {r,s} of G is covered by C: choose any center
realizing it; either the label product rs occurs, or at least one of the
two labels occurs in a prime-endpoint product. Thus C is a vertex cover.
Its cardinality is at most P+Q=m. This proves τ(G)<=m and (T). ∎

Since X² is the scale of A, U>=X^η implies
A(4X²) >= (sqrt(8U+1)-1)/2 ≫ X^(η/2);
division of logarithms gives η/4. The vertex-cover case has exponent
half the exponent of the cover bound. If L is merely the count of distinct
labels that participate in at least one two-edge path, then 2U>=L. Thus
a power lower bound for L also suffices without measuring multiplicities. The earlier path
statistics still provide a lower bound for U if only their aggregate values
are available. Writing n_rs for the number of centers realizing a pair,
B=sum n_rs and K=sum binom(n_rs,2), Cauchy gives

    U >= B²/(B+2K),   for B>0.

This combined with (T) is independent of the triple-overlap statistic H.
It is an alternative sufficient bound, not a claim to dominate the older
weighted path bound in every regime. For a single center of degree d,
U=B=binom(d,2), K=0 and (T) is sharp; the B²/(B+3H) bound is
only (d/2)+O(1) as d grows.

## 3. Exact sign-free optimization

The preceding inequalities are convenient lower bounds. The minimal possible
number of distinct guaranteed products among *all sign assignments* is
exactly the hitting-set number of the following 3-uniform hypergraph:

- A vertex x_(v,r) represents the possible product from the prime endpoint
  on the edge (v,r). This product is determined by (v,r).
- A vertex y_(r,s) represents the possible product rs of two labels.
- For each center and pair r<s in L_v, include the hyperedge
  {x_(v,r), x_(v,s), y_(r,s)}.

Every orientation gives a hitting set consisting of its realized products.
Conversely take a hitting set. Orient an edge to its prime endpoint if
its star vertex was selected, and otherwise to the center. For two
center-negative edges, the corresponding y vertex must be in the set
to hit their hyperedge. All products realized by this orientation belong
to the hitting set. Thus the minima agree. This is purely a worst-case
sign calculation; it does not assert that every assignment is realizable
by factorials.

Equivalently, choose a set S of unordered label pairs and put
ω(S[L_v]) equal to the maximum size of a clique on L_v using only the
selected edges (with value zero when L_v is empty). The exact minimum is

    min_S [ |S| + sum_v (|L_v| - ω(S[L_v])) ].                   (2)

To see this, the labels oriented to the center must form a clique of S.
Conversely a largest clique at each center gives a feasible orientation
and hitting set. Formula (2), its integer-programming version, or a dual
fractional packing of the hyperedges with capacity one at each possible
product all give certificates. In particular the weighted bound of the
earlier note is one feasible packing, not the exact optimum.

The distinct-label graph G gives a cheap independent certificate: if its
maximum degree is Δ>0, τ(G)>=U/Δ because a cover of t labels covers at
most tΔ edges. Thus bounded or slowly growing Δ makes the sufficient
condition close to linear in U, without controlling how many centers
realize the same pair.

## 4. How to attack the missing lower bound

The new target is **the number of genuinely different pairs of labels**,
or a large matching of such pairs, in the central graph. It remains a
joint congruence problem. A large number of isolated labels (or repeated
copies of a single label pair) cannot prove unbounded power growth.
This explains why the previous count of divisors of D_k, while useful,
does not settle the conjecture. The independent endpoint-tree note also
applies its incidence algorithm to the positive |D_k| for k≥1 in a
short-offset band: its total bit length is O(H² log H), as for e!±1.
This permits exact tests on the graph before revealing signs, without
claiming asymptotic distribution.

We recovered the preceding central scan and independently extracted the
243 distinct edges incident to composite centers of degree at least two.
The new central_paths_verify.cpp checks every such edge by trial division
and exact modular computation of D_k. For these verified subgraphs the
17 blocks have 123 paths, 123 distinct label pairs, and maximum label
graph degree 2. The exact minimum vertex covers sum to 122. The orientation
that places exactly one label at each compound center and all others at
prime endpoints attains that count in the abstract model. Thus 122 is
the exact worst-case sign-free guarantee on this subgraph, excluding
the J prime-prime edges of the earlier scan. The triangular certificate
is not stronger on those finite data than the earlier moment estimate;
its advantage is that it requires no asymptotic nonrepetition assumptions.
No new priority is claimed for the previous data. See central_paths.tsv,
central_prior_graph.py and central_prior_graph.log, and the independent
central_paths_verify.log. The previous raw scan is not needed to check the
243-edge positive certificate; its completeness was not re-established.

## 5. Checks and Lean

In CentralDistinct1073.lean, sharpLabelPairBound proves the full
finite-set triangular inequality from the actual sets of labels on both
sides, using starCover, the finite-set cardinality estimates and symmetricCard.
The latter verifies that each symmetric pair has exactly one increasing
representative. The arithmetic identification of these label pairs with
products is justified above; the vertex-cover and hitting-set results are
not formalized. The independent EndpointReflection1073.lean proves the
underlying Wilson reflection, sign disjunction from opposite residues
whose product is -1, simultaneous divisibility of two primes and
uniqueness of increasing prime products. Both files have actual Lean
compiler logs with no sorryAx.

central_distinct_check.py checks the triangular and vertex-cover bounds
for every sign orientation of every labeled set system with three
labels and three centers; it verifies (2) against direct enumeration
of signs and checks the sharpness examples. All calculations are
integer exact. They are illustrative checks, not the proof.


Reproduce the finite and certificate checks from this folder:
```sh
python3 central_distinct_check.py
python3 central_prior_graph.py
g++ -O3 -std=c++17 -fopenmp central_paths_verify.cpp -o central_paths_verify
OMP_NUM_THREADS=8 ./central_paths_verify < central_paths.tsv
```
To reconstruct the path subgraph from the preceding source archive (if
available), use `python3 central_prior_graph.py --extract /path/to/CENTRAL_1073_fuentes.zip`.
The supplied small certificate is sufficient for the new positive results.
