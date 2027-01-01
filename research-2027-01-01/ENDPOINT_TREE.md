# Exact incidence trees near the Wilson endpoint

Erdős #1073 · 1 January 2027 · Partial result for review

The question asks whether the number A(x) of composite integers u<x dividing
some n!+1 is x^{o(1)}. A power lower bound for distinct semiprimes on an
unbounded sequence would give a negative answer. This note changes the
**computation of the exact fixed-target incidences**, not the target or its
distribution. It does not prove a power lower bound on unbounded scales.

## 1. Reflection at both primes

For a prime p, n+e=p-1, and 0≤e<p, Wilson gives in the field of p elements

    n! e! = (-1)^(e+1).
    
Indeed the remaining e factors in (p-1)! are congruent to
(-e),...,(-1), and Wilson says that (p-1)!=-1. Thus

    p | n!+1  iff  e! = (-1)^e (mod p).

Define F(e)=e!-(-1)^e for e≥1. Here F(1)=2 and F(2)=1, so all
positive-offset inputs are positive integers. The offset e=0 is the
automatic Wilson hit and is kept separately, never multiplied into a
product tree. For different primes p,q and a common n, put

    e=p-1-n, f=q-1-n.
    
Then pq divides n!+1 if and only if both reflected congruences hold.
In particular f-e=q-p. When e=0 this is exactly the previous Wilson
gap test d!=1 for the even gap d=q-p. When e>0 it does not require either
prime to have its Wilson index as the witness. The same product pq may
have more than one witness, so the final count must deduplicate products.

We take q in (X,Y], with p<q and both offsets bounded by k sqrt of their
respective primes, for a fixed positive integer k. Set
H=floor(k sqrt(Y)), and assume H+2<X. Then p≥q-H>X-H, so it suffices to
include primes in [X-H,Y]. All arithmetic inequalities in the program
use e²≤k²p and f²≤k²q, without floating-point comparisons.

## 2. A two-sided product/remainder algorithm

This is an output-sensitive exact method. It yields the following
bit-complexity statement for arbitrary positive H<X-2, not just
H=floor(k sqrt(Y)).

**Proposition.** The list of prime incidences (e,p) with 1≤e≤H,
p∈[X-H,Y] prime and p|F(e) can be enumerated deterministically in
soft-O(Y + H²) bit operations. The list of corresponding pairs together
with their common witness n, and its distinct-product projection, can
then be produced in soft-O(Y + H² + W) bit operations, where W is the
number of pair/witness records emitted. Here soft-O suppresses
polylogarithmic factors in Y+H+W. This is a theoretical full-tree
algorithm; the separate GMP implementation below uses blocks to
reduce working memory and is not claimed to attain that time bound.

**Proof.** Enumerate the relevant primes by Eratosthenes and put
M equal to their product. A product tree of these primes has root bit
length O(Y log Y), and at each tree layer its total bit length is of
that order. Generate the positive F(e) by successive multiplication
and addition/subtraction. Their combined bit length
S=O(H² log(2H)); this is also a soft-O bound for generating the integers
using fast arithmetic.

Build a product tree with leaves F(e). At each node with product B,
store G=gcd(M,B) by starting at the root and taking gcds of the
**parent G** with the two child products. Do not remove a factor from
G when going to the second child: the same prime may divide both.
The invariant G=gcd(M,B) follows from divisibility of a child product
by its own factors and of the parent product by each child. At the
leaves this yields g_e=gcd(M,F(e)), a squarefree divisor of M. At
each layer the sum of input bit lengths of the gcds is O(S).
Thus, by fast integer multiplication, division and gcd, the tree
construction and descent take soft-O(Y+H²) bit operations.

Recover the prime factors of all g_e **without a separate trial division
for every e**. In the prime product tree, associate with a node the
list of pairs (e,g) of nonunit divisors of its product. Given a node with
two child products M_L and M_R, split each g by computing

    g_L = gcd(g, M_L mod g),     g_R = g/g_L.

Because M_L and M_R are coprime and g divides their product, these are
exactly its factors in the respective children. To find the remainders
for all g at this node simultaneously, form the product tree of the
moduli g, reduce M_L modulo its root, and descend by further
reductions. This does not require the moduli g to be pairwise
coprime. Its cost is soft-O(bitlen(M_L)+sum bitlen(g)). Within any
layer of the prime tree, the input-prime products are disjoint and the
total log-mass of the incidence factors is conserved by the split.
That log-mass is at most sum_e log F(e)≤S. At a prime leaf p every
remaining g equals p, so emit (e,p). Summing over the logarithmic
depth proves the complexity assertion.

