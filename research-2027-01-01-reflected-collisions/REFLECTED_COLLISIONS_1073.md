# Odd-reflected collisions: independent catalog audit and 226 additional semiprimes

1 January 2027 — partial work on [Erdős #1073](https://www.erdosproblems.com/1073).
Previous work sought prime anchors at a single midpoint or Wilson
index. This step uses small odd factorial witnesses instead:
two separately certified small witnesses can reflect to the same
larger factorial index, forcing a squarefree semiprime without
evaluating that larger factorial. The finite extension is real;
there is still no asymptotic power lower bound.

## 1. Reflection as a constructive collision map

For a prime p, if a is odd, 0<a<p and p|a!+1, the classical
Wilson reflection identity (Erdős–Stewart, 1976,
[eq. (5)](https://users.renyi.hu/~p_erdos/1976-27.pdf)) gives

    (p-1-a)! a! = (-1)^(a+1) = 1 (mod p).

Hence p|(p-1-a)!+1. Define the reflected key m=p-1-a.
Suppose another incidence (b,q) has b odd and q!=p prime,
q|b!+1, and q-1-b=m. Both primes divide m!+1, so

    pq | m!+1.

The same applies when only one incidence is reflected and the
other is already a certified incidence at m. Reflection is an
involution for a fixed prime. Even inputs are not reflected
in this construction; their reflected factorial has the opposite
sign. The proof does not combine unrelated factorial values.

The input witnesses a,b can be much smaller than m, which is an
advantage for exact modular discovery. In particular, if a,b<=H
and p,q in (Q,2Q], then m>Q-H-1 and pq<=4Q^2.
The following concrete asymptotic target follows.

Let E(H,Q) consist of distinct unordered prime pairs p<q in
(Q,2Q] for which there are odd a,b<=H with the two divisibilities
and the same reflected key. Let L(H,Q) be the number of distinct
prime labels appearing in the edges E(H,Q). Then

    A(4Q^2+1) >= |E(H,Q)| >= L(H,Q)/2.

The first inequality uses the injectivity of sorted prime products.
The second holds for every graph because each edge has two labels.
There is **no loss from repeated factorial witnesses** when counting
distinct labels. For H=floor(Q^(4/5)), a lower bound
L(H,Q)>=Q^(1/500) along unbounded Q would prove a limsup exponent
at least 1/1000 for A(x). This is an exact sufficient criterion,
not a proven lower bound. It needs no Wilson prime anchor and
permits short original odd witnesses.

A random-residue heuristic (not a theorem) predicts order
H^2/(Q log^2 Q) reflected pair incidences for H=o(Q) and
Q<p,q<=2Q. For H=Q^(4/5) this is Q^(3/5)/log^2 Q.
The prime labels in the edges may repeat; the exact criterion
above measures distinct labels rather than assuming independence.
In a fixed p the number of odd original hits a<=H is
O(H^(2/3)): among consecutive hits with gaps <=L, for each
gap d the interval-product polynomial of degree d has at most
d roots modulo p, while at most H/(L+1) gaps are longer.
Taking L~H^(1/3) gives the bound. Thus even a pair-incidence
lower bound of Q^(11/20) in this H regime would suffice,
because each distinct pair occurs at most O(Q^(8/15)) times.
This deduction is rigorous, but the needed lower bound on
pair incidences is not known. The finite data below are not
evidence of a proved limiting distribution.

The Lean module ReflectedCollisions1073.lean proves the odd
reflection, pair implication, and finite label-count inequality.
All three use standard axioms only, with no sorryAx and no
native_decide.

## 2. External source and independent audit

Bhav Jain's AI-assisted, unrefereed preprint
[aiXiv:2612.04324](https://aixiv.online/abs/2612.04324)
(December 2026) reports 29,985 composite values <=10^12.
Its [public data repository](https://github.com/BhavJain07/open-problems-results)
is pinned here at commit f43c20a22a654d3e85a3ccdf5ce332f817278532.
We read the published algorithm and independently checked every
listed value/witness using trial division and direct modular
multiplication, rather than relying on the preprint's heuristic
or its search code. This audit confirms **all 29,985 positive
witness certificates**, not independent completeness of the
catalog over all moduli. The preprint states that a second
enumeration had not finished the range accounting for 39 terms;
verification of every listed term is different from reproducing
the complete exhaustive search.

Pinned inputs under results/erdos-1073/data:
- u_1e12.txt: Git blob 00d663bfea38b01fc43158b50f6a7c766c4e1e69;
  SHA-256 2c8ccdcf7fc248f08dd45b47b1bd58d76d6f2258cfb5c7625a048e181a05f320.
- inc_1e12.txt: Git blob 7cbda1305f97555df51c8bc3be8a5b6abce89021;
  SHA-256 402e88a438ace2d8c337d315b63219173a1b7217344b7fdb0f13a353403d0692.

The independent checker check_external.cpp confirms increasing
distinct u, complete prime factorization by division with the
sieved primes up to 10^6, least prime factor exceeding n, and
n! mod u equal to u-1. It used 4,980,851,159 modular
multiplications. The previously independently computed Wilson
rectangle p<=32768, p<=q<=p^(3/2) matches the external
catalog's Wilson witnesses **exactly**, all 1,452 entries
(including the three squares). Also all 4,068 prior positive
products below the external cutoff occur in that catalog.
These are independent cross-checks of the relevant subsets.

## 3. New odd-reflection closure

The external incidence file has 251,638 entries. Adjoin all
odd reflected incidences, deduplicating by (m,p), and group
the prime labels at each m. There are 27,632 additional distinct
reflected incidences. Use all unordered pairs in groups that
contain at least one reflected incidence. Discard products already
in the external positive list or in our earlier 5,285-member
semiprime union. No earlier dataset is used to *discover* the
reflected coincidences, only to check novelty relative to that
union.

Results:
- **226 additional distinct squarefree semiprimes**, all >10^12,
  with 185 using two reflected original witnesses and 41 using
  one reflected and one direct witness.
- 449 distinct prime labels participate in these 226 new products.
- Largest product: 6,980,137 * 7,006,607 = 48,907,076,765,159.
  Its input original odd witnesses are 63,451 and 89,921,
  respectively; both reflect to m=6,916,685.
- For both-reflected cases, four satisfy both original
  witnesses <= min(p,q)^(3/4); fifteen satisfy the weaker
  exponent 4/5. These are finite observations, not a population
  estimate.

All 226 are checked independently by deterministic trial
division, exact input modular factorials, and additionally
the *larger* factorial directly modulo pq. The checker performs
150,911,766 input modular steps and 322,859,088 direct
larger-witness steps, with 128-bit intermediate products to
avoid overflow. All pass. The 226 positives are genuinely new
relative to the two stated finite catalogs, not asserted to
be first discoveries in the literature. None of the other
reflected incidences needs to be trusted for these 226
certificates.

Format new_reflections.tsv:
    u m p q a b reflected_p reflected_q
where the flags are 0 for direct inputs or 1 for reflected ones.
The external raw inputs are linked rather than copied here.

## 4. Stronger finite lower power certificate

The external 29,985 positives intersect the prior positive
union of 5,285 semiprimes in 4,068 products, so the verified
union before reflection has 31,202 distinct members. Including
the 226 added products gives **31,428 distinct admissible
composites**. This is a union of lower certificates, not
an exact count of A over the whole range.

Exact integer comparisons at every count-change endpoint
and both interval endpoints give

    A(x) >= x^(1/4)  for every real 10^4 <= x <= 2^59;
    A(x) >= x^(9/40) for every real 2^42 <= x <= 2^66.

Strict inequalities in A(x) are implemented by bisect_left.
On each interval between consecutive products the count is
constant up to and including the right endpoint, so testing
that endpoint suffices. The power comparisons themselves
are integer exponentiation, not floating-point. Finite
bounds do not prove an asymptotic lower bound.

For perspective, in the external positive list for
10^11<u<=10^12, 18,289 semiprimes occur; 7,769 have the
recorded Wilson witness p-1 for the smaller p, while 6,585
have an odd recorded witness. (These are classifications
of the supplied verified witnesses, not uniqueness claims.)
This justifies studying reflected odd incidences alongside
the direct Wilson target rather than insisting on two
midpoint prime anchors.

## Reproduction

Fetch pinned raw inputs from:
https://raw.githubusercontent.com/BhavJain07/open-problems-results/f43c20a22a654d3e85a3ccdf5ce332f817278532/results/erdos-1073/data/u_1e12.txt
and
https://raw.githubusercontent.com/BhavJain07/open-problems-results/f43c20a22a654d3e85a3ccdf5ce332f817278532/results/erdos-1073/data/inc_1e12.txt

Then run from this directory:

    g++ -O3 -fopenmp check_external.cpp -o check_external
    OMP_NUM_THREADS=8 ./check_external u_1e12.txt >verified_external.tsv 2>verify.log
    python3 reflection_closure.py
    g++ -O3 -fopenmp check_reflections.cpp -o check_reflections
    OMP_NUM_THREADS=8 ./check_reflections new_reflections.tsv

Compile HalfCenter1073.lean in the earlier half-center
directory to an olean and include it on LEAN_PATH, then
run Lean 4.24.0 with mathlib v4.24.0 on
ReflectedCollisions1073.lean. See the included compiler log.
The independently verified source data and newly constructed
positive products provide useful tests, but do not by
themselves establish L(H,Q) growing at a positive power on
unbounded scales.
