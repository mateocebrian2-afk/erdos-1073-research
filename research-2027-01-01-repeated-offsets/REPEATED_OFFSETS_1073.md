# Close repeated midpoint hits: polynomial cutoff and a rigorous obstruction

1 January 2027 — partial work on [Erdős #1073](https://www.erdosproblems.com/1073).
This tests whether the midpoint construction of PR #26 can force
prime anchors by combining two nearby offsets, while simultaneously
removing the problem of an uncontrolled large prime factor.
It establishes a polynomial cutoff conditional on a second hit, a
uniform triple obstruction, and a complete finite gcd experiment.
The experiment is negative as a route to new semiprimes.

## 1. Exact elimination of the large-prime cutoff for repeated offsets

Retain the notation R_k=(2k-1)!!, D_k=(-1)^(k+1)R_k^2-4^k
from [the midpoint construction](../research-2027-01-01-half-center/HALF_CENTER_1073.md).
Let q=2m+1 be an odd prime, 0<k<k+h<m, h positive and even,
and m+k even. Write

    P_h(k) = product_{j=1}^h (2(k+j)-1).

Then R_(k+h)=R_k P_h(k). If q|D_k, the central factorial
identity gives the **exact equivalence**

    q|D_(k+h)  iff  P_h(k)=+2^h or -2^h (mod q).

Indeed the factor (-1)^(k+1) is unchanged because h is even;
after substituting R_k^2 from D_k, cancel the nonzero power of
2 modulo q to obtain P_h(k)^2=4^h. This is equivalent to the two
signs in the field. Therefore *all* potential repeated primes
q divide one of the two integer gcds

    gcd(|D_k|, P_h(k)-2^h),   gcd(|D_k|, P_h(k)+2^h).

For k>=1 the two second arguments are positive. For fixed h
we obtain the finite polynomial upper cutoff

    q <= P_h(k)+2^h < 2(2(k+h))^h,

irrespective of how large |D_k| is. For h=2 the two polynomials
are explicitly 4(k+1)^2-5 and 4(k+1)^2+3. This is a new way to
remove the size issue *conditional on a repeated hit*, not a
proof that such hits occur often. The exact equivalence is
formalized as repeatedNormIff in RepeatedOffsets1073.lean.

For a fixed q, the sign of the central factorial is still not
predicted. However the two-offset ratio +1 or -1 gives the exact
relative sign of R_k/2^k and R_(k+h)/2^(k+h). Use the two sign
sets from PR #26: if each contains at least one prime anchor,
one gets a witnessed composite product, even when no individual
offset has both anchors prime. For every fixed h a power lower
bound on qualifying (q,k) with k<=K, after deduplicating the
products, would give a polynomial cutoff. The existence of such
a lower bound remains unproved.

## 2. A global restriction on three close norm hits

If q divides the norms at k,k+h,k+h+l, where h,l are positive
even integers, then it divides

    Res_X(P_h(X)-s*2^h, P_l(X+h)-t*2^l)

for some signs s,t in {-1,+1}. Unlike a heuristic frequency
argument, this is a fixed integer independent of k.

**Nonvanishing for all even h,l>=2.** Divide the first polynomial
by 2^h and set F_h(z)=product_{j=1}^h(z+j-1/2).
For h>=4, whenever Re(z)>=-1/8,

    |F_h(z)| >= product_{j=1}^h(j-5/8) > 1,

because already the first four factors have product 16929/4096>1.
The identity F_h(-h-z)=F_h(z) then puts every root of F_h(z)=s
in the strict vertical strip -h+1/8<Re(z)<-1/8.
When h=2 the explicit roots are -1+/-sqrt(5)/2 for s=+1
and -1+/-i sqrt(3)/2 for s=-1. All have
-2-1/8<Re(z)<1/8. Thus the root strips for consecutive
blocks cannot overlap when at least one length is >=4:
if h=2, the second block's roots lie strictly left of -h-1/8;
if l=2 and h>=4, its roots lie strictly left of -h+1/8.
For h=l=2 the explicit root sets are disjoint after translating the
second by -2 (the real roots could coincide only if sqrt(5)=2).
Both polynomials have no common complex root. This proves their
resultant is nonzero for every sign pair.

The coefficient l1 norms are at most 2(2(h+l)+1)^h and
2(2(h+l)+1)^l. Hadamard's inequality for the Sylvester matrix
therefore gives the elementary bound

    q <= |Res| <= 2^(h+l) (2(h+l)+1)^(2hl).

In particular, for both gaps <=H, primes exceeding
2^(2H)(4H+1)^(2H^2) cannot have a triple with these gaps.
This is a deterministic limitation of the close-repetition
strategy. It does not force any double hit.

For h=l=2 there is a stronger direct field calculation:
with x=2k+4 the two ratios imply
((x-3)(x-1))^2=((x+1)(x+3))^2=16. The four sign combinations
reduce to 1=0, 4=0 or 7=0 in the residue field, impossible for
q>7. This algebraic theorem is checked in Lean.

**Exact global exclusion for h,l in {2,4}.** We computed the
sixteen integer resultants, factored them completely with
deterministic primality checks on their (small) factors, and
independently reproduced each determinant by the Bareiss
algorithm. The only possible odd prime labels are

    3, 7, 11, 19, 23, 31, 89, 199, 239, 1423.

For each candidate, exhaustively test k in the allowed range
0<k<k+h<k+h+l<(q-1)/2, with correct parity. None has all
three norm hits. This establishes globally, not merely below
the k scan bound, that such triples cannot occur.
The generated Bezout identities in TripleShort1073.lean are
a second algebraic certificate for the finite prime set;
the final finite search is expressed as a Boolean certificate.

The same independent Bareiss and direct-residue check also excludes
(h,l)=(2,6) and (6,2) globally. The additional eight resultants
have no prime factors larger than 19,219; the small Bezout
reduction gives the same odd prime labels. The script factors the full resultants and tests each
possible odd prime as above. These two extra gap patterns are
covered by the written/computational proof, not by the Lean theorem
noTripleShort, whose statement is restricted to {2,4}.

## 3. Complete double-offset scan, without a q cutoff

For 1<=k<=32768 and h=2,4,...,32, compute the two gcds
in section 1. This is 524,288 pairs of input offsets and
1,048,576 exact gcds. Unlike the prior scan of q<=2^24,
there is **no additional cutoff on q**, since the two small
polynomials already restrict every possible label.
Two independent implementations (V8 BigInt and GMP, which
computes the power of 2 modulo each polynomial independently)
give the same 47 nonunit gcd records, exactly.
Every gcd is itself prime, checked by trial division.
After enforcing q>2(k+h)+1 and parity, only 14 triples
(q,k,h) survive, at 10 distinct primes; the largest is 91,309.
The joint sign grouping forces 5 distinct semiprimes, versus
4 from the individual both-anchor test, with actual signs
giving six verified products. The one strict gain of the
joint grouping is q=61: offsets 12,14,22 produce sign sets
{19,17} and {43,53}.

All **six** semiprimes are already in the earlier positive
Wilson union. There are no new products relative to that
union. The double-offset route demonstrably removes an upper
size bound but is much too sparse in this tested range;
it should not replace the more productive single-norm
or direct Wilson cofactor target without a new lower-bound
mechanism. The finite experiment does not prove asymptotic
sparsity for every possible growing h or k.

## 4. Reproduction

From this directory:
    g++ -O3 repeated_gcd.cpp -lgmpxx -lgmp -o repeated_gcd
    ./repeated_gcd 32768 32 >gmp_gcd.tsv
    node scan_reference.js >js_gcd.tsv
    python3 check_gcd.py
    python3 triple_small.py
    python3 gen_short_lean.py

Use Lean 4.24.0 and mathlib v4.24.0; compile
HalfCenter1073.lean (from the previous directory) to an olean,
then RepeatedOffsets1073.lean to an olean, then TripleShort1073.lean,
with those two local module directories on LEAN_PATH.
The two base algebraic theorems use only standard Lean axioms;
the generated global exclusion uses a native_decide finite certificate.
See logs for exact compiler results. No human peer review or
claim of novelty in the literature is made.

Conclusion: the remaining decisive difficulty is an unconditional
lower bound on actual moderate factors for single offsets with
prime anchors. Neither recurrence nor a more precise estimate
of the number of admissible sign sets resolves that.
