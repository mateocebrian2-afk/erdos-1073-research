# Research on Erdős problem 1073

[Problem 1073](https://www.erdosproblems.com/1073) asks: let $A(x)$ count the composite $u<x$ with $u\mid n!+1$ for some $n$. Is $A(x)\le x^{o(1)}$? The sequence is OEIS [A256519](https://oeis.org/A256519): 25, 121, 169, 437, 551, …

> **Prior work (see [PRIOR_WORK.md](PRIOR_WORK.md)).** The triple–resultant average bound (our Theorem T), the constant $0.538$ and the almost-all statements were obtained first, between 17 and 21 December 2026, in the AI-assisted notes of [github.com/philip-how/number-theory-proofs](https://github.com/philip-how/number-theory-proofs). Ours are independent, later rediscoveries. The upper bound $x/\sqrt{\log x\log\log x}$, the list to $10^{12}$ and the constant $16+2\sqrt2$ were obtained earlier by B. Jain (Zenodo, 12 Dec 2026). J. Rusakiewicz (21 Dec 2026) proved the stronger bound $A(x)\le(0.5926+o(1))x/\log x$ and extended the list to $10^{14}$. Their data agree with ours. On his data the model's two-prime count is within 0.11% at $10^{14}$, and each of the three mechanisms within 0.6% (with our complete $N_p$ for $p\le10^7$).

**Prediction: the answer is no** (as also predicted by Jain). A parameter-free random model gives
$$A(x)\sim(16+2\sqrt2)\,\frac{\sqrt x}{(\log x)^2}.$$
Its finite form matches the exact count to within 3% for $10^8\le x\le10^{12}$. The model has three ingredients, each checked against the data:
* $\mathbb E|N_p|=9/4$, where $N_p=\{n<p: n!\equiv-1 \bmod p\}$. This comes from Wilson's theorem, a reflection pairing, and Mordell's theorem on $((p-1)/2)!$.
* $n!\bmod q$ is uniform for the larger prime $q$.
* A secondary family with witness $n=(q-1)/2$.

**Paper:** [paper/erdos1073.pdf](paper/erdos1073.pdf) ([LaTeX source](paper/erdos1073.tex)) collects all results of this repository in one place, with proofs, data and predictions (23 December 2026, not submitted).

See [NOTE.md](NOTE.md). Submissions to erdosproblemaday.com: [SUBMISSION.md](SUBMISSION.md) (23 December 2026, reference hqfz4c) the update [SUBMISSION_2.md](SUBMISSION_2.md) (same day, reference xuwyyx), which supersedes it, and [SUBMISSION_3.md](SUBMISSION_3.md) (Theorem T, reference ffvjqc), which replaces the upper-bound parts of xuwyyx. [SUBMISSION_4.md](SUBMISSION_4.md) (24 December 2026, reference k3zksg) adds Proposition B (the limit of size arguments), the almost-all corollaries and Proposition C (a Bernoulli-number criterion for the cube root), after the adversarial review in [REVIEW.md](REVIEW.md). [SUBMISSION_5.md](SUBMISSION_5.md) (24 December 2026, reference 3k8yd9, **public**) sends the cube-root analysis of [CUBE_ROOT.md](CUBE_ROOT.md) after review rounds 4–5. [SPIN9.md](SPIN9.md) (24 December 2026) carries the Koymans–Uttenthal spin method to the case $q\equiv1\pmod9$ of the cube root: type II unconditional, type I reduced to cubic character sums of length $X^{1/6}$, so density $1/3$ conditional on the short character sum Conjecture $C_6$ and on completing the outline of the type I bound (its Proposition 5). The prediction is heuristic. **The problem remains open.**

**Proved results.**
* **Upper bound** ([UPPER_BOUND.md](UPPER_BOUND.md)): $A(x)\le(0.6484+o(1))\,x/\sqrt{\log x\log\log x}$, via a divisor count of $n!+1$ and Stewart's lemma. The same order was obtained earlier by Jain, and it is superseded by Rusakiewicz's $x/\log x$.
* **Incidence criterion** ([PIGEONHOLE.md](PIGEONHOLE.md)): the answer is no as soon as $\#\{(n,q): n\le N,\ q\le N^K \text{ prime},\ q\mid n!+1\}\ge N+N^{2/3+\delta}$ infinitely often, for some fixed $K$. The data give $1.48N$ at $N=1000$, $K=3$, in agreement with the model $\approx\frac94\pi(N)+N\log K$. Unconditionally only $\pi(N)$ is known. Closing this gap, which amounts to equidistribution of $n!\bmod q$ at level $N^K$ with $K>e$, is where a solution would have to come from.
* **Wilson quotients:** $A(x)\ge\#\{p: p\,P^-(\tfrac{(p-1)!+1}{p})<x\}$.
* **Conditional answer** ([CONDITIONAL.md](CONDITIONAL.md)):
  * The answer is no if $(p-1)!\equiv-1\pmod q$ for at least $y^c$ pairs of primes $p\le y<q\le y^K$, for some fixed $K$ and $c>0$. The random model predicts $\approx\pi(y)\log K$ pairs.
  * Under the asymptotic forms of the hypotheses, $A(x)\ge(8+o(1))\sqrt x/\log^2x$, and $A(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ with all three mechanisms.
  * Every hypothesis is tested on the data up to $10^{12}$, with ratios 0.996, 1.009 and 1.002 for the three mechanisms.
  * A positive answer would require the residues of $n!$ modulo $n+1$ and modulo a prime $q>n+1$ to be almost exclusive at $-1$. In the data they are independent.
* **A doubly forced family** ([JACOBI_FAMILY.md](JACOBI_FAMILY.md)). For odd $s$, if $p=(9s^2+1)/2$ and $q=(27s^2+1)/4$ are prime and $((q-1)/3)!\equiv1\pmod q$, then $pq\mid(p-1)!+1$: Wilson at $p$ and the third-index lemma at $q$, with $p-1=\frac{2(q-1)}3$. Examples: $2381\cdot3571$, $59513\cdot89269$. So the answer is no under Bateman–Horn for this pair of quadratics plus a lower bound for how often the cube root of unity $((q-1)/3)!$ is 1; this replaces the two-prime coincidence by a one-prime condition. The data agree: 192 prime pairs with $s\le12000$ against 168 from Bateman–Horn; the cube root is 1 for 32% of the 1109 primes $q$; 8 members lie below $10^{14}$, all present in Rusakiewicz's list. It is one of three possible doubly forced families, and the only one with a single non-standard condition. The cube root has an exact description by Bernoulli numbers (Proposition C): $((q-1)/3)!\equiv1$ if and only if $B_{2,\chi}\equiv\chi(3)\pmod 3$ for a cubic character $\chi$ mod $q$, equivalently $T=\sum_{0<a<q/3}\chi(a)=-\frac12\bar\chi(3)B_{1,\chi\psi}\equiv-1\pmod3$. The norm of $T$ is the relative class number of the sextic field of conductor $3q$, but the criterion is about which associate $T$ is, which the class number does not see. So the non-standard input is a congruence for $L(-1,\chi)$ modulo 3. **The cube root as a problem in itself** ([CUBE_ROOT.md](CUBE_ROOT.md)): for $q\equiv1\pmod9$ the cube class of $((q-1)/3)!$ is explicit, $\omega^{2M}M^{-(q-1)/9}\bmod\pi$ (Theorem A), and its equidistribution is equivalent to an open case of the Weston–Zaurova conjecture ($a_q$ of $y^2=x^3+16$ as a ninth power); for $q\equiv4,7\pmod9$, which contains every level-0 prime, it is a $q$-adic analogue of Kummer's problem on cubic Gauss sums. Data: uniform on all 108,339 primes below $3\cdot10^6$ and on 31.7 million primes $q\equiv1\pmod9$ below $4\cdot10^9$.
* **Unconditional average bound and a better constant** ([UPPER_BOUND.md](UPPER_BOUND.md), Lemma T and Theorem T). Stewart's lemma looks at pairs of consecutive solutions of $n!\equiv\lambda\pmod p$. A *triple* of consecutive solutions with gaps $h,h'$ is a common root of $(X+1)\cdots(X+h)-1$ and $(X+h+1)\cdots(X+h+h')-1$, so $p$ divides their resultant, a fixed nonzero integer of size $e^{O(hh'\log(h+h'))}$. Such an integer has few prime factors in $(Q,2Q]$, and summing over primes gives $\sum_{p<Y}|N_p|\ll Y^{8/5}(\log Y)^{-4/5}$, against $Y^{5/3}$ from Stewart. With Rusakiewicz's Remark 2.3.1 this gives, unconditionally, $A(x)\le(0.537960+o(1))\,x/\log x$ (his constant was 0.592551). It also gives: for almost all $p$, no value is taken by $n!$, $n<p$, more than $p^{3/5+\varepsilon}$ times.
* **Factorials modulo almost all primes** ([FACTORIALS_MOD_P.md](FACTORIALS_MOD_P.md)). Lemma T holds for every residue and every interval, so it gives short-interval results for almost all primes. For all but $O(Q^{1-4\delta})$ primes $p\in(Q,2Q]$, no value is taken by $n!$ more than twice on any interval of length $\le Q^{1/4-\delta}$, so such an interval gives at least $N/2$ distinct residues. On longer intervals ($p^{1/4}\le N\le p$) each value is taken at most $N^{4/5}p^{-1/5+\varepsilon}$ times, giving at least $(Np)^{1/5-\varepsilon}$ distinct residues. For all $p$ the known bounds are $\sqrt N$, or $\sqrt{3N/2}$ for $N\gg p^{1/4}$ (Klurman–Munsch).
* **Power saving for structured witnesses** ([UPPER_BOUND.md](UPPER_BOUND.md), Theorems S and S′). The two-prime terms whose witness determines one of the primes by a fixed affine map number $O(x^{4/5}(\log x)^{1/5})$. This covers $n=p-1$ (Wilson), $n=\frac{p-1}2$, $n=\frac{q-1}2$ (Mordell), the third and sixth indices, and $r-1-n\le J$ (the last with an extra factor $J$). The proof counts from the *other* prime, with Theorem T and, for short intervals, Lemma A (Stewart's lemma averaged over primes). Small witnesses ($n\le p^\theta$, $\theta<2/3$) and witnesses near $p$ ($p-1-n\le p^\theta$, $\theta<1/2$) also get power savings. At $10^{14}$ these regions hold 57.9% of the two-prime terms; the order $x/\log x$ comes only from the remaining 42.1% (generic witnesses in $(p^{2/3},p-p^{1/2})$) and from terms with $\Omega\ge3$. Submission hqfz4c had $x^{6/7}$, and xuwyyx had $x^{5/6}$.
* **Under GRH** ([UPPER_BOUND.md](UPPER_BOUND.md), Lemma I and Theorem G; now superseded). Schur's irreducibility of $(X+1)\cdots(X+h)-1$ and effective Chebotarev give $\sum_{p<Y}|N_p|\ll Y^{13/8}\log Y$ under GRH. Theorem T does better without hypotheses.
* **No other forced mechanisms up to denominator 60** ([SPECIAL_INDICES.md](SPECIAL_INDICES.md)). A scan of all 1101 fractional indices $k(p-1)/M$, $M\le60$, over the complete $N_p$ for $p\le10^7$ finds only the known ones (1/2, 2/3, 1/6, 5/6) as significant. The indices 3/8 and 5/8 occur only on a sparse set of primes. We prove $((3(p-1)/8)!)^4\equiv a\,(\frac{p-1}2)!/(4y^2)\equiv\pm b/(4y^2)\pmod p$, where $p=a^2+b^2=x^2+2y^2$, from Gauss's congruence, one classical order-8 binomial congruence and an elementary duplication identity. So these indices force $4y^2\equiv\pm b\pmod p$, which leaves $O(X^{3/4})$ primes up to $X$. Every mechanism with denominator $\ge3$ lives on a density-zero set of primes and needs a root-of-unity condition.
* **Almost-all suffices for the upper bound** ([UPPER_BOUND.md](UPPER_BOUND.md)). If $|N_p|\le p^\theta$ outside a set of primes of relative density zero, then $A(x)\le(c(\theta)+o(1))x/\log x$ with Rusakiewicz's $c(\theta)\to0$. An average bound is not needed.

**Exact enumeration.** Every composite $u<10^{12}$ dividing some $n!+1$ is listed with its least witness $n$, in [enum_1e12.txt](enum_1e12.txt). Five checks were made:
* brute force to $10^7$;
* an independent program to $10^8$;
* direct re-verification of all 29,985 terms;
* agreement with the OEIS b-files at $10^8$ (719 terms) and $10^{10}$ (4562 terms);
* consistency between the runs at $10^9$, $10^{11}$ and $10^{12}$.

| $x$ | $10^6$ | $10^8$ | $10^{10}$ | $10^{11}$ | $10^{12}$ |
|---|---|---|---|---|---|
| $A(x)$ | 131 | 719 | 4562 | 11602 | **29985** |

**Random-model theorem** ([RANDOM_MODEL.md](RANDOM_MODEL.md)). In a random model for the sets $N_p$ that keeps Wilson's theorem, the reflection orbits and Mordell's theorem, we prove that $A^*(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ almost surely, with fluctuations of order $\sqrt{\text{mean}}$.

**Second-order term** ([SECOND_ORDER.md](SECOND_ORDER.md)). In the model, $\mathbb EA^*(x)=(16+2\sqrt2)\frac{\sqrt x}{L^2}\big(1+\frac4L+\frac{31.66}{L^2}+\cdots\big)$. The coefficient 4 is exact for every mechanism. The leading term is 16–29% below the data; the closed-form integral behind the expansion is within 0.5% of the two-prime counts from $10^{11}$ to $10^{14}$. It predicts the effective exponent $\log A/\log x$ (0.3800 against 0.3803 observed at $10^{14}$), which reaches 0.45 only near $x=10^{61}$.

**Predictions** ([PREDICTIONS.md](PREDICTIONS.md)). The model, run with the true $N_p$ for $p\le10^7$, is within one standard deviation of the counts at $10^{12}$, $10^{13}$ and $10^{14}$. For the two-prime terms it predicts $574{,}380\pm966$ at $10^{15}$ and $1{,}579{,}859\pm1{,}576$ at $10^{16}$.

**Second moment** ([SECOND_MOMENT.md](SECOND_MOMENT.md)). Two-prime terms cluster by witness: one $n$ can give many $u$. The dispersion $\sum_nc_n^2/\sum_nc_n$ is 1.870 at $10^{12}$ and 1.677 at $10^{14}$. The model predicts 1.874 and 1.689 with no free parameter. With this variance, the two-prime counts deviate from the model by $+0.53$ and $-0.39$ standard deviations.

**Special indices** ([SPECIAL_INDICES.md](SPECIAL_INDICES.md)). The quarter indices $\frac{p-1}4,\frac{3(p-1)}4$ are never solutions of $n!\equiv-1$ (proved via Gauss's congruence). Likewise $\frac{p-1}3$ is never a solution, and $\frac{2(p-1)}3$ is one only if $4p=1+27s^2$. On those primes $((p-1)/3)!$ is a cube root of unity (proved via Jacobi's binomial congruence; 24 of the 66 such primes below $2\cdot10^6$ have it equal to 1). This matches the Jacobi primes of Cosgrave–Dilcher. These thin families do not affect the asymptotics.

**Side result on #1072** ([SIDE_1072.md](SIDE_1072.md)). The same model predicts the whole limiting distribution of $f(p)/p$, where $f(p)$ is the least $n$ with $p\mid n!+1$. The data for $p\le10^6$ match it to two or three decimal places in each class mod 4. Heuristically this answers #1072: there are infinitely many primes with $f(p)=p-1$ (density $\tfrac34e^{-3/4}=0.354$, against the $o(x/\log x)$ belief reported on the problem page), and $f(p)/p\not\to0$ on a density-one set.

## Files

| file | purpose |
|---|---|
| [enumerate.c](enumerate.c) | exact enumeration (prime-by-prime factorial loops, OpenMP) |
| [run.sh](run.sh) | driver: `./run.sh X tag` writes `enum_tag.txt`, `pairs_tag.txt`, `run_tag.err` |
| [brute.c](brute.c) | brute force, the OEIS test applied to each composite |
| [verify_independent.c](verify_independent.c) | second enumeration, organised by least prime factor |
| [verify_terms.c](verify_terms.c) | re-checks each listed term directly |
| [heuristic2.py](heuristic2.py), [constant_check.py](constant_check.py) | model $M(x)$, $N_p$ statistics, comparison tables |
| [incidences.c](incidences.c), [pigeonhole_check.py](pigeonhole_check.py) | incidence counts $I(N,Q)$ for the criterion |
| [wilson_check.c](wilson_check.c), [mordell_primes.c](mordell_primes.c), [mechanism_check.py](mechanism_check.py), [hypothesis_check.py](hypothesis_check.py) | tests of the hypotheses of CONDITIONAL.md |
| [np_scan.c](np_scan.c), [np_analysis.py](np_analysis.py), [Np_1e7.txt.gz](Np_1e7.txt.gz) | complete $N_p$ for $p\le10^7$ and the Mordell set to $1.414\cdot10^7$; tests of D\*, W\*, A\*, B\* to $10^{14}$ and of #1072 to $10^7$ |
| [wilson_1e14.py](wilson_1e14.py) | out-of-sample test of the Wilson hypothesis W\* at $10^{13}$, $10^{14}$ |
| [predictions.py](predictions.py), [PREDICTIONS.md](PREDICTIONS.md) | pre-registered predictions $A_2(10^{15})=574{,}380\pm966$, $A_2(10^{16})=1{,}579{,}859\pm1{,}576$ |
| [c_theta_check.py](c_theta_check.py) | independent recomputation of the constant $0.537960$ of Theorem T |
| [second_order.py](second_order.py) | expansion $1+4/L+31.66/L^2$ of the model mean and comparison with the counts to $10^{14}$ |
| [second_moment.py](second_moment.py) | clustering of terms by witness: observed and predicted dispersion |
| [model_terms.py](model_terms.py) | model expectation of three-prime terms and size of fluctuations |
| [composition_1e14.log](composition_1e14.log) | out-of-sample test of the model on Rusakiewicz's list to $10^{14}$ |
| [side_1072.py](side_1072.py) | distribution of $f(p)/p$ for problem #1072 |
| [fractional_indices.py](fractional_indices.py), [third_indices.c](third_indices.c) | solutions at fractional indices $j(p-1)/m$; check of the third-index lemma to $2\cdot10^6$ |
| [barrier_random.c](barrier_random.c) | Proposition B: random sets that satisfy all the size constraints used in this work (Lemma T, Stewart, Lemma A, counting from $n$) and reach $Q^{8/5}(\log Q)^{-4/5}$, checked for $Q=10^5,10^6,10^7$ |
| [cubic_mordell.py](cubic_mordell.py), [bernoulli_mod3.c](bernoulli_mod3.c), [gauss_cube.c](gauss_cube.c) | Proposition C: the cube root $((q-1)/3)!$ via $B_{1,\chi\psi}$ and $B_{2,\chi}$ modulo 3 (exact in $\mathbb Z[\omega]$); independence from the cubic Gauss sum |
| [cuberoot.c](cuberoot.c), [cuberoot_analysis.py](cuberoot_analysis.py), [fast9.c](fast9.c), [fast9e.c](fast9e.c), [ell_test.c](ell_test.c), [fixedM.c](fixedM.c), [fixedM_classes.c](fixedM_classes.c), [level0.c](level0.c) | CUBE_ROOT.md: cube class of $((q-1)/3)!$ for all $q<3\cdot10^6$, Theorem A checks, the case $q\equiv1\pmod9$ to $4\cdot10^9$, prime factors of $M$, fixed-$M$ families, level-0 primes to $10^9$ |
| [spin9_check.py](spin9_check.py), [spin9_z9.py](spin9_z9.py), [spin9_tests.py](spin9_tests.py), [spin9_tests2.py](spin9_tests2.py) | SPIN9.md: arithmetic in $\mathbb Z[\zeta_9]$, ninth-power symbols, checks of Propositions 1–4 (spin of degree-1 primes, twisted multiplicativity, field lowering) |
| [jacobi_family.c](jacobi_family.c), [jacobi_bh.py](jacobi_bh.py), [structured_scan.py](structured_scan.py), [verify_family.c](verify_family.c), [stewart_check.py](stewart_check.py), [lemma_a_check.py](lemma_a_check.py), [region_shares.py](region_shares.py), [fraction_scan.py](fraction_scan.py), [octic_check.c](octic_check.c) | the doubly forced family: cube roots $((q-1)/3)!$ for $s\le12000$ ([jf_12000.txt](jf_12000.txt)), Bateman–Horn comparison, members ([jacobi_members.txt](jacobi_members.txt)), scan of the $10^{14}$ list for fractional witnesses |

Build: `gcc -O3 -march=native -fopenmp -o enumerate enumerate.c -lm`.

Developed with Claude (Anthropic). No human review yet; an adversarial review by a separate Claude instance (23 December 2026) is recorded in [REVIEW.md](REVIEW.md).
