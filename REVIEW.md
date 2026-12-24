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

## Round 4 (24 December 2026): CUBE_ROOT.md

A fresh subagent reviewed CUBE_ROOT.md, its programs and logs, without our verdict. It found §0, Lemma 1, Lemma 2, Corollary 3 and Theorem A correct and reproduced all logs, and raised 20 objections. Resolution:

1. *Weston–Zaurova "equivalence" overclaimed* (their density counts exact order, so only $P(c=0)=1/3$ is equivalent). Fixed: Corollary A2 now states the equivalence only for "the density of $c(q)=0$ exists and equals 1/3", cites Prop. 3.3(4), and says $P(c=1)=P(c=2)$ is a separate spin statement.
2. *§5 input 2 misstated* (Theorem 2 needs $c=0$ on the pairs with both $p,q$ prime, a density-0 subset). Fixed: (CR) restated; data 92/278 ($s\le20000$) and 55/197 ($s<12200$).
3. *Decay rate and mechanism of the bias of $r$.* The reviewer fitted $\alpha=0.325\pm0.019$ (not $1/2$) and found Lemma 5 ($n_\pm=(L\mp9M)/2$) and the two further thin sets. We verified everything (`fast9e.c`: identities for all $q\equiv1\pmod9$ below $10^9$, 56,896 thin-set primes all with $r=0$, ray excess gone after removal, fit reproduced), added Lemma 4 (prime factors of $n_\pm$) with proof, Lemma 5, extended Corollary A1, and replaced the heuristic. The residual deficit $0.33250\pm0.00016$ outside the thin sets is reported as unexplained.
4. *Entropy bias figure wrong* (0.029 bits, not 0.06). Fixed: replaced by permutation tests (case (i) $z=14.1$ at $N=9$, explained by $c\equiv2M-r$; case (ii) $z\le2.4$).
5. *$\chi^2=5.28$ has 8 d.f.* (goodness of fit), the independence test gives 2.15 with 4 d.f. Fixed in CUBE_ROOT.md, JACOBI_FAMILY.md and the paper.
6. *Citation*: $\binom{2m}m\equiv-L$ is Jacobi (1837). Fixed.
7. *Stickelberger sign*: now proved in CUBE_ROOT.md with the sign fixed, $m!\equiv+g(\chi)\lambda^{-2m}$ in the localisation at $\mathfrak P$.
8. *"$q$-adic Kummer" overclaim*: now called a reformulation that adds no new handle; "we know of no method".
9. *`fast9.c` check is essentially Corollary 3*: said so; `cuberoot.c` now checks both forms of Theorem A and Lemma 2 against $m!$ (rerun byte-identical).
10. *Unbacked checks*: `cube_checks.py` added ($a_q=-L$, supplementary laws, examples, 3-adic form).
11. *Attribution, "explicit formula"*: Lemmas 1–2 marked classical (Jacobi; Lemmermeyer Ch. 7; Ireland–Rosen Ch. 9); Theorem A described as a one-line consequence of (0), explicit only on thin sets.
12. *"Genuinely non-abelian"; moduli tested*: now "numerically not a function of …", moduli listed exactly with $|L|<3\cdot10^6$.
13.–19. Minor wording, log attributions (totals now printed by `fast9.c`), lemma text fixes, the 3-adic form of Prop. C with proof, full references, "would be conditional", "open to our knowledge": all fixed.
20. *JACOBI_FAMILY.md "9049 primes"*: corrected to 8,988 below $2\cdot10^5$ plus 61 level-0 primes above; the paper now carries the three-line proof instead.

## Round 5 (24 December 2026): CUBE_ROOT.md after round 4

A second fresh subagent reviewed the revised CUBE_ROOT.md. It found **no mathematical error**. It checked every round-4 fix and all the new material (Lemma 4 numerically on 141,293 pairs, Lemma 5, Corollary A1, the Stickelberger proof, the 3-adic form), re-ran every program, and got identical logs. It raised 19 objections on provenance and wording. Resolution:

