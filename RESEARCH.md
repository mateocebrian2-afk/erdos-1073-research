# Research log: Erdős problem #1073

Kept up to date with the current state, references, failed attempts and the next concrete step. Last update: 25 December 2026.

## Problem (exact statement)

Let $A(x)$ count the composite $u<x$ such that $u\mid n!+1$ for some $n$. Is $A(x)\le x^{o(1)}$? ([erdosproblems.com/1073](https://www.erdosproblems.com/1073), OEIS [A256519](https://oeis.org/A256519), Lean statement in Google DeepMind's Formal Conjectures.)

**Status (checked 23 Dec 2026):** open in [teorth/erdosproblems](https://github.com/teorth/erdosproblems) (last update 2025-10-05) and on [erdosproblemaday.com/problem/1073](https://erdosproblemaday.com/problem/1073). There, the only published attempt besides the site's own July report is Rusakiewicz's (21 Dec 2026). No new work turned up in a search on 23 Dec.

## Where we stand

The expected answer is **no**: $A(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ under a random model that matches the exact counts to $10^{14}$ ([RANDOM_MODEL.md](RANDOM_MODEL.md), [PREDICTIONS.md](PREDICTIONS.md)). Neither direction is proved. What is proved:

| Result | File | Submitted |
|---|---|---|
| Theorem T: $\sum_{p<Y}|N_p|\ll Y^{8/5}$, $A(x)\le(0.537960+o(1))x/\log x$ (**found earlier by philip-how, 17–21 Dec 2026**) | [UPPER_BOUND.md](UPPER_BOUND.md) | ffvjqc |
| Structured two-prime terms $O(x^{4/5}(\log x)^{1/5})$ | [UPPER_BOUND.md](UPPER_BOUND.md) | ffvjqc |
| Proposition B: $3/5$ is the limit of arguments that use only the size constraints (T), (S), (A), (A′), (W) | [UPPER_BOUND.md](UPPER_BOUND.md) | k3zksg |
| Factorials modulo almost all primes (corollaries of Lemma T; **found earlier by philip-how, 19 Dec 2026**) | [FACTORIALS_MOD_P.md](FACTORIALS_MOD_P.md) | k3zksg |
| Doubly forced family; "no" under Bateman–Horn plus a cube-root condition | [JACOBI_FAMILY.md](JACOBI_FAMILY.md) | xuwyyx |
| Proposition C: $((q-1)/3)!\equiv1$ iff $B_{2,\chi}\equiv\chi(3)\pmod 3$ (a Bernoulli-number criterion; not a class-number condition) | [JACOBI_FAMILY.md](JACOBI_FAMILY.md) | k3zksg |
| Proposition D: every known tool (Wilson, reflection, forced indices, small rows, all size constraints) is compatible with $A(x)=x^{o(1)}+A_{\rm forced}(x)$, $A_{\rm forced}\le x^{1/4+o(1)}$; no shifted third index | [BARRIER_NO.md](BARRIER_NO.md) | no |
| Cube root of $((q-1)/3)!$: for $q\equiv1\pmod9$, $c(q)\equiv2M-\log\chi_9(M)$ (Theorem A), so the cube class is the ninth-power residuacity of $a_q(y^2=x^3+16)$, an open case ($m=9$, $K=\mathbb Q(\sqrt{-3})$) of the Weston–Zaurova conjecture; for $q\equiv4,7\pmod9$ (all level-0 primes) it is a $q$-adic Kummer problem for cubic Gauss sums | [CUBE_ROOT.md](CUBE_ROOT.md) | 3k8yd9 (public) |
| Cube class on $q\equiv1\pmod9$ as a spin over $\mathbb Q(\zeta_9)$: type II unconditional (Koymans–Rome), type I reduced by field lowering to cubic character sums of length $X^{1/6}$; Theorem B: a type I bound implies density $1/3$; Proposition 5 (outline): $C_6$ implies that bound. So density $1/3$ conditional on $C_6$ and on completing Proposition 5 | [SPIN9.md](SPIN9.md) | vrtsdf (public) |
| Level-0 primes: $((q-1)/3)!\equiv\theta_0/(1+3\eta_0)\pmod{\mathfrak q}$ for every $q\equiv1\pmod 3$ (Theorem 1); on level 0 this is the residue of a unit of the cyclic cubic field, and (CR) holds iff the class-number element $\gamma_2\in\mathbb Z[\omega]$ ($N\gamma_2=4h_q/k$) is $\equiv1\pmod3$ (Theorem 3, cubic analogue of Mordell–Chowla). Does not prove (CR) | [LEVEL0_UNITS.md](LEVEL0_UNITS.md) | c7tc82 (public) |
| Algorithm deciding (CR) in time $\approx3.6\sqrt q$ (L-functions, functional equation, Theorem 4 of LEVEL0_UNITS); (CR) for all 20153 level-0 primes $q<6.1\cdot10^{11}$ (proportion 0.3274) and 4525 W×T pairs up to $q<3.3\cdot10^{12}$ (0.3291); members 1489 against Bateman–Horn/3 = 1493.6. Evidence, not proof | [FAST_CR.md](FAST_CR.md) | no |
| Incidence criterion, $W(K,c)$ criterion, special indices, lemma of eighths | [PIGEONHOLE.md](PIGEONHOLE.md), [CONDITIONAL.md](CONDITIONAL.md), [SPECIAL_INDICES.md](SPECIAL_INDICES.md) | hqfz4c, xuwyyx |

All results are collected, with proofs, in [paper/erdos1073.pdf](paper/erdos1073.pdf).

## The two walls

* **Upper bound.** An upper bound cannot answer the question, since the data say the answer is no. It still measures what can be proved. The triple–resultant method stops at exponent $3/5$ (Proposition B). Going further needs arithmetic input that is not available unconditionally: which primes divide the resultants $\operatorname{Res}(F_h,F_{h+h'})$, or equidistribution of the roots of $F_h(X)=(X+1)\cdots(X+h)-1$ modulo primes, where $F_h$ has degree up to $Q^{2/5}$.
* **Answer "no".** Every route needs two primes dividing $n!+1$ for the same $n$, at least $x^c$ times. The criteria [W(K,c), incidences] reduce this to knowing that $n!\bmod q$ hits $-1$ about as often as chance predicts at level $q\le n^K$, which is far beyond current technology. In the best structured case (the doubly forced family), what is needed is Bateman–Horn for two quadratics plus $((q-1)/3)!\equiv1$ (equivalently $B_{2,\chi}\equiv\chi(3)\pmod3$, Proposition C) for a positive proportion of the family. CUBE_ROOT.md locates this condition precisely: the level-0 primes satisfy $q\equiv7\pmod{27}$, where the cube class of $((q-1)/3)!$ is the $q$-adic phase of the cubic Gauss sum, a $q$-adic analogue of Kummer's problem. Class numbers do not see it, and no method is known; numerically it is uniform (365/393/370 on the 1,128 level-0 primes below $1.005\cdot10^9$).

## Failed attempts (do not repeat)

* Improving the exponent $3/5$ with size information alone: impossible (Proposition B; random sets satisfying all the size constraints used in this work, namely (T), (S), (A) and (A′), reach $0.37$–$0.38\,Q^{8/5}(\log Q)^{-4/5}$ for $Q=10^5,10^6$).
* Lai/Stewart-type arguments for small prime factors of $n!+1$: they give one small prime per $n$, never two.
* Using Theorem T to improve the incidence criterion: no gain.
* Rules for the cube root $((q-1)/3)!$ in terms of cubic residue symbols of small primes of $\mathbb Z[\omega]$ (norm $\le200$) or of simple expressions in $s$: none; the data behave like random labels.
* Tying the cube root $\chi(((q-1)/3)!)$ to the argument of the cubic Gauss sum $g(\chi)$ (which would turn Proposition C into a Heath-Brown–Patterson-type statement): the two are independent on the 397 level-0 primes below $10^8$ ([gauss_cube.log](gauss_cube.log)).
* A barrage of fractions $r(p-1)$ with denominator $\le60$ as forced witnesses: no new mechanism beyond Wilson, Mordell, and the third and sixth indices.
* The other two doubly forced families: each needs two non-standard conditions.
* Shifted third indices $\frac{2(q-1)}3+j$, $j\ne0$ fixed: finitely many primes each (BARRIER_NO.md §2), so W×T cannot be widened to a two-parameter family.
* Stewart's least-prime-factor theorem, large sieve, Chebyshev/Hooley mass arguments, Alford–Granville–Pomerance analogy: none produces two small prime factors of the same $n!+1$ (BARRIER_NO.md §4).
* Guess that a prime $\ell\mid M$ with $\ell\not\equiv\pm1\pmod9$ is automatically a ninth-power residue mod $q$ (from a careless use of Eisenstein reciprocity): false; $\chi_9(\ell)$ is uniform in every class $\ell\bmod9$ (CUBE_ROOT.md §6).
* Determining the cube class of $((q-1)/3)!$ by congruences on $(L,M)$ modulo $9,27,81$, or by cubic characters of $2,3,5,7,6,10,12,18,L\pm M,2L+M$: no (CUBE_ROOT.md §4). The only correlation, with $\chi(3)$ on $q\equiv1\pmod9$, is explained by Theorem A.

## Related problems and other repositories

See [RELATED_PROBLEMS.md](RELATED_PROBLEMS.md) (24 December 2026): the neighbouring Erdős problems (#1072, #1074, #1058, #977, #478, #398, #1057) and what their solutions do and do not give for #1073, and other GitHub repositories, in particular philip-how/number-theory-proofs, which has our Theorem T first.

## References used

Weston–Zaurova (IJNT 2009) and Koymans–Uttenthal (Math. Proc. Camb. Phil. Soc. 2025) on power residues of $a_p$ for CM curves; Friedlander–Iwaniec–Mazur–Rubin (2013) on spins; Heath-Brown–Patterson (1979) on cubic Gauss sums; Ireland–Rosen and Lemmermeyer on cubic reciprocity and its supplements; Erdős–Stewart (1976) and Stewart (2004) on the prime factors of $n!+1$; Garaev–Luca–Shparlinski (2004) and Klurman–Munsch (2017) on factorials modulo $p$; Cosgrave–Dilcher (2017) on Jacobi primes and Gauss factorials; Mordell (1961); Berndt–Evans–Williams, *Gauss and Jacobi Sums*; Washington, *Cyclotomic Fields* (Thm 4.9, 4.17); Luca–Shparlinski (2005) and later work on $P(n!+1)$; Jain (Zenodo, 12 Dec 2026); Rusakiewicz (erdosproblemaday.com, 21 Dec 2026). Full list and comparison in [PRIOR_WORK.md](PRIOR_WORK.md) and in the paper.

## Next concrete step

1. (Done.) Three rounds of adversarial review ([REVIEW.md](REVIEW.md)), no open objections; submitted on 24 Dec 2026 as k3zksg. Wait for the verdict and answer any objection. The cube-root work (CUBE_ROOT.md) passed review rounds 4–5 and was submitted on 24 Dec 2026 as 3k8yd9, with the publication box checked (from now on all submissions are public, at Mateo's request).
2. (Done, negative: the cube root is independent of the Gauss-sum argument.) Cube-root analysis (CUBE_ROOT.md, 24 Dec): the case $q\equiv1\pmod9$ reduces to the conjugate ninth-power spin $\chi_9(\bar\pi)$ (Theorem A; Weston–Zaurova $m=9$); the case $q\equiv4,7\pmod9$, which contains the level-0 primes, is a $q$-adic Kummer problem with no known method.
3. (Done, conditional on $C_6$ and on completing the outline of Proposition 5.) SPIN9.md transports the Koymans–Uttenthal spin sieve to $\chi_9(\bar\pi)$ over $\mathbb Q(\zeta_9)$: type II holds unconditionally, and type I needs the cubic short character sum Conjecture $C_6$ (Burgess only reaches length $q^{1/4}$). Unconditional progress would need cancellation in cubic character sums of length $q^{1/6}$, even only on average over the family $\psi_\beta$. This does not reach the level-0 primes; for #1073 itself both walls stand.
4. (Reformulated, 24 Dec.) The cube root on level-0 primes, the only non-standard input of the conditional "no": LEVEL0_UNITS.md shows that $m!$ is the residue at the ramified prime of the unit $\theta_0/(1+3\eta_0)$, and that (CR) is a congruence mod 3 for a Galois-equivariant class number. The quadratic analogue (the sign in Mordell's theorem, $h(-p)\bmod 4$) has, as far as we know, no infinitude result either. Next concrete step: none that is likely to prove (CR); possible directions are a function-field analogue (where monodromy methods could give equidistribution in families) or a search for a sub-family on which $\gamma_2$ is explicit.
5. (Done, evidence.) FAST_CR.md computes (CR) in time $\approx\sqrt q$ and extends the data from $10^9$ to $6\cdot10^{11}$ (all level-0 primes) and $3.3\cdot10^{12}$ (W×T pairs). It is consistent with probability $1/3$; the family count matches Bateman–Horn/3 to 0.3%.
6. (25 December 2026.) [CR_CERTIFIED.md](CR_CERTIFIED.md) recovers the integer character sum in Proposition C with explicit error bounds. Of 4836 W×T prime pairs below the product cutoff $10^{25}$, 1597 pass. [UNIT_INDEX.md](UNIT_INDEX.md) supplies the regulator proof of $k=1$ for $q>7$. The missing step for this route remains a growing lower bound for successful pairs, which finite enumeration cannot establish.
7. (25 December 2026.) [UNIT_DISTRIBUTION.md](UNIT_DISTRIBUTION.md) gives a lift of the exponent to modulus 27 and a class-number congruence. Even both class numbers modulo 27 together fail to decide (CR). A remaining question is to control the coefficient of $\omega$ in the short character sum $T$ modulo 3 along prime pairs. Conditioning on the real class number modulo 9 still leaves all three classes in each row of the finite sample.
8. (25 December 2026.) [CANCELLATION.md](CANCELLATION.md) derives two estimates averaged over offsets and an exact-endpoint criterion using four ordered correlations. The finite mean five-term energy is 4.78928 on the pair sample, below the threshold 7. The average proof loses the initial phase, so the open question is to use arithmetic of the unshifted $T$ in inequality (2), alongside the independent problem of getting a polynomial lower bound for the number of prime pairs.
9. (25 December 2026.) [ENDPOINT.md](ENDPOINT.md) checks all four lags jointly in 7,466 dyadic blocks. The unit congruence and the weighted shifted estimates still allow arbitrary central phases in a relaxed multiplicative model. Formula (4) ties the actual phase to a product of local ratios by periodicity and evenness. Controlling the mixed products across consecutive prime parameters, or finding a shorter expression suited to averaging, remains open.
10. (25 December 2026.) [PAIRED_DELETIONS.md](PAIRED_DELETIONS.md) uses the reconstruction for subproducts. A bounded-exception argument via Granville–Soundararajan and log-free zero density gives cancellation for almost every single deletion even if the pair count grows very slowly. The power bound for the long pool is $O_\epsilon(X^\epsilon M^{5/3})$ for each lag's mean square. For complementary deletions the normalized mixed moment recovers $(E/W-5)/20$ up to $O(1/M)$ with logarithmically many deleted indices. The open part is a strict upper bound on that joint statistic for the actual factorial phases. Separate marginal estimates allow constant initial labels.
11. (25 December 2026.) [UNIT_COVARIANCE.md](UNIT_COVARIANCE.md) gives a residue formula including a Frobenius correction. At the expected pair-count scale a uniform gap for infinitely many fixed split tests would suffice. At polynomial pair counts the transfer uses primes of polylogarithmic size. The loss from restricting the pairs is controlled, but the values of the cyclotomic products on the retained pairs still have to be estimated. The split case uses the cubic class of the ratio of two coset products corrected by two Gaussian periods in a single finite field.
