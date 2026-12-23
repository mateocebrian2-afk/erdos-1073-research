# Prior and parallel work, and what is left that is ours

**23 December 2026.** Several of the results in this repository were obtained earlier, independently, by others. Both works below were also produced with Claude and are not peer reviewed.

* **B. Jain**, preprint, Zenodo doi:10.5281/zenodo.25141004 (12 December 2026). It contains:
  * the upper bound $A(x)\ll x/\sqrt{\log x\log\log x}$ (our [UPPER_BOUND.md](UPPER_BOUND.md));
  * the complete list of the 29,985 composite $u<10^{12}$ (our [enum_1e12.txt](enum_1e12.txt));
  * the conjecture $A(x)\sim(16+2\sqrt2)\sqrt x/(\log x)^2$ with the three witness families (our main prediction, NOTE.md §4).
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
| two distinct primes | 210,892 | 211,127.1 | 0.9989 | −0.51 |
| $\Omega=3$ | 648 | 599.9 | 1.080 | +1.96 |
| $\Omega\ge4$ | 41 | 27.6 | 1.487 | +2.56 |

* Witnesses of the two-prime terms: 89,305 Wilson ($n=p-1$), 22,455 with $n=(p-1)/2$, 9,154 with $n=(q-1)/2$ and 89,978 generic.
* The share of the family $n=(q-1)/2$ is 4.34%, against the predicted $(2\sqrt2-2)/(16+2\sqrt2)=4.40\%$.
* No $u<10^{14}$ has two witnesses; there are 7 prime squares and 4 other non-squarefree terms.

The two-prime part, which carries the asymptotic, is confirmed. The terms with three or more prime factors run above the model at $10^{14}$ (at $10^{12}$ they ran below: 204 against 217). It is a few hundred terms and could be a fluctuation, but it may also point to a correlation the model ignores. For example, a prime $q\mid n!+1$ could make further prime factors of $n!+1$ in the same range more likely. This is worth checking before any claim.

## What remains ours, as far as we know

This depends on the full text of Jain's preprint, which we have not read; we only know its contents through Rusakiewicz's notes.

* The **incidence criterion** ([PIGEONHOLE.md](PIGEONHOLE.md)): $I(N,N^K)\ge N+N^{2/3+\delta}$ suffices. It uses all witnesses $n$, not only $n=p-1$, and Stewart's bound to control multiplicity.
* **CONDITIONAL.md Theorems 2–4**: the primality-free hypothesis, the anti-correlation statement, and the conditional asymptotic built mechanism by mechanism, each tested on data.
* The **almost-sure theorem in the random model** ([RANDOM_MODEL.md](RANDOM_MODEL.md)) with its variance bound.
* The **special-index lemmas** ([SPECIAL_INDICES.md](SPECIAL_INDICES.md)): quarter and third indices. These are short consequences of Gauss's congruences and are very probably classical.
* The **limiting distribution of $f(p)/p$** for #1072 and its check to $10^6$ (SIDE_1072.md). The density $\tfrac34e^{-3/4}$ itself is implied by the BHT model as transferred by Rusakiewicz.
* The **out-of-sample test at $10^{14}$** above, which uses Rusakiewicz's data.
