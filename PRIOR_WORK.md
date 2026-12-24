# Prior and parallel work, and what is left that is ours

**23 December 2026.** Several of the results in this repository were obtained earlier, independently, by others. Both works below were also produced with Claude and are not peer reviewed.

* **erdosproblemaday.com working report** on #1073 (28 July 2026, verdict PARTIAL): the elementary bound $A(x)\le(1+o(1))x/\log\log x$, the lower bound $A(x)\ge(1-o(1))\log x/(\log\log x)^2$ from Wilson's theorem, and the certified value $A(2\cdot10^8)=960$.
* **B. Jain**, preprint, Zenodo doi:10.5281/zenodo.25141004 (12 December 2026). It contains:
  * the upper bound $A(x)\ll x/\sqrt{\log x\log\log x}$ (our [UPPER_BOUND.md](UPPER_BOUND.md));
  * the complete list of the 29,985 composite $u<10^{12}$ (our [enum_1e12.txt](enum_1e12.txt));
  * the conjecture $A(x)\sim(16+2\sqrt2)\sqrt x/(\log x)^2$ with the three witness families (our main prediction, NOTE.md §4).
* **philip-how/number-theory-proofs** (AI-assisted proof notes on GitHub, aimed mainly at squarefree values of shifted factorials, Erdős #1102; found by us on 24 December 2026). By the commit dates, several of our results appear there first:
  * `proofs/factorial-residue-fibre-average.md`, **17 December 2026**: the triple–resultant argument and the average bound $\frac1{\pi_X}\sum_{X<p\le2X}F_e(p)\ll1+e^{-1/5}X^{3/5}(\log X)^{1/5}$ for the largest fibre of $n!$ modulo $p^e$. For $e=1$ this is **our Lemma T and Theorem T** (23 December). Their version holds modulo every prime power, and it gives the density-one bound $p^{3/5+\varepsilon}$.
  * `proofs/factorial-average-residue-multiplicity-resultants.md`, **19 December 2026**: the same bound for any set of $M$ primes, with windows of length $N$ and signs $\pm u$. It also has the exceptional-prime count $\#\{p: m_p\ge u\}\ll N^4\log/(u^5\log Y)$, and the statement that outside $O(H^4\log H/\log Y)$ primes every interval of span $\le H$ has at most two hits per class, including $H=Y^{1/4-\varepsilon}$. These are **our Corollaries 1 and 2** in FACTORIALS_MOD_P.md (24 December), in an equivalent or stronger form.
  * `proofs/factorial-composite-divisor-count.md`, **21 December 2026**: $\limsup A(x)\log x/x<0.538$ from the fibre bound and Rusakiewicz-type counting, which is **our constant $0.537960$** (23 December). It also bounds composite divisors with a repeated prime by $x\exp(-c\sqrt{\log x\log\log x})$, and treats fixed menus of shifts.
  * `proofs/factorial-jacobi-corridors.md`, `factorial-interior-jacobi-tubes.md` and `factorial-sextic-and-octic-individual-anchors.md` (18 December 2026): Jacobi and Gross–Koblitz relations for $n!\equiv\pm c$ near the thirds, quarters, sixths and eighths of $p-1$. These are related to our special-index lemmas (quarter, third and eighth indices), which we found independently.
  * `proofs/factorial-composite-fixed-multiplicity-patterns.md` (22 December 2026): divisors of shifted factorials with a fixed pattern of prime exponents, for example $p^2q$.
  * We found no barrier for the exponent $3/5$, no doubly forced family, and nothing on the cube root $((q-1)/3)!$ there.
  So our Theorem T, its constant and the almost-all corollaries are **independent rediscoveries, later than these notes**, and we no longer claim them as new.
* **J. Rusakiewicz** (with Claude Opus 5.5), [github.com/AshSparkSoftware/erdos-1073](https://github.com/AshSparkSoftware/erdos-1073), submitted to erdosproblemaday.com on 21 December 2026, verdict PARTIAL ([submission](https://erdosproblemaday.com/submission/xwnxwp)). It contains:
  * **Theorem 1**: $A(x)\le(0.592551\ldots+o(1))\,x/\log x$. This **supersedes** our upper bound by a factor $\asymp\sqrt{\log x/\log\log x}$;
  * the exact list up to $10^{14}$ ($A(10^{13})=78773$, $A(10^{14})=211588$);
  * the transfer of the Beeren–Harvey–Trudgian model (arXiv:1310.2691, 2013) to $g(p)=|N_p|$: $g(p)\overset d=1+B+2\,\mathrm{Pois}(1/4)+\mathrm{Pois}(1/2)$. This is exactly our model for $N_p$, so $\mathbb E|N_p|=9/4$ and the #1072 density $\tfrac34e^{-3/4}$ (SIDE_1072.md) follow from it;
  * the route "$N(y)\ge y^\delta\Rightarrow$ answer no" via pairs $q\mid(p-1)!+1$, which is our CONDITIONAL.md Theorem 1;
  * a Lean 4 formalisation of the elementary lemmas and of Stewart's bound.

## Agreement of the data

* Our list below $10^{12}$ and Rusakiewicz's are the same set of 29,985 numbers. Jain's agrees with both (as Rusakiewicz reports).
* Our finite model $M(10^{12})=29663.9$ equals the two-prime part $U_2(10^{12})=29663.77$ of Rusakiewicz's implementation of Jain's model ([model_1e14.txt](https://github.com/AshSparkSoftware/erdos-1073/blob/main/data/model_1e14.txt)). It is the same model.

## Out-of-sample test at $10^{14}$

The model has no free parameters, and our tests stopped at $10^{12}$. Rusakiewicz's list to $10^{14}$ gives a test two orders of magnitude further out. Counts from his list, against the truncated model values in his table ([composition_1e14.log](composition_1e14.log)):

| part | observed | model | ratio | $z$ (Poisson) |
|---|---|---|---|---|
| two distinct primes | 210,892 | 211,127.1 | 0.9989 | −0.51 (Poisson); −0.39 with clustering ([SECOND_MOMENT.md](SECOND_MOMENT.md)) |
| $\Omega=3$ | 648 | 599.9 | 1.080 | +1.96 (Poisson) |
| $\Omega\ge4$ | 41 | 27.6 | 1.487 | +2.56 (Poisson) |
| $\Omega\ge3$, clustering-corrected | 689 | 627.5 | 1.098 | **+0.95** |

* Witnesses of the two-prime terms: 89,305 Wilson ($n=p-1$), 22,455 with $n=(p-1)/2$, 9,154 with $n=(q-1)/2$ and 89,978 generic.
* The share of the family $n=(q-1)/2$ is 4.34%, against the predicted $(2\sqrt2-2)/(16+2\sqrt2)=4.40\%$.
* By mechanism (CONDITIONAL.md §5), with our complete $N_p$ for $p\le10^7$: Wilson 89,305 / 89,751.2 (0.995), generic 112,433 / 112,118.0 (1.003), Mordell family 9,154 / 9,211.8 (0.994) ([np_analysis.log](np_analysis.log)).
* All 326,522 witness checks of his list against our sets $N_p$ pass.
* No $u<10^{14}$ has two witnesses; there are 7 prime squares and 4 other non-squarefree terms.

The two-prime part, which carries the asymptotic, is confirmed.

**The excess for $\Omega\ge3$ is not significant.** The Poisson $z$ in the table overstates it, because these terms come in clusters:
* a witness $n$ whose $n!+1$ has $k$ prime factors in range yields $\binom k3$ products at once;
* the 689 terms come from only 356 distinct witnesses; $n=18$ alone gives 37 (from $18!+1=19\cdot23\cdot29\cdot61\cdot67\cdot123610951$), and $n=1662$ and $n=5692$ give 20 each;
* the dispersion factor $\sum_n c_n^2/\sum_n c_n$ is 6.75 at $10^{14}$ (7.08 at $10^{12}$).

With that variance, the deviation is $z=+0.95$ at $10^{14}$ (220 against 214.6, $z=+0.14$, at $10^{12}$). Witnesses with $n!+1<10^{14}$, whose factors are fixed rather than random, account for only 19 of the 689 terms. The same clustering means the variance bound of RANDOM_MODEL.md should not be applied to the $\Omega\ge3$ part with a Poisson constant.

## What remains ours, as far as we know

Checked against the source of Jain's paper ([BhavJain07/open-problems-results](https://github.com/BhavJain07/open-problems-results), `results/erdos-1073/paper/main.tex`). It has elementary lemmas, the upper bound, the computation to $10^{12}$ and the corrected heuristic with its data comparison. It has no criterion for a negative answer, no conditional result, no theorem in the random model, nothing on fractional indices and nothing on #1072. In it, "incidence" names only a computational step.

* The **incidence criterion** ([PIGEONHOLE.md](PIGEONHOLE.md)): $I(N,N^K)\ge N+N^{2/3+\delta}$ suffices. It uses all witnesses $n$, not only $n=p-1$, and Stewart's bound to control multiplicity.
* **CONDITIONAL.md Theorems 2–4**: the primality-free hypothesis, the anti-correlation statement, and the conditional asymptotic built mechanism by mechanism, each tested on data.
* The **almost-sure theorem in the random model** ([RANDOM_MODEL.md](RANDOM_MODEL.md)) with its variance bound.
* The **special-index lemmas** ([SPECIAL_INDICES.md](SPECIAL_INDICES.md)): quarter, third and eighth indices, and the scan of all fractional indices up to denominator 60. Parts of the third-index lemma are classical (Jacobi's congruence; the level-0 Jacobi primes of Cosgrave–Dilcher), and the rest are short consequences.
* The **doubly forced family** ([JACOBI_FAMILY.md](JACOBI_FAMILY.md)): Wilson at $p=(9s^2+1)/2$ and the third index at $q=(27s^2+1)/4$. It gives a negative answer from Bateman–Horn plus a one-prime cube-root condition, and it comes with a classification of all doubly forced witnesses. Neither Jain nor Rusakiewicz has it.
* ~~Theorem T~~ and its constant $0.537960$, and the almost-all corollaries (FACTORIALS_MOD_P.md): **not ours**. philip-how's notes of 17, 19 and 21 December 2026 obtained them first (see above); ours is an independent, later rediscovery.
* **Proposition B** ([UPPER_BOUND.md](UPPER_BOUND.md)): random sets that satisfy every size constraint used in this work and reach $Q^{8/5}(\log Q)^{-4/5}$. So the exponent $8/5$ is the limit of size arguments. We have not seen such a barrier elsewhere.
* **Proposition C** ([JACOBI_FAMILY.md](JACOBI_FAMILY.md)): $((q-1)/3)!\equiv1$ if and only if $B_{2,\chi}\equiv\chi(3)\pmod 3$ for the level-0 Jacobi primes.
* **Theorem S** ([UPPER_BOUND.md](UPPER_BOUND.md)): a power saving for all two-prime terms with a structured witness (Wilson, Mordell, special indices, $r-1-n\le J$): $O(x^{6/7})$ in hqfz4c, $O(x^{5/6})$ with Lemma A (xuwyyx), and now $O(x^{4/5}(\log x)^{1/5})$ with Theorem T. As far as we can see, neither Jain nor Rusakiewicz has a power saving for any family of terms.
* **Theorem G** ([UPPER_BOUND.md](UPPER_BOUND.md)): under GRH, $\sum_{p<Y}|N_p|\ll Y^{13/8}\log Y$. Superseded by Theorem T.
* The remark that an **almost-all bound for $|N_p|$** suffices in Rusakiewicz's upper-bound argument ([UPPER_BOUND.md](UPPER_BOUND.md)), correcting his Remark 2.3.1.
* The **limiting distribution of $f(p)/p$** for #1072 and its check to $10^6$ (SIDE_1072.md). The density $\tfrac34e^{-3/4}$ itself is implied by the BHT model as transferred by Rusakiewicz.
* The **second-order term** $1+4/L+31.66/L^2$ of the model mean and its closed integral form ([SECOND_ORDER.md](SECOND_ORDER.md)); neither Jain's paper nor Rusakiewicz's write-up has a correction term.
* The **out-of-sample test at $10^{14}$** above, which uses Rusakiewicz's data, including the clustering correction for $\Omega\ge3$.
