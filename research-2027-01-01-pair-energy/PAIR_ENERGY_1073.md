# Erdős 1073: reduction to the two-prime layer, with the same growth exponent

**Status:** consolidation and independent Lean verification of a reduction already recorded in our [PR #16](https://github.com/mateocebrian2-afk/erdos-1073-research/pull/16) (26 December 2026), not a newly discovered reduction or resolution of the Erdős question. The decisive asymptotic estimate for the two-prime layer is still open. No random-residue or class-number hypothesis is used.

## 1. Statement

Let `F` consist of the integers u >= 2 dividing n!+1 for at least one n >= 1. Let `A(x)` count the composite elements of F below x as in Erdős #1073, and `B(x)` count those with exactly two prime factors counted with multiplicity. In particular a prime square is in the two-prime layer. Put
```
alpha(F) = limsup_{x -> infinity} log(max(1,A(x)))/log x,
beta(F)  = limsup_{x -> infinity} log(max(1,B(x)))/log x.
```
**Theorem.** alpha(F) = beta(F). More strongly, for each real s>0,
```
D_B(s) = sum_{e in F, Omega(e)=2} e^{-s} < infinity
   iff
D_A(s) = sum_{u in F, Omega(u)>=2} u^{-s} < infinity.
```
This holds for *every divisor-closed family of positive integers* (closure for divisors >=2 suffices). Thus the original subpower assertion is equivalent to the two-prime-layer subpower assertion. No separate asymptotic estimate for triples or for higher prime-factor counts is required. Prime squares must either be counted or bounded separately.

## 2. Finite triangle estimate

For a finite set of prime labels P, define a symmetric matrix
```
w(p,q) = (p q)^(-s/2) if pq belongs to F, otherwise 0.
S = sum_{p,q in P} w(p,q)^2,
T = sum_{p,q,r in P} w(p,q) w(q,r) w(r,p).
```
Allow loops precisely when p^2 belongs to F. If a valid u=pqr has repeated prime factors, every pair of occurrences, including the repeated pair, is a genuine divisor of u. All three required entries therefore exist; the triangle weight is u^{-s}. Each distinct admissible triple product gives at least one ordered triple, and no ordered triple represents two products. Extra triangles are allowed: they need not share one factorial witness.

The inequality T^2 <= S^3 follows from two finite Cauchy–Schwarz applications. Put R_p=sum_k w(p,k)^2, D_pq=sum_k w(p,k)w(q,k). Then D_pq^2 <= R_p R_q. By symmetry T=sum_pq w(p,q)D_pq. Thus
```
T^2 <= S * sum_pq D_pq^2
    <= S * (sum_p R_p)^2 = S^3.
```
Since all matrix entries are nonnegative, T <= S^(3/2). Each unordered pair has at most two ordered representations, while a loop has one. Hence S <= 2 D_B(s). Enlarging P through all primes and using monotonicity,
```
sum_{u in F, Omega(u)=3} u^{-s} <= (2 D_B(s))^(3/2).
```
That is the bridge: triples need not be investigated independently. `PairEnergy1073.lean` checks the finite Cauchy–Schwarz inequality and divisibility transitivity; the Euler-product and limiting steps below are given in ordinary mathematics, not claimed as a complete Lean formalization. Lean 4.24.0 / Mathlib v4.24.0 verified both triangle formulations at commit a912f93867995c3561527efb8ceadb369f1e690c in [CI run 53165324147](https://github.com/mateocebrian2-afk/erdos-1073-research/actions/runs/53165324147); the axioms are propext, Classical.choice, Quot.sound, with no sorryAx. The divisibility lemma uses propext only.

## 3. All higher multiplicities

Order the prime-factor occurrences of any u in F. If Omega(u) is even, group adjacent occurrences into pairs. If odd (and >=3), group the first three into a triple, then group the rest into pairs. Each block is itself in F by divisibility closure. Consequently every composite u in F is a product of an arbitrary multiset of admissible semiprimes and at most one admissible triple. The possible multiplicative representations may include invalid products and repeats. This only enlarges the sum of nonnegative weights. The geometric series for each semiprime allow repeated blocks, including prime squares. If D_B(s)<infinity, then
```
D_A(s) <= (1+(2 D_B(s))^(3/2)) * product_{e in F, Omega(e)=2} (1-e^{-s})^{-1}
       <= (1+(2 D_B(s))^(3/2)) * exp(D_B(s)/(1-4^{-s})) < infinity.
```
The last inequality uses e>=4 and -log(1-t)<=t/(1-t), with 0<=t<=4^{-s}<1. For a finite cutoff the same inequality applies to truncated sums using only e<x: each block of any u<x is <=u<x; extend finite sets of edges and triple products only after establishing the finite inequality. The converse follows from B being a subset of A.

For any set of integers the limsup counting exponent is the abscissa of convergence on positive s: if counting is O(x^c) with c<s, sum over dyadic intervals to prove convergence; if the sum at s converges then counting <= x^s times that sum. This proves equality of exponents, including the case zero. The statement says nothing about whether the common exponent is positive. For a refutation with exponent epsilon, it is enough to find a sequence of unbounded x with B(x)>=x^epsilon; conversely any positive lower limsup on A forces an equally large lower limsup on B. In particular the focus on two primes is justified with *no exponent loss*. To separate distinct-prime products and squares write B=B_distinct+B_square: its exponent is the maximum of their exponents, since max <= B <= 2 max.

## 4. Data check (not an asymptotic argument)

The independent published Jain list to 10^12, pinned commit f43c20a22a654d3e85a3ccdf5ce332f817278532, contains 29,985 positive entries. Factoring these rows gives:
- Omega=2: 29,765 (including 7 square loops);
- Omega=3: 208; Omega=4: 11; Omega=5: 1.
- 40,155 prime vertices; 59,523 ordered edges.
- 700 pair-of-occurrences checks across all 220 higher products; none missing from the semiprime list.
- 3,104 graph triples with repetitions, of which 230 have product <=10^12; exactly 208 of those are in the input list. The 22 others are simply not present in the list (no assertion of invalidity is based solely on absence).
- At s=1/4 the floating-point illustration yields D_B=76.5875 and the weight of the 208 listed triples 1.57312, versus the universal triangle upper bound 1895.755. This is intentionally a coarse bound and not a numerical estimate of the full infinite sum.

The input's positive witnesses were independently checked in PR #29; the present audit tests the structural pair closure, not the completeness of the external enumeration.

## 5. Updated cross-check / attribution

A further exact two-column join against the independent December 22 external catalogue below 10^14 ([pinned list](https://github.com/jrusakie/erdos-1073/blob/d632a1d82390c5ff7001253f65447a0f57406ad8/data/list_100000000000000.txt), blob 1a119d7489d9ca1e23f02cf0edb879c571498ab9; [submission](https://erdosproblemaday.com/submission/xwnxwp)) found all 2,321 in-range additions from our PRs #29–#31 with the very same witness: 226, 1,999, and 96 respectively. The 243 remaining PR #30 entries are above that external list's cutoff, not necessarily previously unknown. This is independent agreement for finite positive certificates, not human peer review or completeness. The largest product 2189670977063186717 has witness 1046343563, not the starting incident index 607; the latter supplies only one prime factor. The sign-free implication in PR #31 compiled successfully in [CI run 53163662554](https://github.com/mateocebrian2-afk/erdos-1073-research/actions/runs/53163662554).

## References and scope

- Original problem: https://www.erdosproblems.com/1073
- Prior public reductions, including the separate triple-series hypothesis, are summarized in https://proofxiv.org/problems/erdos-problem-1073-erdos-1073 (the triangle argument here eliminates the independent triple hypothesis). See the primary [Munkhammar reduction PR #143481](https://github.com/lefttosolve2/open-math-agents/pull/143481), merged December 3, 2026: it reduces the complementary case to separate square and triple inverse-power series by considering cubes in a multiplicative closure. The triangle inequality here implies its triple-series hypothesis whenever the distinct-pair and square series both converge at the same s. Our direct block argument additionally keeps the exponent unchanged. No claim of historical priority.
- Jain dataset: https://github.com/BhavJain07/open-problems-results/blob/f43c20a22a654d3e85a3ccdf5ce332f817278532/results/erdos-1073/data/u_1e12.txt
- Jain preprint: https://aixiv.online/abs/2612.04324

**Next objective:** a power lower bound for pair collisions, or for admissible squares, on unbounded scales. The reduction does not supply such a bound, but rules out the need for independently proving or disproving a separate triple/higher-multiplicity scenario.
