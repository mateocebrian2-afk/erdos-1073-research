# Variable-offset Gaussian and Eisenstein norm parameterization

Follow-up to PR #48. The aim is to replace the fixed quadratic
prime pair q=a²+64, p=(a²+61)/2 by a variable-offset construction.
We obtain exact root filters for every offset, reversible norm
equations, and a quantitative upper bound for the candidate supply
at the logarithmic transition. The final signs and a power lower
bound on qualified pairs remain open.

## 1. Quarter-index root filter without a fixed quadratic pair

Take any prime q≡1 mod 4, q=a²+b² with b positive even, m=(q−1)/4.
By the Gauss trace identity in PR #48, (2b(m!)²)²≡1 mod q.
Write n=m±h with 1≤h≤m−1, and

    D_h=prod_{j=1}^h(4j−3),
    E_h=prod_{j=1}^h(4j−1),
    K_h=16^h.

Then the following filters are **necessary and sufficient** for
the weaker condition (n!)⁴≡1 mod q:

* below, n=m−h: q | 2b D_h² − e K_h for some e=±1;
* above, n=m+h: q | 2b K_h − e E_h² for some e=±1.

Indeed, (m!)²=(n!)² D_h²/K_h below, or
(m!)²=(n!)² K_h/E_h² above. These denominators and b are
nonzero modulo q. The Gauss identity then implies that (n!)²
is a sign precisely when the displayed coefficient ratio is a
sign. The proof does not choose the actual root of unity.

Restrict to odd n and put p=2n+1=(q+1)/2±2h. If p is prime,
p≡3 mod 4 and its midpoint factorial n! is a sign.
A pair passing BOTH exact negative-sign tests at p and q yields
a semiprime pq dividing n!+1. Unlike the previous exceptional
family, q ranges over all primes ≡1 mod 4 and p is a shifted
linear form in q and h. No infinitude of two fixed quadratic
prime values is required to define the candidate family.

For q≤X and 1≤h≤H≤m−1 the weaker filter costs O(H) modular
multiplications per q, versus O(q) for computing an entire
factorial table. The Gaussian norm parameter b can be
precomputed by traversing the O(X) lattice points a odd,
b even, a²+b²≤X, retaining prime norms. This gives
O(X loglog X+XH/log X) sieve/recurrence operations plus direct
factorial verification only at the retained candidates.
This is a filtering algorithm, not a prime-density result.

## 2. Reversible Gaussian circles

Put (U,C)=(D_h²,K_h) below and (K_h,E_h²) above.
The root condition is 2bU-eC=kq for an integer k.
For k≠0 and q=a²+b² this is equivalent to

    (ka)²+(kb−U)² = U²−keC.                              (G)

Proof: the difference of the two sides equals
k(k(a²+b²)−2bU+eC). Thus from h,k,e one may enumerate
representations x²+y²=U²−keC and reconstruct
a=x/k, b=(y+U)/k when both are integers. Retain the norm q
if it is prime, with appropriate parity, range, and actual
signs. No polynomial-prime conjecture is used in this
reconstruction. For the lower side k≡0 mod 4 (b even,
C multiple of 16, q odd); for the upper side k is odd.
The branch k=0 is precisely the h=1, b=8 exception below
identified in PR #48, and cannot occur above or for h≥2 below,
by the mod-5/parity arguments there.

## 3. Reversible Eisenstein circles

Take prime q≡1 mod 3, q=3m+1, 4q=L²+27M² with L≡1 mod 3.
By the Jacobi trace identity L(m!)³=1 modulo q.
For n=m±h define A_h=prod(3j−2), B_h=prod(3j−1) for
1≤j≤h, C_h=27^h. Put (U,C)=(A_h³,C_h) below and
(C_h,B_h³) above. The condition (n!)³≡±1 is equivalent to

    e L U − C = kq,   e=±1.

For every h≥1, k=0 is excluded by reduction modulo 3.
Set x=k²q+kC−2U² and y=kUM. Since
(kq+C)²+27U²M²=4U²q, we get

    x²+27 y² = 4U²(U²−kC).                                (E)

