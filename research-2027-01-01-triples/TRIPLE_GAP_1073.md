# Short triple-gap resultants and a local-incidence route to refutation

2027-01-01. Partial research. The decisive asymptotic incidence lower bound
is **not** proved; Erdős #1073 remains open.

The earlier [distinct-prime coverage criterion](../research-2027-01-01-coverage/DISTINCT_COVERAGE_1073.md)
requires a surplus of distinct labels. Here we establish an unconditional
arithmetic restriction on the multiplicity of labels in short blocks.
It converts a local incidence surplus, even a small positive power, into
distinct semiprimes in all but a controlled number of blocks. This is a
complementary route; it does not assert that every block has excess hits.

## 1. Nonvanishing of every disjoint-block resultant

For positive integers h,k put

    F_h(X) = product_{i=1}^h (X+i) - 1,
    G_{h,k}(X) = product_{j=1}^k (X+h+j) - 1,
    R(h,k) = Res(F_h,G_{h,k}).

**Theorem 1.** R(h,k) is a nonzero integer for every h,k >= 1.

Proof. If the monic integral polynomials have a common complex root, its
monic minimal polynomial D belongs to Z[X] by algebraic integrality,
and divides both in Z[X] by monic division (or Gauss's lemma). Put
d = deg D >= 1; then d <= min(h,k).
At each of the h+k distinct integers -1,...,-(h+k), one of the two
polynomials equals -1. Thus D takes a value +1 or -1 at each of these
integers. The nonzero polynomial D^2-1 has degree 2d and at least h+k
distinct roots. Therefore h+k <= 2d <= 2 min(h,k), forcing h=k=d.
Since the three polynomials are monic, D=F_h=G_{h,k}. But these are
distinct: for instance F_h(-1)=-1 and G_{h,k}(-1)+1 is a product of
strictly positive integers. Contradiction. QED.

The same argument works for products over arbitrary disjoint nonempty
finite sets of integer roots, subtracting 1 in each. See the more abstract
formalization. The usual equivalence of a zero resultant with a common
root is classical. Our argument does not require irreducibility of either
factorial polynomial, and remains valid when one is reducible.

## 2. A global bound for short triples

If n!, (n+h)!, (n+h+k)! are all -1 modulo a prime p, then each index
is <p (otherwise its factorial is 0 modulo p). Dividing consecutive
factorial congruences gives F_h(n)=G_{h,k}(n)=0 modulo p, so p|R(h,k).

In fact, if t_p(h,k) distinct starting indices n satisfy the three
congruences for the given p and gaps h,k, then

    p^{t_p(h,k)} | R(h,k).                       (1)

Proof: the common factor degree d_p of the two reduced polynomials
over F_p is at least t_p, since the n are distinct modulo p. The
Sylvester matrix over F_p has nullity d_p: the kernel of the map
(U,V) -> UF_h+VG_{h,k}, with deg U<k and deg V<h, consists of
(U,V)=(W G_{h,k}/D_p,-W F_h/D_p), deg W<d_p, where D_p is the monic gcd.
An integral square matrix whose reduction mod p has nullity d_p has
determinant divisible by p^{d_p}. Indeed choose an invertible change-of-basis
matrix mod p with the last d_p columns in its kernel; lift it integrally
to B with determinant prime to p. The corresponding columns of AB are
divisible by p, so p^{d_p}|det(A)det(B), hence p^{d_p}|det(A).
The Sylvester determinant equals the resultant up to the conventional sign.
This proves (1).

Every root alpha of F_h has |alpha+i| <= 1 for at least one i, since
the product of those moduli is 1. Hence |alpha|<=h+1. If h,k<=H,
then |G_{h,k}(alpha)| <= (3H+1)^k+1 <= 2(3H+1)^k.
The product formula for the resultant of monic F_h gives

    log |R(h,k)| <= h log 2 + hk log(3H+1).

Summing (1) over primes p>=Y>1 and gaps 1<=h,k<=H gives the **global**
bound on the number of triples (p,n,h,k), with no restriction on n other
than the factorial congruences:

    T(Y,H) <= C(Y,H)
    C(Y,H) = [ H²(H+1) log 2 / 2
             + H²(H+1)² log(3H+1) / 4 ] / log Y.       (2)

The crucial point is that there is no factor representing the range of n.
We have counted root multiplicity at each prime, not just distinct
prime divisors of the resultant. Inequality (2) bounds *short triples*,
not arbitrary pairs or distant triples.

## 3. Local incidence implication

Partition the integers 1,...,N into B=ceil(N/H) consecutive blocks of
length H (the last may be shorter). Fix the prime range N<p<=Q
where Q>N, and let I_J count the individual actual pairs (n,p) for n
in block J, with p|n!+1. Let R_J count occupied rows n in J.

Call J bad if a prime label hits at least three indices in J.
Each bad block has a triple counted by T(N,H); triples in different
blocks are distinct. Hence there are at most C(N,H) bad blocks.
For H=floor(N^theta) with 0<theta<1/5,
the fraction of bad blocks is O(N^{5theta-1})=o(1).

In a nonbad block, for each occupied row with k>=1 prime factors in the
range, choose its smallest prime and multiply it by each of the other
k-1 primes. All these products divide the relevant n!+1 and are
squarefree composite integers <=Q². There are exactly I_J-R_J
witnessed product occurrences. Unique factorization identifies the
unordered pair of primes. Any one product can arise at most twice in
the block, since each prime label hits at most two rows. Therefore

    A(Q²+1) >= (I_J-R_J)/2 >= (I_J-|J|)/2.               (3)

A quantitative version also applies to bad blocks: remove all but two
incidences for every label in J. The number removed is at most the
number T_J of triples situated in J (for r hits, r-2 consecutive
triples). Then 2A(Q²+1) >= I_J-R_J-T_J and sum_J T_J<=C(N,H).
This does not assume random factorial residues.

**A concrete sufficient target.** Take Q=N³, H=floor(N^{1/10}).
If for arbitrarily large N, at least ceil(N^{2/5}) blocks satisfy

    I_J - R_J >= H^{1/10},

(or the more demanding I_J-|J| >= H^{1/10}), then by (2)
C(N,H)=(1/40+o(1))N^{2/5}; at least one qualifying block is nonbad.
Equation (3) gives A(N^6+1)>=H^{1/10}/2 and therefore
limsup log(1+A(x))/log x >= 1/600 > 0. This would refute #1073.

There are about N^{9/10} available blocks; this condition calls for
only about N^{2/5} of them to have the small surplus. The point of
the result is to avoid the generic O(H^{2/3}) multiplicity loss from
the elementary gap-root bound *within a good block*. This is not a
claim that the criterion follows from a known global first moment,
nor that it improves every prior global incidence bound. The remaining
difficulty is to establish enough blocks with positive-power surplus
at unbounded N. Nonvanishing of resultants only controls repeated
labels; it cannot force factorials to acquire prime divisors.

## 4. Exact finite check

`resultant_check.py` reproduces 1,024 exact nonzero resultants for
1<=h,k<=32, verifies the explicit magnitude bound, and verifies the
absolute values of 64 small resultants by an independent Bareiss
determinant of the Sylvester matrix. The largest resultant has 4,953
bits. The full resultant table is generated, not used as a hypothesis.
Using direct modular factorials for every prime <=10,000, it finds
26 short triples, checks (1) for every observed (p,h,k), and finds
the same 26 examples in the prior complete incidence dataset.
For that prior data restricted to p>4096 there are **zero** short
triples with gaps h,k<=32.

The earlier complete N=4096,Q=2^30 scan is an input, not a fresh
claim of completeness. Restricting its labels to p>4096, all 128
blocks of length 32 are nonbad, all 128 have positive occupied-row
surplus, and 39 have strictly more than 32 incidences, even without
the Wilson prime labels <=4096. The maximum occupied-row surplus in
one such block is 25. See resultant.log for the other tested scales.
These are finite observations with different H than the asymptotic
criterion, not evidence guaranteeing infinitely many scales.

Reproduce by copying the prior incidence table from the pinned
commit 20e094b5563442c39246e4fdb03cb28cc33f94f2, folder
research-2027-01-01-coverage/incidences.tsv, to prior.tsv and running
`python resultant_check.py` (requires SymPy). The SHA256 of prior.tsv
is c507d785bb5df24de9d64240830ac71fa5fbad88a4e65eb7e00ca9a20f4b609d.

## 5. Formalization and references

The core nonvanishing proof is based on the root-count argument,
not a new irreducibility claim. In Lean, the monic-factor formulation
is sufficient for the integral-factor argument above. Resultant rank
and magnitude estimates, and the asymptotic sufficient condition,
are presented separately in the mathematical text.

See [Erdős 1073](https://www.erdosproblems.com/1073) for the original
target; [Hardy–Subbarao](https://www.math.ualberta.ca/~subbarao/documents/2002_Pillai.pdf)
for historical context. For comparison with the approach based on
factorial recurrence and multiplicity, see [SHORT_RECURRENCE.md](../SHORT_RECURRENCE.md).
No priority or novelty claim is made for the algebraic ingredients.

`TripleGap1073.lean` proves the unit-sample root bound,
the generic no-common-monic-factor theorem, and the disjoint product
block special case. `TwoWitness1073.lean` proves the at-most-two-row
deduplication inequality for actual ordered prime pairs. Both were
compiled on Lean/Mathlib v4.24.0, with only propext, Classical.choice
and Quot.sound in the theorem axiom reports. The matrix-nullity and
analytic inequalities (1)–(2) are rigorous mathematical text here,
not claimed as Lean-checked.

## 6. Cubic-cutoff extension

A bounded-memory segmented exact scan is included in `segmented.cpp`:
for each disjoint prime interval it constructs its primorial, computes
the gcd with the common balanced factorial product tree, recovers
every active prime by block gcd, and descends the tree to enumerate
all incidences. Its independent small-range test matches all 611
prior incidences for N=512,Q=2^20. The assembly script has also been
tested on three complete disjoint shards for N=64,Q=64³; it matches
all 92 prior incidences and gives D=66, I=92, R=46 and 60 distinct
squarefree products. See assemble_test.log.

The larger cubic-cutoff scan (N=2048,Q=N³=2^33) is submitted as a
14-shard GitHub Actions workflow, reusing the completed prior scan
below 2^30. The full result is **pending** until all 14 shards and
the independent certificate verification finish. No unverified count
is asserted. Even a complete scan of the cubic range is a finite
experiment; it cannot establish the unbounded asymptotic condition.