1–4. *Numbers with no script behind them* (permutation $z$-values, the Stickelberger check for small $q$, the decay fit, the thin-set count below $10^8$, the homogeneity $\chi^2$, the Gauss-sum $\chi^2$ with its d.f. in `gauss_cube.log`). Added: a permutation test in `cuberoot_analysis.py` (1000 shuffles, fixed seed; $z$ now quoted to one figure), check 5 in `cube_checks.py` (59 primes below 700), `cube_stats.py`/`.log` (fit, homogeneity, Gauss-sum $\chi^2$, level-0 splits) and `fast9e_1e8.log` (13,947). The summary lines of `gauss_cube.log` are corrected (8 d.f. for goodness of fit; 2.15 with 4 d.f. for independence) and marked as hand-added.
5. *"$c$ not determined by $L,M$"* is literally false. Now "(0) leaves $c$ undetermined; numerically not a function of $(L,M)$ mod 9, 27, 81".
6. *$\asymp X^{2/3}/\log X$ is only heuristic.* Now "$O(X^{2/3})$, heuristically $\asymp$"; the exponent $1/3$ is marked heuristic.
7. *Lemma 4 under a "classical" heading.* Now "presumably known; no reference found; came out of the review".
8.–11. Stickelberger proof now works modulo $\pi$ in $\mathbb Z[\omega]$ with $v_{\mathfrak P}(\pi)=q-1\ge2m+1$; "leading coefficient $-1/(2m)!\equiv m!$"; $(3m)!\equiv\dots\pmod q$; Lemma 5 proof states $\chi_9(-1)=1$ and that $n_+$ is a cube.
12. §5 now says the hypothesis of Theorem 2 *follows from* (BH)+(CR), and "(conjecturally) density 0".
13. §5 data: the 197 pairs are a subset of the 278; the uneven split 55/85/57 ($p=0.014$) and 92/107/79 ($p=0.12$) is now reported; "consistent" is limited to the share of $c=0$.
14.–18. "197 also have $p$ prime; 55 are members"; exact ranges; LMAX printed by `fixedM_classes.c`; files table completed; spin remark reworded ("order-9 analogue").
19. JACOBI_FAMILY.md: the Stickelberger congruence there holds modulo $\bar{\mathfrak P}^{m+1}$, not $\lambda^{m+1}$. Fixed.

No objection remains open.

## Round 6 (24 December 2026): SPIN9.md

A fresh subagent reviewed SPIN9.md (spin over $\mathbb Q(\zeta_9)$, type I/II, conditional Theorem B) without our verdict, with its own ninth-power-symbol code at primes of every degree (kept as `spin9_z9.py`, `spin9_tests.py`). Objections and resolution:

1. **[ERROR] Proposition 2 was false as stated.** When $(\nu,\sigma_8\mu)\ne1$, $(\sigma_8\mu/\nu)_9^9=0$, not 1, so $\Phi=0$ while the stated formula is nonzero. An explicit counterexample with $\mu,\nu\equiv1\pmod{27}$ is given in `spin9_tests.log`, T1. Fixed: $\Phi=\kappa\cdot\mathbf 1_{(\nu,\sigma_8\mu)=1}\cdot(\sigma_5\mu\sigma_2\mu^2/\nu)_3$ for all $\mu,\nu$ prime to 3; Proposition 3 now uses the kernel $\tilde\gamma$ with the indicator. That kernel is still bimultiplicative, periodic modulo $N(\mu)$, and principal exactly when $\gamma$ is. Checked by T5 (80/80 pairs, 13 with $(\nu,\sigma_8\mu)\ne1$).
2. *Status and checks overstated.* The checks are now described exactly (859 checks on 331 prime ideals; the classes used), and the referee's extended checks are added (T2–T4: general classes mod 81, primes of degree 2 and 6, $\mathfrak P=\sigma_8\mathfrak P$).
3. *§5.2 step 1: large divisors were split by $N\mathfrak d$.* Now split by $d_{\mathfrak d}=\mathfrak d\cap\mathbb Z$. It is also explained why coprimality with $\mathfrak c_{\sigma_2}$ is covered by $\mathfrak c_{\sigma_5}$.
4. *Real $\beta$ ($\sigma_8\beta=\beta$).* Now excluded from Proposition 4 and treated separately ($[\gamma]=0$ unless $\gamma$ is a unit; $\ll X^{1/3}$ such $\beta$).
5. *Exponent bookkeeping.* $\theta$, $\delta_0$, $D$ are fixed, and $\delta_1=\min(\theta,\delta/12,\delta_0/6)$. While fixing this we found an error of our own: the number of progressions is $\le\tau(\mathfrak c)s(\beta)$, not the modulus $R$. Corrected; the saving $X^{1/6-\delta/12}$ needs $\delta_0\le\delta/12$.
6. *Citation for "$O(1)$ intervals".* Now KU Lemma 3.5(2) and Koymans–Milovic 2019.
7. *Lattice step.* $[\mathcal O_M^0:\Lambda]=3$ is stated; the inert case ($\mathfrak a=p\mathcal O_M$, index $p^5$) is stated; the remark on FU is rephrased as a structural difference, not a simplification of their argument.
8. *Overclaims.* "Assuming $C_6$" is replaced throughout by "conditional on $C_6$ and on completing §5.2"; "$C_6$ is sufficient, not necessary".
9. *§6 large sieve.* Rephrased: higher moments beat the trivial bound only for a common shift; the obstruction is the $\beta$-dependent shifts.
10. *§6 reason.* Now: in KU both elements of $\sigma H$ have order 2, so each $\mathfrak c_\rho$ descends; here $\sigma_2,\sigma_5$ have order 6 and $\mathfrak c_{\sigma_2}$ is stable under no nontrivial automorphism.
11. *"Excluded by KU".* Corrected: $m=9$ is outside KU's scope (their conjecture assumes $m$ coprime to $w_K$); the right reference is Weston–Zaurova Conj. 3.1 with Prop. 3.3(4).
12. *Citations.* KU's remark on higher $m$ is quoted; Koymans–Milovic (2019, 2021), Heath-Brown's cubic large sieve and FU Thm. 6.1 are cited; the note on sieve weights is added.
13. *Minor.* $\kappa'=1$ for $\gamma\equiv1\pmod{27}$ is stated; $|I(\beta)|\ll X^{1/6}$.

