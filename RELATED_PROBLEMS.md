# Related Erdős problems and other repositories (24 December 2026)

We looked for problems close to #1073, and for solutions or repositories whose methods might apply. Statements come from Google DeepMind's Formal Conjectures, statuses from teorth/erdosproblems (pulled 24 December 2026), and repositories from a GitHub search.

## Neighbouring problems

| # | Question | Status | What is known | Use for #1073 |
|---|---|---|---|---|
| 1072 | $f(p)$ = least $n$ with $p\mid n!+1$: is $f(p)=p-1$ infinitely often? Is $f(p)/p\to0$ for almost all $p$? | open | erdosproblemaday report (July 2026): Wilson reflection, $f(p)=p-1-K(p)$. Lai's theorem gives $f(p)/p<0.1382$ infinitely often. | None beyond SIDE_1072.md. |
| 1074 | Density of EHS numbers and of Pillai primes | open | Erdős–Hardy–Subbarao: both sets are infinite. | None. |
| 1058 | Is $n!+1$ divisible only by $p_k,p_{k+1}$ (with $p_{k-1}\le n<p_k$) for only finitely many $n$? | solved (Luca 2001: only $n\le5$) | Sizes plus congruences. | An upper-type statement; no help for a lower bound. |
| 977 | Does $P(n!+1)/n\to\infty$? | open for $n!+1$ | Under abc, $P(n!+1)>(1+o(1))n\log n$ (Murty–Wong). Lai: $\limsup P(n!+1)/n\ge1+9\log2$, with positive lower density. | Concerns the *largest* prime factor. #1073 needs two *small* prime factors of the same $n!+1$. |
| 478 | Is $\#\{k!\bmod p\}\sim(1-1/e)p$? | open | Rokowska–Schinzel; Klurman–Munsch average the roots of $t(t+1)\cdots(t+n-1)-1$ over primes; Grebennikov et al. | Klurman–Munsch is the ancestor of the averaging over primes in Theorem T; already credited. |
| 398 | Brocard: $n!+1=m^2$ only for $n=4,5,7$? | solved in Lean (December 2026: Tariolle; Berish; an earlier "dihedral" preprint) | A signed height inequality, of abc type, for $X$ and $X-1$ dividing $n!$, taken from OpenAI's Lean development for Beal's conjecture. | Specific to squares, since $(m-1)(m+1)=n!$. The inequality bounds powerful parts, not small prime factors. No help. |
| 405 | $(p-1)!+a^{p-1}=p^k$ | solved (Brindza–Erdős; Yu–Liu) | Wilson quotients. | None. |
| 1057 | Carmichael numbers: is $C(x)=x^{1-o(1)}$? | open | Alford–Granville–Pomerance: $C(x)\ge x^{2/7}$, infinitely many. Erdős: $C(x)\le x\exp(-c\log x\log_3x/\log_2x)$. | The closest structural analogue; see below. |

### Why the Carmichael method does not transfer

Alford, Granville and Pomerance obtain $x^{c}$ composites with a congruence property in two steps.

1. They find many primes $p$ with $p-1\mid L$, using primes in arithmetic progressions. This property can be arranged for many primes at once, and it makes $p\mid a^L-1$ for every $a$.
2. Subset products in the group $(\mathbb Z/L\mathbb Z)^\times$ then give many composites $u\equiv1\pmod L$.

For $n!+1$ there is no property of $p$, arrangeable for many primes at once, that forces $p\mid n!+1$ for a common $n$. Whether $p$ divides $n!+1$ depends on $n!\bmod p$, which behaves randomly. Erdős's upper bound for Carmichael numbers uses $\lambda(u)\mid u-1$, which also has no analogue here.

The closest thing in our work to the Alford–Granville–Pomerance construction is the doubly forced family (JACOBI_FAMILY.md). There, Wilson's theorem and Jacobi's congruence force both divisibilities by structure. It needs Bateman–Horn for two quadratics, for which there is no unconditional analogue of step 1, and the cube-root congruence of Proposition C.

## Other repositories

* **philip-how/number-theory-proofs.** AI-assisted proof notes, mainly on squarefree values of shifted factorials (#1102). By the commit dates it has, before us:
  * the triple–resultant average bound, our Lemma T and Theorem T, in `proofs/factorial-residue-fibre-average.md`, 17 December 2026. It works modulo every prime power.
  * the almost-all statements, our FACTORIALS_MOD_P.md Corollaries 1 and 2 or stronger, in `factorial-average-residue-multiplicity-resultants.md`, 19 December 2026.
  * the constant $0.538$, in `factorial-composite-divisor-count.md`, 21 December 2026.
  * Jacobi relations near thirds, quarters, sixths and eighths, 18 December 2026, which are related to our special-index lemmas.

  Results there that we do not have:
  * composite divisors with a repeated prime number at most $x\exp(-c\sqrt{\log x\log\log x})$;
  * fixed menus of shifts;
  * a conditional statement: if $\sum_{p\le Y}\#\{n<p:n!\equiv-1\}\ll Y(\log Y)^B$, then $A(x)\ll x\log\log x/(\log x)^2$.

  We found nothing there on a barrier for $3/5$, on doubly forced families, or on the cube root $((q-1)/3)!$. See PRIOR_WORK.md.
* **jrusakie/erdos-1073** (Rusakiewicz; last commit 22 December 2026) and **BhavJain07/open-problems-results** (Jain): already credited in PRIOR_WORK.md.
* **przchojecki/agentic-erdos**, **neelsomani/gpt-erdos**, **kavanaghpatrick/aristotle-math-problems**, **techno-optimist/erdos-frontier-atlas**, **rjwalters/lean-genius**, **lefttosolve2/open-math-agents**: statements, small computations (for example $A(3\cdot10^5)=84$), Lean stubs, and a reduction into semiprime and non-semiprime parts. Nothing beyond what is here.
* **lean4human/…PillaiPrimesHaveRelativeDensity**: only the registration of #1074, with no proof.

## Conclusion

None of these problems or repositories supplies the missing input for #1073, namely two prime factors of the same $n!+1$ with product below $x$, for at least $x^c$ values of $n$. The concrete outcome is a priority correction: Theorem T, its constant and the almost-all corollaries were found first by philip-how. Propositions B and C, the doubly forced family and the conditional answer remain ours, as far as we can tell.
