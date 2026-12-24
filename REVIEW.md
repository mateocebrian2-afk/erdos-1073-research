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

## Round 2 (revised texts)

The referee checked every step of the new proofs and found them correct: the renewal bound, the expectation, the Bernstein exponent $3B/16M$, the union bound, the factorial moments, $T\equiv-\bar\chi(m!)$, $Q_K=1$, and $h^-\equiv1\pmod 3$. It reproduced barrier_random.log exactly and with an independent implementation. It also confirmed that every round-1 fix was in place. New objections:

| Objection | Resolution |
|---|---|
| **B1.** Proposition B claimed that (T), (S), (D) are "all that size information gives". Real solution sets also satisfy (A), the bound $\#\{p: x,x+h\in S_p\}\le\log\lvert F_h(x)\rvert/\log Q$ used in Lemma A, and for $\lambda=-1$ (A′), $\#\{p: x\in S_p\}\le\log(x!+1)/\log Q$. The construction put 0 in every $S_p$ and violated both. | Each set now gets a random offset in $[Q^{0.7},Q^{0.7}+H)$. The proof adds (A) and (A′), via $\Pr(x\in S_p)\le2/H$ and Chernoff bounds, and the constant stays $100^{-1/5}$. Checked at $Q=10^5,10^6$ (all $x$) and $10^7$, with worst ratios $0.12$ for (A) and $0.06$ for (A′). The wording is now "the size constraints used in this work", not "all size information". |
| **B2.** That $r\ge4$ configurations add nothing is a modelling statement. | Labelled as such. |
| **B3.** Add the monotonicity step in the factorial-moment chain, and say that $32$ is the constant needed. | Done. |
| **B4.** The check at $10^7$ with $h,h'\le H$ covers only consecutive triples. | Stated in the table. |
| **C1.** The congruence $B_{2,\chi}\equiv-\chi(3)T\equiv-B_{1,\chi\psi}\pmod3$ has an elementary proof, valid for every $q\equiv1\pmod3$. So the $L(-1,\chi)$ form is equivalent to $T\bmod 3$. | The elementary proof is used, with Kummer's congruence as a remark. RESEARCH.md updated. |
| **C2.** "Any class-group data cannot see this" is too strong. "Independent" and "uniform" claim more than the data show. Justify $w_K=6$. | Reworded to "the ideal $(T)$ and $h^-(K)$ do not see this" and "consistent with independence; not a function of". Added the $w_K=6$ argument. |
| **C3.** Overfull box in the proof of part (2). | Pólya's expansion is now displayed. |
| Leftovers: JACOBI_FAMILY.md Theorem 2 still had $(x/35)^{c/4}$; the cubic_mordell.py docstring; "every size constraint" in README and RESEARCH. | Fixed. The old SUBMISSION files are kept unchanged as records of what was sent. |

## Round 3 (changes made after round 2)

The referee checked the new steps and found them correct: $\Pr(x\in S_p)\le2/H$, the means and budgets for (A) and (A′), the Chernoff and union bounds, (T) and (S) with the offset, the constant $100^{-1/5}$, the elementary $B_2$ congruence and $w_K=6$. It reran barrier_random.c exactly and confirmed that the lgamma budgets are valid lower bounds. It also ran an independent implementation with exact budgets. The paper compiles cleanly. Remaining objections, all presentational:

| Objection | Resolution |
|---|---|
| **B5.** The list of "size constraints used in this work" omits (W), the witnesses-near-$p$ bound $\#\{p: p-1-j\in S_p\}\le\log|j!-(-1)^j|/\log Q$. | (W) added to the list and to the claim, with a one-line proof: by Hoeffding, $\max S_p\le0.76Q$. It is checked in barrier_random.c: ratio $\le1.0\cdot10^{-3}$ at $10^5$ and $2.8\cdot10^{-4}$ at $10^6$. |
| **B6.** The paper's lead sentence ("any argument that uses only the sizes of fixed integers…") is broader than the proposition. | Now "any argument that uses only the constraints (T), (S), (A), (A′), (W) below". |
| **B7.** (A) also holds for $x=0$ except $(0,1)$. | Stated. |
| **SUBMISSION_4.md**, items 1–9: overclaims in the title, introduction and status; (W) missing; the modelling caveat for $r\ge4$ dropped; numerical caveats dropped; (A) quantifiers; $N$ undefined; the cube-root fact not cited in (1); "(3) is not a square" imprecise; "two primes" should count multiplicity; "data and model say no". | All corrected in the text sent. |

No objection remains open.