## Round 7 (24 December 2026): revised SPIN9.md

A new subagent, not told our verdict, re-checked SPIN9.md after round 6. It reran all checks and wrote new ones (`spin9_tests2.py`). It also compared Proposition 3 with Koymans–Rome (P1)–(P3) and the sieve with FU Thm. 6.1. Verdict: **no substantive error**; Propositions 1–4 correct as stated; §5.2 has no gap that would stop its completion; the conditional labelling is honest. Objections and resolution:

1. *Small-primes count needed $\delta_0\le2/9$.* We replaced the displayed bound with the full sum, which is valid for $\delta_0<1/4$.
2. *Principal case in step 3: cube-free part bounded wrongly.* We corrected it to $R^2$ (primes dividing $R$ contribute at most $p^2$), and removed the "modulus $\le R$" case, which $C_6$ covers. The count is now $X^{1/3+(4/3)(\delta/12+\theta_0+\delta_0)+\varepsilon}$, still negligible.
3. *Hypotheses of the sieve not stated.* §5.1 now states FU Thm. 6.1 (= FIMR Prop. 5.2) and matches them: 18 generators per ideal, classes mod 81, type II with $\theta=1/36$, $\eta<\min(\vartheta,\theta_0)/73$. The "weights" remark is removed.
4. *FU Remark 9.9 (β-dependent absorbed modulus).* Cited. We explain why the truncation at $\Delta$ makes our bound uniform, and note that we have not examined their remark in detail.
5. *Prop. 3, case $X>Y$.* Reworded: by $\Phi(\mu,\nu)=\Phi(\nu,\mu)$ it is the same form with $\mu,\nu$ swapped.
6. *"Propositions 1–4 checked numerically".* Now: 1, 2 and 4 checked; Prop. 3's principality criterion spot-checked (`spin9_tests2.py`, P3); KR's theorem not checked numerically.
7. *Field lowering alone does not give Dirichlet characters.* Now credited to "Proposition 4 and §5.2 (generic $\beta$)".
8. *Summary wording.* Both conditions are now stated everywhere; "this method needs $C_6$ … not an impossibility result".
9. *§7, WZ instance.* Now "the instance $\delta^1_9(E)=1/3$ of Conjecture 3.1"; Chebotarev subsets would need weights as in KU Thm. 3.8.
10. *KU scope.* Now: KU treat only $m=3$ and exclude $\mathbb Q(\sqrt{-3})$ throughout; their Conj. 1.1 restricts to $\gcd(m,w_K)=1$, WZ's does not.
11. *"$O(1)$ intervals" citation.* Now "the analogue for $\Omega$ of KU Lemma 3.5(2)", with the argument (monotone pieces of the log-embedding inequalities, norm a degree-6 polynomial).
12. *FU lattices.* Reworded: their lattices are far from full rank in the fields containing them (Lemma 9.5); the degree claim is removed.
13. *References.* Heath-Brown and Baier–Young are given in full. The successive-minima bound is called "standard (e.g. Henk 2002)" instead of "Davenport".
14. *Other files.* CUBE_ROOT.md (two places), RESEARCH.md and README now carry both conditions. SUBMISSION_6.md is rewritten after this round.
15. *§6 wording.* Now "for generic $\beta$"; "within this one-variable reduction (binary-form sums not examined)"; the shifts block even the second moment.
16. *Notation clashes.* The field is now $\Omega$, the shift in $C_n$ is $u$, and the truncation is $\Delta$.
17. *Provenance of checks.* `spin9_check.log` now prints the 331 distinct prime ideals; the T3 description is now exact (degrees 1 and 6 in both, degree 2 only in $\mathfrak c_{\sigma_8}$, no degree 3).
18. *Prop. 4 proof step 2.* Reworded: $\gamma\equiv1\pmod{27}$ is the local ninth power that kills the Hilbert symbols and $(\lambda/\gamma)_9$.
19. *Structure.* Split into Theorem B (rigorous reduction: (I) ⇒ density 1/3) and Proposition 5 (outline: $C_6$ ⇒ (I)), plus a Corollary.