Finally group the filtered incidences by n=p-1-e. For every nonempty
group test the possible zero-offset prime n+1 against the sieve; there
cannot be any pair with both offsets zero. Two distinct primes in
a group give a witness and all such pairs are obtained. To enumerate
only q>X, split the sorted group at X and emit pairs whose second
member exceeds X. Sorting and deduplicating by (p,q) have soft-linear
cost in the number of records. This proves the proposition.

Fast arithmetic and product/remainder tree algorithms are standard:
see David Harvey, [The Accumulating Remainder Tree and Its Impact on
Number Theory](https://doi.org/10.1137/25M1803139), and Bernstein's
[remainder trees](https://facthacks.cr.yp.to/remainder.html).
The application here is a fixed factorial target in **offset space**;
it does not assert a new fast integer arithmetic primitive. The
Erdős Problem a Day [working report](https://erdosproblemaday.com/report/1073)
already uses batched prime products for direct factorial-divisor searches.

### Generalization: exact incidence test for the pigeonhole criterion

Replacing F(e) by n!+1 and using the product of primes ≤Q gives the
same proof with O(N² log(2N)) total factorial bits. Therefore
I(N,Q)=#{(n,p):1≤n≤N, p≤Q prime, p|n!+1} and its full incidence list
can be computed in soft-O(Q+N²) bit operations, even when Q>N².
For prime square tests one can replace the squarefree product by
the product of p² for the primes under study, split by coprime prime
powers, and record the exponent at each leaf. This gives an exact
computational approach to the criterion in PIGEONHOLE.md but does
not supply its asymptotic lower bound.

## 3. What is required for a proof of a negative answer

Let R(n) count the positive-offset prime incidences in a group and
W(n) be 1 when the zero-offset prime n+1 lies in the prescribed prime
range, otherwise 0. If ignoring the cut q>X, the exact number of
pair/witness records is

    sum_n ( W(n) R(n) + binom(R(n),2) ).

The first term counts the Wilson pairs without multiplicity; the
second permits a product with more than one witness and must be
deduplicated. For the q>X cut simply subtract the analogous pair
counts restricted to primes ≤X. In particular a power lower bound
for the first term after the cut would already settle the problem
negatively. The product/remainder tree does not imply such a bound.
The hard joint arithmetic is the collision of the shifted indices
p-1-e with an actual prime index (or with another shifted index).
An upper relaxation that allows arbitrary shifts does not prove it.

This isolates the exact quantity to pursue beyond the finite data.
The reflection step is machine-checked in EndpointReflection1073.lean
(see the compiler log); no assumption of random residues is made.

## 4. Reproduction

The Python reference endpoint_tree.py implements the two-sided product
and remainder descent and tests all integer incidences in four small
examples against a direct scan. It includes a test with noncoprime
remainder moduli. The GMP C++ program endpoint_gcd.cpp implements
block product trees on offsets, gcd extraction, and a second pass
over the prime product blocks to split the actual active primes.
Every leaf quotient and the global factor product are checked by
assertions. The independent program endpoint_direct.cpp uses ordinary
modular multiplication for every prime and offset in two moderate
intervals. Both programs output p,q,n,e,f records in sorted order.
A separate verifier checks emitted primes and the factorial
congruences with ordinary integer division.


Reproduce the small/medium cross-checks:
```sh
python3 endpoint_tree.py
g++ -O3 -std=c++17 -fopenmp endpoint_gcd.cpp -lgmpxx -lgmp -o endpoint_gcd
g++ -O3 -std=c++17 -fopenmp endpoint_direct.cpp -o endpoint_direct
OMP_NUM_THREADS=8 ./endpoint_gcd 1048576 2097152 4 128 > sample.new.tsv
OMP_NUM_THREADS=8 ./endpoint_direct 1048576 2097152 4 > sample.direct.new.tsv
diff -u sample.tsv sample.new.tsv
diff -u sample.tsv sample.direct.new.tsv
OMP_NUM_THREADS=8 ./endpoint_gcd 8388608 16777216 1 128 > middle.new.tsv
OMP_NUM_THREADS=8 ./endpoint_direct 8388608 16777216 1 > middle.direct.new.tsv
diff -u middle.tsv middle.new.tsv
diff -u middle.tsv middle.direct.new.tsv
```

Lean compiler: Lean 4.24.0 with mathlib v4.24.0.
With the absolute path to the Mathlib checkout in MATHLIB and the pinned
toolchain in PATH:
```sh
export LEAN_PATH="$(cd "$MATHLIB" && lake env printenv LEAN_PATH)"
lean EndpointReflection1073.lean
lean CentralDistinct1073.lean
```
The formal checks use Mathlib's Wilson theorem. The bit-complexity analysis
and the scan itself are proved/checked separately; they are not Lean
theorems.

## 5. New finite certificate up to 2^60

The exact GMP scan was completed on the following three intervals.
"Positive offsets" counts filtered incidences at p before grouping
(indices with p in the enlarged prime range); "pairs" counts distinct
products with the larger prime q in the stated interval.

| X | Y | k | Positive offsets | Pairs | Wilson witness | Both offsets positive |
|---:|---:|---:|---:|---:|---:|---:|
| 2^20 | 2^21 | 4 | 248 | 23 | 23 | 0 |
| 2^23 | 2^24 | 1 | 140 | 16 | 16 | 0 |
| 2^29 | 2^30 | 1 | 914 | 48 | 48 | 0 |

The first two intervals agree exactly with a separate direct modular
scan and the previous SHORT_RECURRENCE list. For the last interval
there were 26,208,930 primes in the enlarged sieve range
[536838144,1073741824], 1087 unfiltered positive incidences, and 914
filtered ones. The full block run completed in about 16 minutes on
the computer used in this research; this is a measured time, not an
asymptotic runtime guarantee. All 48 positive products have both
prime factors and the reflected residues verified independently by the
integer checker. This is a new extension relative to the repository's
previous short-gap list, not a claim of first discovery in the literature.
The largest product on this added interval is

    1,065,046,049 * 1,065,068,597 = 1,134,347,101,148,823,253,
    gap 22,548.

Combining the earlier 621 wide-gap products and 48 disjoint new
narrow-gap products gives 669 certified products, of which 220 have
d²<q and 219 also satisfy d² floor(log₂ q)^4>=q.

**Finite theorem.** For every real 2^42≤x≤2^60 there are at least x^(1/12)
distinct admissible products pq satisfying

    x/4 - 4(x/4)^(3/4) < pq < x,   0<q-p≤4 sqrt(q).

For 2^58≤x≤2^60 the same bound holds with the stronger
q-p<sqrt(q) and lower product endpoint x/4-(x/4)^(3/4).
Moreover for all 2^42≤x≤2^60 there are at least x^(1/20) distinct
products in the narrow band of SHORT_RECURRENCE, with its coefficient
23/20 in the bound (23/20) sqrt(X)/floor(log₂ X)^2 at x=4X².

The proof is a continuous interval sweep using the verified rows.
Put t=2X=sqrt(x). Each q contributes on the half-open interval [q,2q)
in t. Split at q,2q, powers of two, and the endpoints. On a segment
[a,b) containing n products verify n^m>=b², where m=12 or 20 as
appropriate. The coefficient uses the exact rational inequality
2n² floor(log₂(a/2))^4/b >= (23/20)². Test the final point separately.
All inequalities and prime/residue checks use integers. For a narrow
product q²-dq>q²-q^(3/2)>X²-X^(3/2); the wide case replaces the
constant 1 by 4, using monotonicity on the stated range.
The exact log is endpoint_certificate.log. A positive-list certificate
suffices for the displayed lower bound even without a completeness claim
about every possible solution in those intervals.

Reproduce the larger search if desired (the shipped extended.tsv already
contains the discovered positive rows):
```sh
OMP_NUM_THREADS=8 ./endpoint_gcd 536870912 1073741824 1 256 > extended.new.tsv
diff -u extended.tsv extended.new.tsv
python3 endpoint_certificate.py
```

This extends the finite endpoint from 2^58 to 2^60 (a factor of four in x)
while maintaining the earlier wide-gap lower power. It is not a
proof for arbitrarily large x. No asymptotic conclusion about the
positive-offset distribution or the number of unsigned central paths
follows from these finite computations.