This transformation is reversible for k≠0: the difference
of the sides equals k²[(kq+C)²+27U²M²−4U²q].
From a representation, q=(x+2U²−kC)/k²,
L=e(kq+C)/U, M=y/(kU). Require integral parameters,
the stipulated norm/primary trace condition and primality.
Then the Jacobi congruence yields exactly the weaker
sixth-root condition at the displaced index.
Again, neither sign of the desired factorial is assumed.

## 4. A quantitative limitation on the logarithmic transition

For fixed c>0 and X→∞, restrict q∈[X,2X] and
1≤h≤c log X/loglog X. Throughout this section count ONLY
nonzero k, so the exceptional exact quadratic families
are not silently counted in the bound.

For fixed h,k,e, the number of representations in (G) is
at most 4 τ(N) when N=U²−keC>0, by the usual factorization
in the Gaussian integers. For (E) with N=4U²(U²−kC)>0,
x+3y sqrt(−3) lies in the Eisenstein integers and has norm N,
so there are at most 6 τ(N) such representations. In either
Euclidean integer ring, each split prime power of exponent
f has f+1 allocations, inert/ramified primes contribute at
most one, and the units give the factor 4 or 6. If N=0
there is one representation, and if N<0 none. The reconstruction
maps to at most one q for each representation and fixed h,k,e.

Since the products have h factors O(h),
D_h²,E_h²≤X^(2c+o(1)), A_h³,B_h³≤X^(3c+o(1)),
while K_h,C_h≤X^o(1), uniformly over this range.
The exact relations and the bounds |b|≤sqrt(q), |L|≤2sqrt(q)
give an upper bound on |k| of O(U/sqrt(X)+C/X).
All the positive represented integers N in (G), (E) are
≤X^O_c(1), so the classical elementary divisor bound
τ(N)=N^o(1) gives X^o(1) representations per quotient,
uniformly including small N.

Summing over the O(log X) offsets and the possible signs and
integer quotients gives the following unconditional bounds on
the number of (q,h) root candidates with k≠0:

| rational position | side | count upper bound |
|---|---|---|
| quarter | below | X^{max(0,2c−1/2)+o(1)} |
| quarter | above | X^{max(0,2c−1)+o(1)} |
| third | below | X^{max(0,3c−1/2)+o(1)} |
| third | above | X^{max(0,3c−1)+o(1)} |

This strengthens the zero-free windows of PR #48 in a useful
direction. At the transition constants c=1/4,1/2,1/6,1/3,
respectively, not even a positive *power* number of nonexceptional
root candidates can accumulate. Counting actual negative signs or
requiring the second prime can only decrease these counts.
For instance to get X^δ nonexceptional lower-quarter witnesses
by this route, one must go at least to c≥1/4+δ/2; the bound
does not say that this is sufficient.

Consequently, a proof of the desired polynomial lower bound
must attack offsets substantially beyond the critical logarithmic
range (or the exceptional exact quadratic families). Merely
improving fixed-offset searches at the critical edge cannot work.
The norm parametrization opens a different search/analytic
problem over the variable quotient k, but an asymptotic lower
bound for reconstructed prime norms and actual signs is absent.

## 5. Exact independent audit

The modular root filter on all q≡1 mod 4, 13≤q≤10^6,
1≤h≤min(256,m−1), both sides, odd n=m±h and prime p=2n+1
checks 1,682,251 actual prime anchor pairs. It retains 196
fourth-root candidates, of which 32 satisfy the true negative
sign at q and 17 also at p. All 17 products have h>1,
so none uses the exceptional fixed family q=a²+64 with h=1.
Examples: q=6397, p=3191, n=1595, h=4 below;
q=291833, p=145931, n=72965, h=7 above, giving
u=42,587,481,523. These are exact positive certificates,
not a new-to-catalogue claim. The modular sieve was compared
against direct full factorial computation for 85,164 displaced
quarter-index checks at q≤3000, confirming both directions.
A further 33,924 third-index checks and 152 nonzero Eisenstein
norm reconstructions were audited, plus 186 nonzero Gaussian
norm reconstructions. The two sign tests use exact modular
multiplication; no randomness assumption enters the data.

The Lean file verifies forward/reverse algebraic norm identities,
trace recovery, and abstract field equivalences reducing root
tests to coefficient equality/sign equality. The Gauss/Jacobi
external input and the standard divisor-counting asymptotics
are written mathematical deductions, not Lean-formalized.
No claim of a solution, independent human review, or
positive power growth is made.