No objection remains open. The remaining condition is mathematical, not editorial: $C_6$, and the line-by-line proof of Proposition 5.

## Round 8 (24 December 2026): LEVEL0_UNITS.md

A new subagent, not told our verdict, refereed LEVEL0_UNITS.md, reran the scripts and wrote its own exact checks in $\mathcal O_{K_q}$ (178 primes up to 2500 for Theorem 1; exact unit identities for level-0 primes up to 13669; mpmath for larger ones).

**Verdict: no error in the core mathematics.** Proposition 1 (sign included), Theorem 1, Corollary 2, the criterion and the index formula were found correct, and the logs reproduce. Objections and resolution:

1. *Units claimed as new are classical.* The level-0 fields are Shanks's simplest cubic fields $L_m$, $m=(27s-3)/2\equiv12\pmod{27}$. We verified that $\varpi_2/\varpi_0$ (or its inverse) is a root of $f_m$ for all 55 primes; this is now an assertion in `level0_units.py`. We cite Lettl (1986), E. Lehmer (1988) and Hoshi–Iida (2026). The novelty claim is restricted to Theorem 1 and the mod-3 criterion.
2. *Hypothesis $u\in W$ silently dropped.* Resolved more strongly than the referee proposed. New Lemma 3: $E/\{\pm1\}$ is free over $\mathbb Z[\omega]$, and $r(w_0)=\omega_1\ne1$ forces $3\nmid k=[E:W]$. So Theorem 4 holds unconditionally in $\mathbb Z[\omega]_{(1-\omega)}$; at $q=7$, $k=13$.
3. *Index citation; $\vartheta_i\notin K_q$.* Clarified: $\vartheta_i/\vartheta_0=\pm N(\xi_a)\in K_q$, while $\vartheta_0\vartheta_1\vartheta_2=\sqrt q$. The index statements are restated for $\langle\vartheta_i/\vartheta_0\rangle$ (index $h_q$) and for Sinnott's $\langle\theta_i/\theta_j\rangle$ (index $4h_q$).
4. *Remark in §2 false for $q\equiv1\pmod 9$.* Restricted to $q\not\equiv1\pmod 9$.
5. *"Class number with an argument" overstated.* Now explicit: $\gamma'\equiv-1\pmod{1-\omega}$ always, and $\gamma'$ depends on the pairing of the $\theta$- and $\varpi$-families, so the criterion is an alignment statement. Restated with $\gamma'=\gamma_2/2$ ($N\gamma'=h_q/k$); (CR) iff $\gamma'\equiv-1\pmod3$.
6. *§5 logic and proportions.* The hypothesis of JACOBI_FAMILY Thm 2 is now quoted exactly (it requires $p$ prime too). The split is Bateman–Horn plus a proportion $\ge S^{-o(1)}$, and the pair proportions 55/197 and 92/278 are given.
7. *"Exact analogue of Mordell and Chowla".* Now "a cubic analogue of Chowla's theorem".
8. *Proof details.* Added the invertibility of $k!$, the zero constant term, the leading coefficient $1/m!$, and $J\equiv-1\pmod 3$ (Ireland–Rosen).
9. *Integrality.* The congruence is stated in $\mathbb Z[\zeta]_{(\lambda)}$.
10. *Module statements.* Statements about $\langle\pm\varepsilon\rangle$ and the indices are now made in $E/\{\pm1\}$.
11. *Class-number tables.* Now cited: Hoshi–Iida list $h=1,1,4,4,7,7,28$ for $q=61,\dots,4219$, equal to $N(\gamma')$ in our log, so $k=1$ there. The unrecorded Minkowski remark is removed.
12. *Quadratic table.* Williams's formula, Mordell's $p>3$ and the references are added; $\theta$ is no longer used undefined in the quadratic paragraph; $k$ is defined.
13. *Novelty of Theorem 1.* Hedged, with a pointer to Ankeny–Artin–Chowla-type congruences (Feng, Jakubec, Marko).
14. *§4 precision.*
    - The "no bias" claim is now backed by `level0_bias.py` ($\chi^2$ $p=0.13,0.27,0.59,0.27$).
    - The criterion check is labelled a consistency check.
    - The script now asserts its norm checks.
    - The "no formula from the proof" wording is corrected.
    - The growth remark is removed.

## Round 9 (24 December 2026): revised LEVEL0_UNITS.md

A new subagent, not told our verdict, re-checked the note after round 8. It reran everything and wrote its own high-precision code (computing $\gamma'$ directly from the $\vartheta$'s, 54 primes plus $q=7$), a 3-saturation test, an exact $q=7$ computation and a C recomputation of $c(q)$ for all 397 entries below $10^8$.

**Verdict: no substantive objection.** Lemma 3, Theorem 4, the index claims, the identification with simplest cubic fields and the Hoshi–Iida class numbers were found correct. Objections and resolution:

1. *Summary said the roots of $f_{m'}$ generate the units.* False at $q=7$ ($k=13$). Rewritten: they generate $W$, of index $k$, and the "Classical" bullet is corrected.
2. *$k=1$ for all $q>7$ via Cusick's bound.* Recorded as the referee's argument and not used, since we have not written it out.
3. *Simplest-cubic identification only numerical.* Added a proof: $\sum\rho$ and $\sum\rho\rho'$ come from $A\pm B$, with $A-B=\pm\sqrt{\mathrm{disc}}=\pm27qs$. Also $\sigma(\rho_0)=w_0^{-1}$.
4. *$r(\pm w_0^\beta)$ undefined for non-integral $\beta$.* The proof of (2)⇔(3) now goes through $u^k\in W$ and $3\nmid k$.
5. *$k=13$ at $q=7$ not computed.* Added the computation with $E=\langle-1,\eta_0,\eta_1\rangle$: $w_0=\eta_0^{-3}\eta_1$, $w_1=\eta_0^{-1}\eta_1^{-4}$, determinant 13. Verified numerically.
6. *Index citation.* Now the analytic class number formula, $h_qR_E=|\sum\omega^i\log\vartheta_i|^2$ (checked by the referee to 12 digits), plus Sinnott Thm. 4.1/Prop. 5.1 and Kim–Ryu Thm. 1.1.
7. *"needs a proportion $\ge S^{-o(1)}$".* Now: a proportion $\ge S^{c-1}\log^2S$ suffices.
8. *Notation.* The cube roots of unity in $\mathbb F_q$ are now $\nu_i$, the field is $\mathcal L_{m'}$, and "$L\ne\pm1$" is corrected to "$L\ne1$".
9. *Files table.* The period equation is checked in floating point, and the table now says so.
10. *$N(\varepsilon)$ precision.* The precision is lost in the small embedding, not the large one.
11. *Citations and data.* Hoshi–Iida's title is given, with the location of $m'=336$. The referee's eight further matches are recorded. Lehmer's title and pages are added.
12. *$\chi^2$ mod 81 marginal.* Noted in the text.

No objection remains open.
