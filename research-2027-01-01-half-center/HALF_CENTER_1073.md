# A sign-free divisor construction at the factorial midpoint

1 January 2027 — partial research on [Erdős #1073](https://www.erdosproblems.com/1073).
This is a different arithmetic locus from the short Wilson-endpoint gap
q-p and the high-band multiplier averages. It supplies an exact
sign-free sufficient criterion, an unconditional family of nontrivial
single-prime factorial incidences, and a complete finite search of the
new locus. It does **not** refute #1073 asymptotically.

## 1. The midpoint identity

Let q=2m+1 be an odd prime, with 0<k<m and m+k even. Put

    R_k = 1*3*5*...*(2k-1),     D_k = (-1)^(k+1) R_k^2 - 4^k,
    n_- = m-k,    n_+ = m+k,    p_- = n_-+1,    p_+ = n_++1.

Both n's are even. Reflection (Wilson, as used in
[Erdős and Stewart, 1976](https://users.renyi.hu/~p_erdos/1976-27.pdf))
gives

    (m!)^2 = (-1)^(m+1)    (mod q),
    n_-! n_+! = -1        (mod q).

Also 2(m+j) = 2j-1 modulo q, hence

    2^k n_+! = m! R_k      (mod q).

Since m and k have the same parity, squaring proves that q|D_k
is equivalent to (n_+!)^2=1 modulo q. The reflection identity then
shows that **exactly one** of n_-!, n_+! equals -1 modulo q; the
other equals +1. The converse also holds. In particular, if both
p_-,p_+ are prime, Wilson at those primes forces

    p_- q | n_-!+1    OR    p_+ q | n_+!+1,

with exactly one true. No estimate or prediction of the sign of
m! is needed. Note p_-,p_+<q. When only one anchor is prime,
q|D_k does not force the desired product; a sign check remains essential.

For k odd the norm factors as (R_k-2^k)(R_k+2^k); for k even
we use R_k^2+4^k (the negative of D_k). In the latter case all
odd prime divisors are 1 mod 4, since -1 is a square modulo them.
In the odd case retain only q=3 mod 4, as required by the parity
of m. The core identities and the two-prime implication are
machine-checked in HalfCenter1073.lean.

### A sign-independent counting criterion

Let C(N) count (q,k) with q prime <=N, 0<k<m, k^2<=4q,
m+k even, q|D_k and both p_-,p_+ prime. The choices of an
actual product from different (q,k) are injective: the larger
prime is q and k=|p-1-m|. So

    A(N^2+1) >= C(N).

A lower bound C(N)>=N^(1/500) along unbounded N would give limsup
log(1+A(x))/log x >=1/1000. These witnesses have q/p tending to 2
as q grows, rather than q/p tending to 1 as in the endpoint scan.
No assertion is made that C(N) has such growth.

For a fixed q shared by several k, the signs can be handled jointly.
Write c_k=R_k/2^k in the field. All eligible c_k have the same
nonzero square, so each equals +c_0 or -c_0 for a chosen reference.
Allocate prime anchors to two disjoint sets: for c_k=c_0, put
p_- into S_+ and p_+ into S_-; for c_k=-c_0 reverse those
assignments. The actual successful set is exactly one of S_+,S_-
among the eligible prime anchors. Thus at least min(|S_+|,|S_-|)
products are forced for each q. This includes the both-prime
criterion and may be stronger without any sign prediction. The
finite run below has no strict improvement from this grouping.

## 2. Unconditional nontrivial incidences, without primality of the anchors

We can force prime divisors of the norms, though not yet at a
polynomial cutoff in k or with prime anchors.

**Theorem.** For every integer k>=7 with k=7 mod 12, there are
two *distinct* primes q,r, each >2k+1 and 3 mod 4, with q|D_k
and r|D_k. Each therefore has a nontrivial even factorial index
n=(q-1)/2 +/- k (respectively r) with n! = -1 modulo that prime.
Here 0<n<q-1.

Proof. k=3 mod 4, so R_k=3 mod 4: there are (k-1)/2 odd factors
3 mod 4. Also R_k>2^k (already for k=3 and then by induction).
Both R_k-2^k and R_k+2^k are positive odd integers 3 mod 4.
They are coprime, since a common divisor divides 2^(k+1).
Each has a prime factor 3 mod 4 (otherwise the product of its
prime powers is 1 mod 4), and the chosen primes are distinct.
Every odd prime <=2k-1 divides R_k but cannot divide 2^k, so
neither chosen prime is <=2k-1. The potential next odd prime
2k+1 is composite (a multiple of 3 greater than 3) for k=7 mod 12.
Hence both primes exceed 2k+1. Their residues 3 mod 4 make m odd,
as required because k is odd. The midpoint identity proves the
claimed factorial congruences. The elementary prime-factor
selection lemma is checked in Lean separately.

**Quantitative variant.** Fix an integer K>=12. For every
k in [K,2K] with k=7 mod 12, choose the two primes above.
All are in (2K, 2(4K)^(2K)]. For any one q in this range, list
the k in that interval at which c_k=R_k/2^k is +1 or -1 modulo q.
This includes all chosen k for q, since q=3 mod 4 and k is odd.
If a same-prime pair of consecutive selected indices differs by
h, then their quotient gives

    product_{j=1}^h (2(k+j)-1) = +2^h or -2^h (mod q).

For a fixed h>=1 the two polynomials in k have degree h
and nonzero leading coefficient 2^h in the field. Because q>2K,
the possible starting indices are different residues; there are
at most 2h such starts. For any positive integer L, there are
at most L(L+1) consecutive gaps of size <=L, and at most
floor(K/(L+1)) larger gaps by total span. Thus each prime q is
chosen at most 1+L(L+1)+floor(K/(L+1)) times.
There are at least floor(K/12) qualifying k. Consequently the
number of distinct primes in this construction is at least

    2 floor(K/12) / (1 + L(L+1) + floor(K/(L+1))).

Taking L=floor(K^(1/3)) gives a lower bound of order K^(1/3).
Since the upper prime cutoff here is exponential in K log K,
this implies at least order (log N/log log N)^(1/3) distinct
primes <=N with such nontrivial reflected even factorial hits,
for all sufficiently large N. This is not a semiprime count:
neither p_- nor p_+ is proved prime. Also this argument does
not prove a polynomial upper cutoff for any selected q in k.
The counting argument is a written proof using the polynomial
root bound; it is not claimed to be formalized in Lean.

## 3. Complete new finite norm scan

For all odd primes q<=2^24, enumerate every positive k with
k<m, k^2<=4q and m+k even for which q|D_k. It is enough to
enumerate k<=8192. We construct the positive norms
|R_k^2-4^k| (k odd), R_k^2+4^k (k even) and split their product
tree against the squarefree primorial of odd primes <=2^24.
The exact gcd descent is the same arithmetic primitive as in
the previous Wilson search, retaining all occurrences of a shared
prime and asserting complete division at each leaf.
The scan enumerates 9958 norm incidences before applying the
range and parity filters, 1131 eligible incidences at 1126
different q. Every eligible norm residue and anchor primality
is checked independently by modular multiplication and trial
division, not by probabilistic primality.

| q band | eligible norms | at least one prime anchor | both prime | actual pairs |
|---|---:|---:|---:|---:|
| <=2^12 | 34 | 18 | 7 | 16 |
| (2^12,2^16] | 68 | 29 | 6 | 16 |
| (2^16,2^20] | 234 | 74 | 6 | 42 |
| (2^20,2^24] | 795 | 187 | 15 | 97 |
| total | 1131 | 308 | 34 | 171 |

The 34 both-prime cases force 34 distinct semiprimes without
computing the half-factorial sign. The joint sign criterion
also forces 34. Direct factorial multiplication for the 308
cases with at least one prime anchor gives 171 exact products
(in the other 137 the only prime anchor is at the wrong sign).
All 171 are independently verified. The intersection with the
previous complete Wilson quotient scan at p<=32768,q<=65536
agrees **exactly** (32 products); that scan is a separate
computation in p-space. The new products include 139 not in
the prior 5,146-member positive union, increasing that union
to at least 5,285 distinct certified semiprimes. Example of
the largest product in this new scan:
7,946,539 * 15,879,527 = 126,187,280,607,053.

Reproduce from this directory (the prior Wilson inputs are
under ../research-2027-01-01-wilson):

    g++ -O3 -fopenmp center_scan.cpp -lgmpxx -lgmp -o center_scan
    OMP_NUM_THREADS=8 ./center_scan 8192 16777216 >center_hits.tsv 2>center_scan.log
    g++ -O3 -fopenmp -std=c++17 verify_center.cpp -o verify_center
    OMP_NUM_THREADS=8 ./verify_center center_hits.tsv ../research-2027-01-01-wilson/wilson_near_hits.tsv >center_pairs.tsv 2>center_verify.log
    python3 analyze_center.py --previous ../research-2027-01-01-wilson

The complete norm search is finite. The new asymptotic barrier
is now concrete: force sufficiently many prime divisors of the
explicit norms in a polynomial size range with the relevant
shifted prime anchors. The unconditional norm-factor construction
forces the factorial sign disjunction but does not force this
last condition. No novelty or human peer-review claim is made.
