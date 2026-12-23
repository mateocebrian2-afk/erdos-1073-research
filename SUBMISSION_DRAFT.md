# Erdős #1073 · Draft for submission

**Mateo Cebrián Fraile** · 23 December 2026 · Heuristic answer and computations, for review

Let $A(x)$ count the composite $u<x$ dividing some $n!+1$. I would like to submit the following for evaluation.

1. **Predicted answer: no.** A parameter-free random model predicts $A(x)\sim(16+2\sqrt2)\sqrt x/(\log x)^2$, hence $A(x)=x^{1/2+o(1)}$. Its ingredients are checked separately against data:
   * Wilson's theorem;
   * the reflection $n!(p-1-n)!\equiv(-1)^{n+1}\pmod p$;
   * Mordell's theorem on $((p-1)/2)!$, which gives a mean of $9/4$ solutions $n<p$ of $n!\equiv-1\pmod p$ (observed 2.25);
   * a secondary family with witness $n=(q-1)/2$, which accounts for 4.3% of the terms (4.4% predicted).

   The finite form of the model matches the exact count to within 3% for $10^8\le x\le10^{12}$. See the [note](NOTE.md).
2. **Exact enumeration to $10^{12}$: $A(10^{12})=29985$.** All composite $u<10^{12}$ with their least witnesses. This is checked by brute force to $10^7$, by an independent program to $10^8$, by direct re-verification of all 29,985 terms, and by agreement with the OEIS b-files ($A(10^8)=719$, $A(10^{10})=4562$).
3. **Elementary facts.** Lemma 3 of the note gives the bound $A(x)\ge\#\{p: p\,P^-(((p-1)!+1)/p)<x\}$. So a positive answer would force Wilson quotients to have almost no prime factors below any fixed power of $p$. The trivial bound $A(x)\ll x/\log\log x$ is also included.

4. **Upper bound** ([proof](UPPER_BOUND.md)): $A(x)\le(2e^{-\gamma}/\sqrt3+o(1))\,x/\sqrt{\log x\log\log x}$. It combines a divisor count of $n!+1$ with Stewart's bound $|N_p|\ll p^{2/3}$. We know of no earlier bound better than $x/\log\log x$.
5. **Conditional negative answer** ([proofs and tests](CONDITIONAL.md)).
   * If $(p-1)!\equiv-1\pmod q$ holds for at least $y^c$ pairs of primes $p\le y<q\le y^K$ (some fixed $K$ and $c>0$), then $A(x)\ge\frac12x^{c/(K+1)}$ infinitely often. The model predicts $\approx\pi(y)\log K$ such pairs.
   * The answer is also no under a hypothesis free of primality ([incidence criterion](PIGEONHOLE.md)).
   * Under asymptotic forms of the hypotheses, $A(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$.
   * Each hypothesis is tested separately up to $10^{12}$: the three mechanisms give ratios 0.996, 1.009 and 1.002 to their models.
   * A positive answer would force the residues of $n!$ modulo $n+1$ and modulo a prime $q>n+1$ to be almost exclusive at $-1$. In the data they are independent.

6. **Random-model theorem** ([proof](RANDOM_MODEL.md)): in the structured random model (Wilson, reflection orbits, Mordell), $A^*(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ almost surely, with variance $O(\sqrt x/\log^2x)$. The data at $10^{12}$ are within one standard deviation of each model mechanism.

The model also predicts the full limiting distribution of $f(p)/p$ in #1072, including the density $\frac34e^{-3/4}\approx0.354$ of primes with $f(p)=p-1$. The data for $p\le10^6$ agree to two or three decimal places ([details](SIDE_1072.md)).

The problem remains open: neither $A(x)\ge x^{c}$ unconditionally nor any power-saving upper bound is proved. These computations and arguments were developed with Claude (Anthropic). Independent review would be welcome.
