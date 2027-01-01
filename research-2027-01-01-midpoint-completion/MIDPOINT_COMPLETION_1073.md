# Midpoint completion of odd reflected hits via quadratic class numbers

1 January 2027 — partial work on [Erdős #1073](https://www.erdosproblems.com/1073).
The preceding [odd-reflection stage](../research-2027-01-01-reflected-collisions/REFLECTED_COLLISIONS_1073.md)
found 226 additional semiprimes by matching two independent
odd incidences. This stage uses only one arbitrary small factorial
incidence; a midpoint prime supplies the other factor through
a classical quadratic class-number congruence. It yields 2,242
additional exact products relative to our and the external catalogues.
It is not an asymptotic refutation.

## 1. One reflected input, one midpoint

Let a be positive and odd, p be an odd prime with p|a!+1 and
a<p. Put

    m=p-1-a,     q=2m+1=2p-2a-1.

By odd reflection, p|m!+1. If p>2a+1, then q>p; both m
and a are odd and q=3 mod 4. If q itself is prime, Wilson
only gives (m!)²=1 mod q. Its sign is given exactly by
Mordell's classical congruence, valid for primes q=3 mod 4,
q>3:

    m! = (-1)^((h(-q)+1)/2) (mod q),

where h(-q) is the class number of Q(sqrt(-q)), equivalently
the number of reduced primitive positive definite forms of
fundamental discriminant -q. See Cosgrave and Dilcher,
[The Multiplicative Orders of Certain Gauss Factorials](https://johnbcosgrave.com/media/files/multiplicative-final.pdf),
and the stated Mordell congruence in Sun,
[Quadratic residues and related permutations and identities](https://www.sciencedirect.com/science/article/pii/S1071579719300644).
Thus **if q is prime and h(-q)=1 mod 4**, then q|m!+1
and the composite pq is admissible.

This replaces the second arbitrary factorial-residue condition
by the primality of a linear form in p,a and a class-number sign.
It does not prove that these two last conditions occur often.

### Exact lower-bound criterion

For a fixed Q and H<=Q/2-1, count distinct (p,a) with
Q<p<=2Q, a positive odd <=H, p|a!+1, q=2p-2a-1 prime
and h(-q)=1 mod 4. Call this count M(H,Q). Then

    A(8Q²+1) >= M(H,Q).

Indeed p<q<2p<=4Q, so pq<=8Q². The product identifies its
two ordered primes p<q uniquely; then a=p-(q+1)/2 is recovered.
No loss arises from several witnesses. The finite theorem
midpointCount, with the modular midpoint condition as its
explicit hypothesis, and the reflection and injectivity lemmas
are machine-checked in MidpointCompletion1073.lean, standard
axioms only. Mordell's external theorem is not claimed to be
formalized in Lean. In the numerical evidence below all signs
are also verified directly, without invoking Mordell.

In particular, for H=floor(Q^(4/5)), a lower bound
M(H,Q)>=Q^(1/500) for unbounded Q would give an A(x) limsup
power exponent >=1/1000. A heuristic predicts H/log² Q
qualifying inputs: roughly H/log Q arbitrary odd small
factorial incidences, a new prime condition on q=2p-2a-1,
and a class-number sign. This is **only a heuristic**, including
the assumed absence of adverse correlations. Unlike the two
arbitrary-reflected-input approach, only one input factorial
needs the rare congruence. A lower bound for M on unbounded
scales is the remaining problem; neither primality of the
shifted label nor the required class number parity follows
from the input divisibility.

## 2. Exact class number computation and independent direct signs

For prime q>3, q=3 mod 4, every reduced positive definite
binary quadratic form (A,B,C) with discriminant -q satisfies
|B|<=A<=C, with the standard choice B>=0 on a boundary.
The only boundary with |B|=A is the principal form (1,1,(q+1)/4):
q=A(4C-A) and A<q force A=1. The boundary A=C would give
q=(2A-B)(2A+B), forcing A=1 then q=3, excluded. B is odd,
so B=0 is impossible. Primitivity follows from q prime.
Therefore

    h(-q) = 1 + 2 * #{ odd B>0,  B<A<=C,  4AC=B²+q }.

Also 3A²<=q. This means we need only positive odd
B<=floor(sqrt(q/3)). Write B=2t+1 and sieve the integers

    C_t=(q+(2t+1)^2)/4.

For each odd prime ell<=floor(sqrt(q/3)), use Tonelli-Shanks
to find the at most two roots B²=-q mod ell; convert them to
two progressions in t, and divide C_t by ell repeatedly.
For ell=2 divide directly. All remaining factors after sieving
are prime or 1, because sqrt(C_t)<=floor(sqrt(q/3)).
For each t count divisors A of C_t in B<A<=sqrt(C_t).
This counts every reduced nonprincipal positive-B form
exactly once; doubling and adding one gives the exact
class number. The sieve visits only order sqrt(q) form
parameters rather than q/2 factorial steps; we make no
unqualified complexity claim about its modular-root routine.

In class_number.cpp the above integer enumeration computes
all 6,998 candidate class numbers. Independently,
check_midpoints.cpp verifies the input prime divisibilities
and computes m! mod q directly, without using class numbers.
Its exact integer Barrett multiplication takes the high word
of x*floor(2^64/q) for a fitting 64-bit product x, then subtracts
q if necessary. The estimated quotient is the true quotient
or one less, since x<2^64, so each reduction is exact. The
code asserts the product bound and verifies additionally by
ordinary division at small q. No floating-point modular
reduction or probable-prime decision is used.

## 3. Complete candidate scan of the pinned positive incidences

Source: Bhav Jain's AI-assisted and unrefereed
[aiXiv:2612.04324](https://aixiv.online/abs/2612.04324)
data at
[GitHub commit f43c20a22a654d3e85a3ccdf5ce332f817278532](https://github.com/BhavJain07/open-problems-results/tree/f43c20a22a654d3e85a3ccdf5ce332f817278532/results/erdos-1073).
The raw files and hashes were documented and the 29,985
positive products independently checked in our prior stage.
We do not claim independent exhaustive completeness of that
external catalogue, and copy no raw external data here.

Within its 251,638 incidence entries, 50,254 have positive
odd input a, odd p and p>2a+1. Form q=2p-2a-1. Independent
Python prime selection and deterministic C++ trial division
over *all* eligible inputs agree on 6,998 distinct prime
candidates, with no numerical q cutoff beyond the original
source. Every candidate input is then independently validated
by trial division of both primes and direct a! mod p. All
6,998 midpoint direct signs agree exactly with the separately
computed reduced-form class number signs.

Results:
- 3,534 negative midpoint signs, hence 3,534 distinct
  admissible semiprimes (the remaining 3,464 have +1).
- 2,242 of these are absent from our combined previous
  positive list (which includes the external catalogue
  and the earlier 226 reflected products). All are >10^12.
- 4,441 distinct prime labels participate in the added
  products.
- Direct checker: 1,205,011,394 original modular steps and
  25,693,900,830 midpoint modular steps; all signs agree
  with the class enumeration.
- Largest addition: **2,189,670,977,063,186,717** =
  1,046,344,171 * 2,092,687,127. The initial odd input is
  just a=607; m=1,046,343,563 and h(-q)=39,785.
  We additionally computed m! mod the full composite
  directly and checked that it is -1.

For the 2,242 additional products, exact integer exponent
comparisons give the number with short initial input:

| input cutoff | products |
|---|---:|
| a<=p^(1/4) | 2 |
| a<=p^(1/3) | 5 |
| a<=p^(1/2) | 38 |
| a<=p^(2/3) | 258 |
| a<=p^(3/4) | 533 |
| a<=p^(4/5) | 848 |

These are positive finite examples, not estimates of asymptotic
density. The number 2,242 is new *relative to the combined
finite catalogue*, not a claim of first discovery in the
literature.

## 4. Stronger finite certificates

Adding 2,242 distinct products to the verified union of 31,428
gives **33,670 distinct admissible composite integers**.
They are a lower certificate, not an exact A(x) census.
Testing every count-change endpoint with the strict A(x)
convention and integer exponent comparisons proves

    A(x) >= x^(1/4)    for every real 10^4 <= x <= 2^60;
    A(x) >= x^(5/22)   for every real 2^42 <= x <= 2^66.

Also, monotonicity and the same finite certificate extend the
weaker x^(1/5) bound through 2^75 from 2^42. These are finite
statements only; they imply nothing about unbounded scales.

## 5. Reproduction

Fetch pinned external incidence data as in the previous
reflected stage (and obtain the prior verified_external.tsv
positive certificate using check_external.cpp there).
Then run in this directory:

    g++ -O3 generate_candidates.cpp -o generate_candidates
    ./generate_candidates ../research-2027-01-01-reflected-collisions/inc_1e12.txt >candidates.tsv
    g++ -O3 -march=native -fopenmp check_midpoints.cpp -o check_midpoints
    OMP_NUM_THREADS=8 ./check_midpoints candidates.tsv >midpoint_signs.tsv
    g++ -O3 -march=native -fopenmp class_number.cpp -o class_number
    OMP_NUM_THREADS=8 ./class_number candidates.tsv >classes.tsv
    python3 analyze_midpoints.py
    g++ -O3 check_largest.cpp -o check_largest
    ./check_largest

The new output file new_midpoint_pairs.tsv contains columns
u,m,p,q,a,exact_class_number. The logs show the complete
candidate counts and exact agreement. The source of all
candidate inputs is the pinned external dataset; the new
constructed positive certificate and code are supplied here.
Compile the earlier HalfCenter1073 and ReflectedCollisions1073
modules to oleans on LEAN_PATH, then use Lean 4.24.0 with
mathlib v4.24.0 on MidpointCompletion1073.lean.

The next analytical question is not a request for another
finite scan: obtain a polynomial lower estimate for the odd
small inputs whose prime factor p has a prime midpoint
completion q with class number 1 mod 4, or find a way around
this sign restriction. No asymptotic conclusion or human
review is claimed.
