# Erdős #1073 · Draft for submission (not submitted)

**Mateo Cebrián Fraile** · 23 December 2026 · Partial results building on prior work, for review

**Prior work, which this submission does not claim.** B. Jain (Zenodo doi:10.5281/zenodo.25141004, 12 Dec 2026) has $A(x)\ll x/\sqrt{\log x\log\log x}$, the list to $10^{12}$ and the conjecture $A(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$. J. Rusakiewicz ([submission xwnxwp](https://erdosproblemaday.com/submission/xwnxwp)) has $A(x)\le(0.5926+o(1))x/\log x$, the list to $10^{14}$, the BHT model for $g(p)$, and the route through pairs $q\mid(p-1)!+1$. We obtained the first three independently; our data agree with both. Details: [PRIOR_WORK.md](PRIOR_WORK.md).

**What we add.**

1. **Incidence criterion** ([PIGEONHOLE.md](PIGEONHOLE.md)). Let $I(N,Q)=\#\{(n,q): n\le N,\ q\le Q\text{ prime},\ q\mid n!+1\}$. If $I(N,N^K)\ge N+N^{2/3+\delta}$ for infinitely many $N$, then $A(x)\ge x^{\delta/(2K)+o(1)}$ infinitely often. It uses every witness, not only $n=p-1$; Stewart's bound controls multiplicity. Unconditionally only $I\ge\pi(N+1)$ is known; the model predicts $\approx N\log K$, and the data give $1.48N$ at $N=1000$, $K=3$. The missing input is an equidistribution of $n!\bmod q$ at level $N^K$, $K>e$.
2. **Conditional results** ([CONDITIONAL.md](CONDITIONAL.md), Theorems 2–4):
   * a negative answer from a positive proportion of predicted incidences, with no primality condition;
   * a positive answer would force the residues of $n!$ modulo $n+1$ and modulo a prime $q>n+1$ to be almost exclusive at $-1$; in the data they are independent;
   * the conditional asymptotic $(16+2\sqrt2)\sqrt x/\log^2x$ assembled mechanism by mechanism, each hypothesis tested to $10^{12}$ (ratios 0.996, 1.009, 1.002).
3. **Theorem in the random model** ([RANDOM_MODEL.md](RANDOM_MODEL.md)). In the model that keeps Wilson, the reflection orbits and Mordell, $A^*(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ almost surely, with variance $O(\sqrt x/\log^2x)$.
4. **Out-of-sample test at $10^{14}$** on Rusakiewicz's list ([PRIOR_WORK.md](PRIOR_WORK.md)):
   * two-prime terms: 210,892 observed against 211,127 predicted (ratio 0.9989, $z=-0.39$ with the model's own variance);
   * second moment ([SECOND_MOMENT.md](SECOND_MOMENT.md)): the dispersion of terms by witness is 1.870 at $10^{12}$ and 1.677 at $10^{14}$; the model predicts 1.874 and 1.689, with no free parameter;
   * by mechanism, using the complete sets $N_p$ for all $p\le10^7$ (computed here): Wilson 0.995, generic 1.003, Mordell family 0.994; every witness of his list agrees with our $N_p$ (326,522 checks);
   * terms with $\Omega\ge3$: 689 observed against 628 predicted. The excess is not significant ($z=+0.95$) once clustering is counted: the 689 terms come from 356 witnesses, with dispersion factor 6.75.
5. **A doubly forced family** ([JACOBI_FAMILY.md](JACOBI_FAMILY.md)). For odd $s$, if $p=(9s^2+1)/2$ and $q=(27s^2+1)/4$ are prime and $((q-1)/3)!\equiv1\pmod q$, then $pq\mid(p-1)!+1$, since $p-1=\frac{2(q-1)}3$. Hence the answer is no under the Bateman–Horn conjecture for this pair together with a lower bound for the frequency of that cube root; no two-prime coincidence is assumed. The data agree with Bateman–Horn (192 pairs with $s\le12000$, against 168 predicted). The root is 1 for 32% of the 1109 primes $q$. There are 8 members below $10^{14}$, all in Rusakiewicz's list. Among all ways a witness can be forced at two primes, this is the only one with a single non-standard condition.
6. **Upper bounds** ([UPPER_BOUND.md](UPPER_BOUND.md)):
   * Theorem S: for any fixed affine map $\varphi$, the two-prime terms $pq<x$ with a witness $n$ such that $\varphi(n)\in\{p,q\}$ number $O(x^{6/7})$, uniformly in $\varphi$. This covers the Wilson, Mordell, third-index and sixth-index witnesses (57% of the two-prime terms at $10^{14}$) and the witnesses with $r-1-n\le J$, the last with $O(Jx^{6/7})$. The proof counts from the prime that $\varphi$ does not determine, using Stewart's lemma on short intervals, so the $x/\log x$ barrier comes only from generic witnesses and from terms with $\Omega\ge3$.
   * In Rusakiewicz's argument a bound $|N_p|\le p^\theta$ for all primes outside a set of relative density zero already gives the constant $c(\theta)$; an average bound is not needed.
7. **Special indices** ([SPECIAL_INDICES.md](SPECIAL_INDICES.md)), short consequences of Gauss's and Jacobi's congruences (partly classical):
   * $\frac{p-1}4,\frac{3(p-1)}4,\frac{p-1}3$ never satisfy $n!\equiv-1\pmod p$;
   * $\frac{2(p-1)}3$ does only when $4p=1+27s^2$, and then $((p-1)/3)!$ is a cube root of unity;
   * checked for all primes $p\equiv1\pmod3$ up to $2\cdot10^6$.
8. **#1072** ([SIDE_1072.md](SIDE_1072.md)): the model's limiting distribution of $f(p)/p$ matches the data for $p\le10^7$ to within the statistical error ($\approx0.001$); this includes the density $\frac34e^{-3/4}$ of primes with $f(p)=p-1$ (also implied by the BHT model).

The problem remains open. All of this was done with Claude (Anthropic, Opus models). No human mathematician has reviewed it.
