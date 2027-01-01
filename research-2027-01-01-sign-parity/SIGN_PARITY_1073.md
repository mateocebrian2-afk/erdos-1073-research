# Midpoint sign: exact parity decomposition, a sign-free test, and reverse completions

1 January 2027 — partial research on [Erdős #1073](https://www.erdosproblems.com/1073).
The preceding [midpoint stage](../research-2027-01-01-midpoint-completion/MIDPOINT_COMPLETION_1073.md)
found 2,242 new semiprimes using the class number sign of a prime q=2m+1.
We explicitly test two ways of removing or simplifying that sign.
Neither yet gives the needed asymptotic lower bound.

## 1. A sign-free condition using Wilson's endpoint

Let p,q be distinct primes, a,m positive odd integers with
m+a=p-1, q=2m+1>p, and p|a!+1. Put R_a=(2a-1)!!.
By odd reflection p divides both m!+1 and (m+a)!+1 (the
latter is Wilson's endpoint p-1). The upper-half identity gives

    (m+a)! 2^a = m! R_a (mod q).

If q|R_a+2^a, the two factorial residues m! and (m+a)!
are opposite. Since m is odd and q=2m+1 is prime,
(m!)²=1 modulo q. Thus exactly one of these two residues
equals -1 and **pq divides one of m!+1, (p-1)!+1**.
No class-number sign is needed. The prime bound q<2p
is automatic, and (p,q) uniquely recovers a.

This is an exact sufficient criterion, but adds a second
small-product congruence. We tested it exhaustively on the
6,998 prime candidates of PR #30. The integer recurrence for
R_a mod q and an independent modular power of 2 test both
possibilities R_a=±2^a. There were **zero** hits for either
sign in this finite list (1,205,018,392 small-product steps).
Thus replacing the class-number sign by this stronger
condition is not numerically favorable. The written proof
above is unconditional; the accompanying Lean implication
is submitted for checking by a separate pinned-version CI job.

## 2. Exact parity reduction to a thin reduced-form strip

Let q>3 be prime, q=3 mod 4, L=floor(sqrt(q)/2),
U=floor(sqrt(q/3)). Denote its midpoint sign by sigma(q).
By the classical Mordell congruence,

    sigma(q) = (-1)^((h(-q)+1)/2).

As in PR #30, h(-q)=1+2N(q), where N(q) counts
positive odd b<a<=c with b²+q=4ac. The only boundary
reduced form of prime discriminant -q is the principal form
(1,1,(q+1)/4); an a=c boundary would force q=3.
All nonprincipal forms occur in pairs with b of opposite
sign. In particular a<=U.

For 2<=a<=L, c>=a is automatic since 4a²<=q. Put
b=2t+1. The divisor condition is

    t²+t+(q+1)/4 = 0 (mod a).

The involution t -> a-1-t pairs the roots modulo a.
No root is fixed: a fixed root would give b=a and a|q,
contradicting 1<a<q. Exactly one of each pair has 0<b<a.
For an odd prime ell|a the quadratic has two roots when
(-q/ell)=1 and none otherwise; the two roots are simple
and lift uniquely through all powers of ell. For ell=2
there are two simple roots exactly when q=7 mod 8.
The Chinese remainder theorem then gives either zero
roots or 2^{omega(a)}, where omega(a) is the number of
distinct prime factors. Half of this number is odd
only when a is a prime power and its prime splits.
Quadratic reciprocity identifies the splitting symbol
with (ell/q), including ell=2.

Define
- B(q): number of prime powers ell^e<=L (e>=1) with (ell/q)=+1;
- C(q): number of positive reduced forms in the remaining
  narrow strip L<a<=U, namely odd 0<b<a, q+b² divisible
  by 4a, and q+b²>=4a².

It follows rigorously that

    N(q) = B(q)+C(q) (mod 2),
    sigma(q) = -(-1)^(B(q)+C(q)).

Equivalently, writing P(L)=number of prime powers <=L
and M_L=lcm(1,...,L), we obtain

    sigma(q) = -(-1)^(P(L)+C(q)) (M_L/q).

Indeed M_L is the product of ell over all prime powers
ell^e<=L, and each split power contributes (-1)
rather than its character value. This is a parity-only
formula; no full class-number calculation is required.
It is **not** a proof of class-sign equidistribution.

The bulk term is a quadratic character of an explicit
integer, but its squarefree kernel contains every prime
in (L/2,L]. By the prime number theorem the log of this
kernel is at least (1/2+o(1))L; its conductor is not a
fixed or polynomial-size modulus in q. Moreover the
boundary strip correction does not disappear. Thus
neither a small-modulus sieve nor discarding the
correction is justified.

### Exact checks

An independent integer evaluation of B and C for all
6,998 PR #30 prime candidates (6,869 distinct q) gives
exactly 3,534 negative signs, the previous independently
computed total. The sign of every one of the 2,242 prior
new positive products agrees row by row. The additional
lcm-character formula was checked by modular exponentiation
for every distinct q. The joint parity counts are:

| B mod 2 | C mod 2 | count |
|---:|---:|---:|
| 0 | 0 | 1778 |
| 0 | 1 | 1766 |
| 1 | 0 | 1698 |
| 1 | 1 | 1756 |

Every one of the eight combinations of q mod 16 and
B mod 2 contains both midpoint signs. For example q=5779
and 6211 both are 3 mod 16 and have B=6, but their strip
counts are 0 and 1, respectively. Their directly computed
half-factorial residues are 5778 and 1. Thus even the
bulk count, not just its parity, together with q mod 16
does not determine the sign. We also independently
checked the parity formula and direct sign for all 618
primes q<=10000 with q>3, q=3 mod 4. No discrepancy.
The calculation is an arithmetic check, not a proof of
a limiting frequency for any of the four parity cells.

## 3. Complete the other midpoint side

The preceding stage required p<q=2(p-1-a)+1. Reflection
also works when p>q, in which case the same midpoint
condition at the smaller q completes the product.
The sorted product determines the two primes and,
on this fixed side, a uniquely. We checked the discarded
side of the pinned external incidence catalogue:
3,880 prime candidates p>q>3, of which 187 have pq>10^12.
Direct modular evaluation of both the original odd input
and the midpoint gives 96 negative signs among those
187; all 96 products exceed the external cutoff and
are absent from our combined previous positive list.
Each was then independently checked at the full
composite modulus and its reflected witness using
integer modular multiplication (50,563,916 steps).
They increase the verified positive union from 33,670
to **33,766**. These are additions relative to the
specified catalogues, not a claim of global novelty.
This is a finite extension and does not resolve the sign
distribution.

## 4. Reproduction and epistemic scope

Input: Bhav Jain's external incidence catalogue pinned
at commit f43c20a22a654d3e85a3ccdf5ce332f817278532,
results/erdos-1073/data/inc_1e12.txt, linked and hashed
in the earlier reflected-collisions note. Run
`node audit_signs.js /path/to/inc_1e12.txt /path/to/this/repository`.
The original source is not copied. The script regenerates
the candidates, the parity counts, the opposite/same
short ratio checks and the reverse midpoint products.
For those new products it uses exact BigInt full-composite
verification. The file reverse_midpoint_new.tsv has columns
u,m,q,p,a (q<p). It includes only the 96 new certificates.

The finite computations were run independently in the
hosted JavaScript runtime because the cloud computer
was unavailable in this turn. They do not constitute
a machine proof of the whole parity decomposition.
The previous PR's midpoint and reflection implications
were already verified in Lean; the new sign-free lemma
is submitted to CI for compilation. Mordell's external
congruence and the reduced-form enumeration theorem
are explicit classical dependencies, not new Lean axioms.

The decisive unresolved task is finding a lower estimate for
the valid prime midpoint completions on unbounded scales.
The two tests above isolate the remaining sign obstruction;
neither establishes its distribution or a polynomial lower
bound for #1073.
