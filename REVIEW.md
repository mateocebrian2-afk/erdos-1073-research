# Adversarial review, 23 December 2026

Before submitting Propositions B and C and the corollaries in FACTORIALS_MOD_P.md, we asked a separate Claude instance to act as an adversarial referee. It was told to try to refute each claim, to check every step, and to recompute numerically rather than trust our logs. It was not given our own assessment. Its scripts are not part of the repository; every check that is cited here has been redone in the repository's own code.

**Verdict of the review.** It found no fatal error. Proposition C was judged correct as stated, Proposition B correct as formally stated but meaningful only for a narrow formalization, and the corollaries correct up to minor quantifier slips. Every objection, and what we did about it, is listed below.

## Proposition C (the cube root $((q-1)/3)!$)

| Objection | Resolution |
|---|---|
| The unit index is always $Q_K=1$, so $N(T)=h^-(K)$. | Proved (3 is unramified in $K^+$, so $\varepsilon/3$ cannot be a square) and stated. |
| $B_{1,\varphi}$ is never defined; the Pólya series should be written $\sum_{n\ge1}$ and called conditionally convergent. | Done, with Washington's normalization. |
| Part (1) only restates $\chi(m!)=\prod\chi(a)$. Sharper: $T\equiv-\bar\chi(m!)\pmod3$. This fixes only *which associate* $T$ is, which $h^-(K)$ cannot see. So "cubic analogue of Mordell" and "Cohen–Lenstra type" claim too much. | Part (1) replaced by the congruence (and its general form for all $q\equiv1\bmod3$). The proposition is renamed "a Bernoulli-number criterion for the cube root", and the text says explicitly that it is not a class-number congruence. Added $h^-(K)\equiv1\pmod3$. |
| (Optional) Kummer's congruence gives $B_{1,\chi\psi}\equiv-B_{2,\chi}\pmod3$, so the condition lives on $L(-1,\chi)$ of the real cubic field. | Added with proof, and checked exactly for all 87 level-0 primes $q\le3\cdot10^6$ ([bernoulli_mod3.c](bernoulli_mod3.c)). |
| Attribution of $\binom{2m}m\equiv-r$: Jacobi (for $p\equiv1\bmod3$), not Gauss; make the files consistent. | Fixed in SPECIAL_INDICES.md and README.md. |
| Part (2) is classical; novelty cannot be confirmed. | Said so. |
| Theorem 2 (paper): the count is $((x-1)/35)^{c/4}$. | Fixed. |

## Proposition B (barrier for the triple–resultant method)

| Objection | Resolution |
|---|---|
| Condition (i) is vacuous when $c_p$ is defined as the triple count. | The proposition is restated with explicit constraints. |
| Real solution sets satisfy further size constraints that the old construction violated: the budget for *all* triples (not only consecutive ones), and Stewart's per-prime bound $\#\{x: x,x+d\in S_p\}\le d$. The deterministic Eulerian sequence violated the first, by a factor of 3.5. | New construction with i.i.d. random gaps. We prove that it satisfies the all-triples budget (T), Stewart's bound (S) and the per-prime bound (D) with probability $1-o(1)$: a renewal bound $u(z)\le1/a$, Bernstein's inequality, and factorial moments. We checked it for every prime of the block at $Q=10^5,10^6,10^7$ ([barrier_random.c](barrier_random.c)). |
| The old script did not build the sets of the proof, used a different $H$, and violated Stewart's bound for 1294 primes. Its constant 0.47 belonged to those sets. | Old script removed. The new constant is 0.38–0.39. |
| The barrier covers only $M\asymp Q$. | Stated. |
| The budget is the upper bound of Lemma T(1). The true sizes are 0.58–0.72 of it. | Stated, together with what would be needed to use the true sizes. |
| The prose claims too much ("non-consecutive triples … lead back to 3/5", "the limit of this method"). | Now covered by the stronger proposition (all triples, Hölder-type combinations, Stewart prime by prime). The wording is "limit of arguments that use only the sizes of the resultants". The reflection symmetry is stated as not covered. |

## Lemma T, Theorem T and the corollaries

| Objection | Resolution |
|---|---|
| Theorem T: "$I=[0,p-1]$ with $M=2Q$" conflicts with "$M$ consecutive integers". | $I$ may have *at most* $M$ elements; the bound increases with $M$. |
| Corollary 2: the dyadic covering loses $2^{4/5}$; the covering interval may leave $[0,p-1]$; $M\le2Q$. | All three fixed. |
| "Improves … throughout $p^{1/4}\le N\le p^{2/3-\varepsilon}$" is false at the top end. | Corrected to $N\le Q^{2/3-4\varepsilon}$; the exact limit is $N<Q^{2/3-10\varepsilon/3}$. |
| The almost-all bullet says $p^{1/4-\delta}$ while Corollary 1 is stated in $Q$. | Stated in $Q$. |
| Klurman–Munsch (JTNB 2017, §3) already average over primes, using the same polynomials, Schur's irreducibility and the prime ideal theorem. | Cited at Lemma I, at Theorem G and in FACTORIALS_MOD_P.md. The novelty claim is narrowed to multiplicities and distinct values in short intervals. |
| "Twice cannot be improved to once" is trivial, since $0!=1!$. | Said so. |

**Numerical checks by the referee (independent code).** Proposition C: all 397 level-0 primes $q\le10^8$. Exact identity $\sum\chi\psi(a)a=-6q\chi(3)T$; the $L$-value form to $10^{-29}$. The family: 35 pairs with $s\le1400$. Lemma T: all resultants with $h,h'\le9$, and every prime $p<1200$. Corollary 1: the exceptional primes divide the corresponding resultants. No discrepancy with our claims or logs was found, apart from the barrier script, which has now been replaced.

A second review round, of the revised texts, is recorded below.
