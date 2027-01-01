# Algebraic windows at rational factorial indices and a quarter-index family

Erdős #1073 — January 1, 2027. Instead of estimating the
signed Fourier sum in PR #47, this note uses the *absolute*
algebraic trace of a classical binomial coefficient. The outcome
is two growing zero-free windows, plus a small explicit exceptional
family admitting exact positive certificates. It is not a solution.

## 1. Classical trace identities

For prime q≡1 (mod 3), write q=3m+1 (m even) and
4q=L²+27M² with L≡1 mod 3. Jacobi's binomial congruence gives
binom(2m,m)≡−L mod q. Wilson reflection gives
(m!)(2m!)≡−1 mod q. Combining the two,

    L(m!)³ ≡ 1 (mod q).                                       (1)

For prime q≡1 (mod 4), write q=4m+1, q=a²+b² with b even.
Gauss's congruence gives binom(2m,m)≡±2a mod q (the sign is
irrelevant here), and ((2m)!)²≡−1 mod q by Wilson reflection.
Thus 4a²(m!)⁴≡−1. As a²+b²≡0, this implies

    (2b(m!)²)² ≡ 1 (mod q), hence 2b(m!)² ≡ ±1 (mod q).       (2)

The classical inputs are Theorems 1 and 4 (and (1.6)) in
J. B. Cosgrave and K. Dilcher, *Mod p³ analogues of theorems
of Gauss and Jacobi on binomial coefficients*, Acta Arithmetica
142.2 (2010), 103–118,
[primary paper](https://www.impan.pl/shop/en/publication/transaction/download/product/83968).
These inputs are not re-proved in Lean. In particular, (1)
fixes a signed algebraic trace, not just its absolute magnitude.

## 2. Zero-free windows about one third

For integer h≥1 with m±h in [0,q−1], let
A_h=prod_{j=0}^{h−1}(3j+1), B_h=prod_{j=1}^h(3j−1),
C_h=3^(3h). They satisfy A_h≡1 mod 3, 3∤B_h, 3|C_h.

Suppose ((m−h)!)³=e∈{1,−1} mod q. Since m≡−1/3 mod q,
the exact factorial recurrence and (1) imply

    q | e(−1)^h L A_h³ − C_h.

If |L| A_h³+C_h<q, this integer of absolute size <q must
vanish. But modulo 3 its left term is nonzero and C_h is zero.
Contradiction. The same argument for the upper index gives
q | e L C_h − B_h³, impossible when |L| C_h+B_h³<q, since
the first term is zero mod 3 and the second nonzero.

As |L|≤2 sqrt(q), A_h,B_h≤(3h)^h, and for
h≤c log(q)/loglog(q) one has (3h)^(3h)≤q^(3c+o(1)),
C_h=q^o(1), we obtain, for every fixed ε>0 and sufficiently
large prime q≡1 mod 3, the following uniform exclusions:

* 1≤h≤(1/6−ε) log(q)/loglog(q): ((m−h)!)³≠±1 mod q.
* 1≤h≤(1/3−ε) log(q)/loglog(q): ((m+h)!)³≠±1 mod q.

If a displayed window is empty the assertion is vacuous.
The same nonzero-offset exclusions reflect to the corresponding
opposite sides of 2m (the two-thirds index): Wilson reflection
preserves the set of sixth roots of unity. At exact m, if the
cube is a sign, (1) implies L=1 and the cube is +1 (q≥7).
This does not decide which cube root occurs, and the exact
two-thirds family was studied in the early PRs. The present
assertion is about *growing two-sided windows*, not that family.

## 3. Zero-free windows about one quarter

For h≥1 set D_h=prod_{j=0}^{h−1}(4j+1),
E_h=prod_{j=1}^h(4j−1), K_h=4^(2h)=16^h.
These products are odd, and 5|D_h if h≥2.

If ((m−h)!)⁴=1 mod q, (2) and the recurrence imply
q | 2b D_h² − e K_h for some e=±1. If
2|b| D_h² + K_h<q, the integer must vanish.
For h≥2, reducing modulo 5 is impossible because
D_h is divisible by 5 but K_h≡1 mod 5.

For the other direction, ((m+h)!)⁴=1 implies
q | 2b K_h − e E_h². If 2|b| K_h + E_h²<q,
vanishing is impossible by parity: E_h is odd.

Using |b|≤sqrt(q), D_h,E_h≤(4h)^h, K_h=q^o(1),
we have for every fixed ε>0 and all sufficiently large prime
q≡1 mod 4:

* 2≤h≤(1/4−ε) log(q)/loglog(q): ((m−h)!)⁴≠1 mod q.
* 1≤h≤(1/2−ε) log(q)/loglog(q): ((m+h)!)⁴≠1 mod q.

At h=0, 2b≡±1 would imply 2b=±1 if 2|b|+1<q,
impossible. At h=1 the exact small-difference condition
2|b|+16<q instead forces b=±8. Conversely, for b=±8,
(2) and m≡−1/4 imply ((m−1)!)⁴≡1. Therefore this
exceptional family is characterized by q=a²+64
for sufficiently large q, at the exact index n=(q−5)/4.
The exclusion windows reflect to three quarters by Wilson.

## 4. A genuinely different candidate construction

In the exceptional case q=a²+64 prime (odd a), n=(q−5)/4
is odd, so n+1 is not a Wilson prime. Instead take
p=2n+1=(a²+61)/2. If p is prime, p≡3 mod 4 and its
midpoint factorial is a sign by Wilson. The two exact tests

    n! ≡ −1 mod q     (one of four possible roots)
    n! ≡ −1 mod p     (one of two possible signs)

then imply pq | n!+1. If both primes exceed 5, necessarily 5|a:
if a²≡1 mod 5 then q≡0, if a²≡4 mod 5 then p≡0.
Thus one can enumerate a=5s with s odd. This is different from
the third-index quadratic family and requires no high-order
character-sum bound. The simultaneous quadratic-prime count
and the two sign conditions are, however, new open obstacles;
we do not assume Bateman–Horn or independence of signs.

Complete deterministic enumeration of a>0, a odd, q≤10^8
in this family, after the proved mod-5 restriction: 281 q-prime
parameters with 5|a, 46 simultaneous prime pairs, 9 satisfy the
q sign, and 4 satisfy both. The positive certificates are:

| a | n | p | q | pq |
|---:|---:|---:|---:|---:|
|1645|676521|1353043|2706089|3661454778827|
|2815|1981071|3962143|7924289|31397166191327|
|7345|13487271|26974543|53949089|1455252021041327|
|9715|23595321|47190643|94381289|4453913715078827|

The last two exceed 10^14. No claim is made that these products
are absent from any earlier positive catalogue. They establish
that this candidate mechanism has actual positive instances;
they do not establish polynomial growth.

If there were ≥X^δ positive parameters a≤X on unbounded
scales for fixed δ>0, then these pairs would give distinct
products pq≪X⁴, hence a positive counting exponent δ/4.
This is only a sufficient condition, not a result about its
asymptotic occurrence. The new exclusions justify avoiding
most bounded/logarithmic offsets; they do not themselves
give a lower bound for A(x).

## Verification

The Lean file formalizes the small-divisibility-to-equality
step, the mod-3/mod-5/parity contradictions, the exceptional
b=±8 case, and the mod-5 restriction on polynomial pairs.
The classical trace identities, factorial recurrence,
reflection and asymptotic window inequalities are mathematical
arguments in this note, not claimed as a fully formalized theorem.

The independent integer audit computes factorials directly
at all primes up to 12000 and checks 33904 displaced tests
and 3528 strict-window inequalities (711 third-index primes,
707 quarter-index primes). It also trial-divides both
polynomial primes and verifies the four positive certificates
by exact modular factorial multiplication. The latter uses
integer-valued Number operations only when n*q<2^53,
so every intermediate integer is exactly representable;
the final products are BigInt. The audited sample of
the positive family is deliberately limited: its purpose is
to verify the algebraic construction, not to infer asymptotics.
