# Erdős problem #1073: the count of composite divisors of n!+1 should grow like √x/(log x)²

**Mateo Cebrián Fraile** · 23 December 2026 · Partial results and numerical evidence. Not peer reviewed.

## 1. The problem

Let $A(x)$ count the composite $u<x$ such that $u\mid n!+1$ for some $n\ge 0$. Erdős, in discussions with Hardy and Subbarao [HaSu02], asked whether $A(x)\le x^{o(1)}$ ([erdosproblems.com/1073](https://www.erdosproblems.com/1073), Guy A2, OEIS [A256519](https://oeis.org/A256519): 25, 121, 169, 437, 551, …).

**Summary.** We give a probabilistic model that predicts

$$A(x)=(16+2\sqrt2+o(1))\,\frac{\sqrt x}{(\log x)^2}. \tag{1}$$

The model has no free parameters. Its finite form $M(x)$ (§4) matches the exact values of $A(x)$ to within 3% for every $10^{8}\le x\le 10^{12}$. At $x=10^{12}$, $A=29985$ against $M=29664$. The exact values come from a complete enumeration up to $10^{12}$ (§5). The prediction is therefore that **the answer to Erdős's question is no**: $A(x)=x^{1/2+o(1)}$. We also prove some elementary structural facts (§2–3), including a reduction of any lower bound to the smallest prime factor of Wilson quotients. We prove the upper bound $A(x)\ll x/\sqrt{\log x\log\log x}$ (Theorem 5), obtained earlier by Jain and since improved to $x/\log x$ by Rusakiewicz; the list to $10^{12}$ and the constant in (1) are also in Jain's preprint ([PRIOR_WORK.md](PRIOR_WORK.md)). We also reduce a negative answer to an explicit statement about the small prime factors of $n!+1$ (§6, incidence criterion). We do **not** prove (1), nor even $A(x)\ge x^{c}$ for some fixed $c>0$. §6 explains why both directions seem to need new ideas.

Notation: $P^-(u)$ is the least prime factor of $u$. For a prime $p$,
$$N_p=\{\,1\le n<p:\ n!\equiv-1 \pmod p\,\},\qquad W_p=\frac{(p-1)!+1}{p}.$$
By Wilson's theorem $p-1\in N_p$.

## 2. Elementary facts

**Lemma 1.** If $u>1$ and $u\mid n!+1$, then every prime factor of $u$ exceeds $n$. If moreover $u$ is composite, then $n<P^-(u)\le\sqrt u$ and $u\le n!+1$.

*Proof.* A prime $r\le n$ divides $n!$, so it cannot divide $n!+1$. The rest is immediate. ∎

So $u$ is counted exactly when $u$ is composite and $n!\equiv-1\pmod u$ for some $n<P^-(u)$. The whole condition is decided by the finitely many $n<P^-(u)$. This is the test used in OEIS A256519.

**Lemma 2 (reflection).** For a prime $p$ and $0\le n\le p-1$, $\;n!\,(p-1-n)!\equiv(-1)^{n+1}\pmod p$.

*Proof.* $(p-1)!=n!\prod_{j=1}^{p-1-n}(p-j)\equiv(-1)^{p-1-n}n!(p-1-n)!$. Since $(p-1)!\equiv-1$ and $p-1$ is even, the claim follows. ∎

Thus for odd $n$, $n\in N_p\iff p-1-n\in N_p$. For even $n$, $n\in N_p\iff (p-1-n)!\equiv 1$. The middle index $n=(p-1)/2$ is special: $((p-1)/2)!^2\equiv(-1)^{(p+1)/2}$. For $p\equiv1\pmod 4$ it is a square root of $-1$ and never in $N_p$. For $p\equiv3\pmod4$, $p>3$, Mordell [Mo61] showed $((p-1)/2)!\equiv(-1)^{(h(-p)+1)/2}$, where $h(-p)$ is the class number of $\mathbb{Q}(\sqrt{-p})$.

**Lemma 3 (Wilson quotients give a lower bound).** For every prime $p\ge5$, $u_p:=p\cdot P^-(W_p)$ is composite, divides $(p-1)!+1$, and has least prime factor $p$. Hence the $u_p$ are pairwise distinct and
$$A(x)\ \ge\ \#\{p:\ p\,P^-(W_p)<x\}.$$

*Proof.* $W_p>1$ for $p\ge 5$. By Lemma 1 every prime factor of $(p-1)!+1$ is at least $p$, so $P^-(W_p)\ge p$. (Equality holds exactly for Wilson primes, $p^2\mid(p-1)!+1$.) ∎

Consequently, a positive answer to Erdős's question has a strong consequence for every fixed $K$. If $P^-(W_p)\le p^K$ then $u_p\le p^{K+1}$. So all but $y^{o(1)}$ of the primes $p\le y$ would have $P^-(W_p)>p^{K}$. The Buchstab heuristic instead predicts that $W_p$ has no prime factor in $(p,p^t]$ with probability about $1/t$. For $101\le p\le 3000$, the observed fractions with $P^-(W_p)<p^t$ are 0.178, 0.309, 0.412, 0.474 at $t=1.25,1.5,1.75,2$. The heuristic $1-1/t$ gives 0.200, 0.333, 0.429, 0.500.

**Lemma 4 (trivial upper bound).** $A(x)\ll x/\log\log x$.

*Proof.* At most $\sqrt x$ counted $u$ are $\le\sqrt x$. Let $u\in(\sqrt x,x)$ be counted with witness $n$. By Lemma 1, $n!+1\ge u>\sqrt x$, so $n\ge c\log x/\log\log x=:y$. Then $u$ has no prime factor $\le y$. The number of such integers below $x$ is $\ll x\prod_{p\le y}(1-1/p)+2^{\pi(y)}\ll x/\log y$. ∎

**Theorem 5** (same order as [Ja26]; superseded by [Ru26]). $A(x)\le(2e^{-\gamma}/\sqrt3+o(1))\,x/\sqrt{\log x\log\log x}$. For witnesses $n<P^-(u)\le z$, a divisor count of $n!+1$ is combined with Stewart's bound $|N_p|\ll p^{2/3}$ [St04]. The rough numbers $P^-(u)>z$ are bounded by the sieve, and the threshold $z$ is optimised. See [UPPER_BOUND.md](UPPER_BOUND.md). Going down to $x^{1-\delta}$ seems to need control of the divisors of $n!+1$ in a given range, which is not currently available (§6).

## 3. The structure of $N_p$

Lemma 2 splits $\{1,\dots,p-2\}$ into reflection orbits $\{n,p-1-n\}$. If the factorials are otherwise random, then
$$\mathbb{E}\,|N_p| \;=\; \underbrace{1}_{n=p-1}\;+\;\underbrace{1}_{\text{generic orbits}}\;+\;\underbrace{\tfrac14}_{n=(p-1)/2,\ p\equiv 3\ (4)}\;=\;\tfrac94 .$$
Each orbit contributes $2/(p-1)$ in expectation, whatever the parity of $n$. The middle term assumes that $h(-p)\equiv1$ and $h(-p)\equiv 3\pmod 4$ are equally frequent. Data from the enumeration ([constant_check_1e12.txt](constant_check_1e12.txt)), for $30000\le p<10^6$:

| ingredient | prediction | observed |
|---|---|---|
| $p-1\in N_p$ | 1 | 1 (Wilson) |
| $\Pr[((p-1)/2)!\equiv-1 \mid p\equiv 3 \bmod 4]$ | 1/2 | 0.4991 |
| mean number of generic solutions | 1 | 1.0009 |
| mean $\lvert N_p\rvert$ | 2.25 | 2.2509 |

*Side remark on problem #1072.* The same model predicts that the primes with $N_p=\{p-1\}$ (that is, $f(p)=p-1$ in #1072) have relative density
$$\tfrac12 e^{-3/4}+\tfrac12\cdot\tfrac12 e^{-3/4}=\tfrac34 e^{-3/4}\approx 0.354.$$
The naive value is $e^{-1}\approx0.368$. Observed: 0.3547 for $10^4\le p<10^5$ and 0.3532 for $10^5\le p<10^6$ (68,906 primes). This would answer the first part of #1072 positively, again only heuristically. It also runs against the belief, reported there, that the count is $o(x/\log x)$. The full limiting distribution of $f(p)/p$ predicted by the model matches the data for $p\le10^6$ to two or three decimal places, which predicts a negative answer to the second part; see [SIDE_1072.md](SIDE_1072.md).

## 4. The model and the constant $16+2\sqrt2$

By Lemma 1, a counted $u=pq$ with primes $p<q$ needs a witness $n<p$. There are two ways to get one:

* **(a)** $n\in N_p$ and $q\mid n!+1$. For a prime $q>p>n$, model $n!\bmod q$ as uniform, so the probability is $1/q$.
* **(b)** $n=(q-1)/2$ with $q\equiv3\pmod 4$. Here $q\mid n!+1$ exactly when $h(-q)\equiv1\pmod 4$, by Mordell's formula, which we model as probability $1/2$; and we need $p\in((q-1)/2,q)$ with $p\mid n!+1$, which has probability $1/p$.

The integers with three or more prime factors contribute $O(x^{1/3+o(1)})$ in the model, and prime squares $O(\log\log x)$. Hence

$$M(x)=\sum_{p\le\sqrt x}|N_p|\sum_{p<q<x/p}\frac1q\;+\;\frac14\sum_{q<\sqrt{2x}}\ \sum_{(q-1)/2<p<\min(q,\,x/q)}\frac1p. \tag{2}$$

Asymptotically, with $L=\log x$ and $\mathbb{E}|N_p|=9/4$:

* $\displaystyle\sum_{p\le\sqrt x}\log\frac{\log(x/p)}{\log p}=\frac{8\sqrt x}{L^2}\Big(1+\frac4L+O(L^{-2})\Big)$. Put $p=\sqrt x\,e^{-w}$. Then $\log\frac{L/2+w}{L/2-w}=\frac{4w}{L}+\dots$, and the prime density is $\frac{2\sqrt x\,e^{-w}}{L}(1+\frac{2w}{L}+\dots)$. Integrate against $\int_0^\infty w e^{-w}dw=1$ and $\int_0^\infty w^2e^{-w}dw=2$.
* The second sum is $\frac{\sqrt x}{L^2}\big(\log 2+(2\sqrt2-2-\log2)\big)=(2\sqrt2-2)\frac{\sqrt x}{L^2}$. The first piece comes from $q\le\sqrt x$; the second from $\sqrt x<q<\sqrt{2x}$, via $\int_0^{(\log 2)/2}(\log2-2w)e^w\,dw=2\sqrt2-2-\log 2$.

Together: $\frac94\cdot8+2\sqrt2-2=16+2\sqrt2\approx18.83$, which gives (1). The correction factor $1+4/L$ is still about 1.16 at $x=10^{11}$. So the finite model (2) is the right object to compare with the data. The asymptotic constant alone still undershoots by about 20% at $x=10^{12}$.

## 5. Exact computation of $A(x)$ for $x\le 10^{12}$

By Lemma 1 and since $P^-(u)\le u/r$ for any prime $r\mid u$, every prime factor $r$ of a counted $u<X$ divides $n!+1$ for some $n$ with
$$n\le\min\!\big(r-1,\ \lfloor (X-1)/r\rfloor-1\big),\qquad r(n+1)\le n!+1 .$$
[enumerate.c](enumerate.c) runs $n!\bmod r$ over this range for every prime $r$. It uses modulus $r^2$ when $r^2<X$, so prime-square factors are detected. Higher powers are then checked exactly. It collects the pairs $(n,r)$ and outputs every product with at least two prime factors, with multiplicity, that is $<X$. The cost is $\sum_r\min(r,X/r)$ modular multiplications: $6.1\cdot10^{10}$ for $X=10^{11}$, which took 145 s on two cores.

**Checks.**
1. Brute force (the A256519 test applied to every composite $c<X$, [brute.c](brute.c)) agrees at $X=2\cdot10^5$ and $10^7$ (76 and 290 terms).
2. A second program organised by least prime factor ([verify_independent.c](verify_independent.c)) agrees at $X=3\cdot10^7$ and $10^8$ (431 and 719 terms). It uses only plain 128-bit arithmetic and no inversion of pairs.
3. Every term below $10^{12}$ was re-verified directly: composite, least prime factor $>n$, $n!\equiv-1\pmod u$ ([verify_terms.c](verify_terms.c)). Result: 29,985 ok, 0 failures. The run at $10^{12}$ restricted to $u<10^{11}$ is identical to the run at $10^{11}$.
4. Agreement with OEIS at every point compared: terms 1–36, 500 and 710–719 of the b-file. $A(10^8)=719$ is the length of Greathouse's original b-file. $A(10^{10})=4562$ is the length of the current b-file (Saif Ullah, Dec 2026).

| $x$ | $A(x)$ | $M(x)$ | $A/M$ | $A(x)\,(\log x)^2/\sqrt x$ |
|---|---|---|---|---|
| $10^{6}$ | 131 | 132.1 | 0.992 | 25.0 |
| $10^{7}$ | 290 | 308.9 | 0.939 | 23.8 |
| $10^{8}$ | 719 | 734.3 | 0.979 | 24.4 |
| $10^{9}$ | 1837 | 1788.1 | 1.027 | 25.0 |
| $10^{10}$ | 4562 | 4462.3 | 1.022 | 24.2 |
| $10^{11}$ | 11602 | 11391.5 | 1.018 | 23.5 |
| $10^{11.5}$ | 18564 | 18340.2 | 1.012 | 23.1 |
| $10^{12}$ | 29985 | 29663.9 | 1.011 | 22.9 |

Composition of the 29,985 terms below $10^{12}$ ([structure_1e12.txt](structure_1e12.txt)):
* 29,758 are products of two distinct primes. Their least witnesses split as 12,565 Wilson type ($n=p-1$), 3,107 with $n=(p-1)/2$, 1,292 with $n=(q-1)/2$ (mechanism (b)) and 12,794 generic.
* 216 are squarefree with three to five prime factors.
* 7 are prime squares: $5^2, 11^2, 13^2, 47^2, 71^2, 563^2, 613^2$.
* 4 are other non-squarefree terms: $47^2\cdot79$, $13^2\cdot 2834329$, $613^2\cdot 38669$ and $613^2\cdot1685231$.

The 1,292 terms of type (b), 4.3%, match the predicted share $(2\sqrt2-2)/(16+2\sqrt2)=4.4\%$.

## 6. What remains, and why it is hard

* **Disproof: the incidence criterion.** By [PIGEONHOLE.md](PIGEONHOLE.md), the answer is no as soon as $\#\{(n,q): n\le N,\ q\le N^K,\ q\mid n!+1\}\ge N+N^{2/3+\delta}$ for infinitely many $N$. That is, $n!+1$ should have on average slightly more than one prime factor below a fixed power of $N$. The model predicts $\approx N\log K$ for $K>e$, and the data agree within 1–3%: at $N=1000$, $K=3$ there are $1.48N$ incidences. Unconditionally only $\pi(N)$ is known. The statement needed is an equidistribution of $n!\bmod q$ at level $N^K$, $K>e$, above the reach of sieve methods. A second route, via Lemma 3: By Lemma 3 it would suffice to show that, for $\gg y^{c'}$ primes $p\le y$, $W_p$ has a prime factor below $p^{K}$. Equivalently, $(p-1)!\equiv-1\pmod q$ for some prime $q\in(p,p^K)$. Current results on factorials modulo primes give bounds on the number of solutions and on value sets (Garaev–Luca–Shparlinski and recent work). They do not give lower bounds of this kind.
* **Upper bounds.** The structured mechanisms are now under control: the two-prime terms whose witness determines one of the primes (Wilson, Mordell, third and sixth indices) number $O(x^{5/6})$, by an averaged Stewart lemma ([UPPER_BOUND.md](UPPER_BOUND.md), Lemma A and Theorem S); 5/6 is the average-Stewart barrier for this method. Under GRH this barrier moves: Schur's irreducibility of $(X+1)\cdots(X+h)-1$ and effective Chebotarev give $\sum_{p<Y}|N_p|\ll Y^{13/8}\log Y$, hence $A(x)\le(0.5585+o(1))x/\log x$ and structured terms $O(x^{9/11}\log x)$ (Theorem G). What remains is the generic witnesses. Theorem 5 is the limit of the divisor method. The loss comes from the $z$-rough integers, about which nothing factorial-specific is known. Even $|N_p|=O(1)$ would only bring the method down to about $x\log\log x/\log x$. A power saving would need genuinely new information on which rough integers divide some $n!+1$.

* **Conditional answer** ([CONDITIONAL.md](CONDITIONAL.md)). The answer is no under any of the following hypotheses, each of which says that factorials modulo primes behave as in the random model:
  * (Theorem 1) $(p-1)!\equiv-1\pmod q$ for at least $y^c$ pairs $p\le y<q\le y^K$. Only a vanishing fraction of the predicted $\pi(y)\log K$ is needed.
  * (Theorem 2) a positive proportion of the predicted incidences, with no primality involved.
  * (Theorem 4) Under the asymptotic forms, $A(x)\ge(8+o(1))\sqrt x/L^2$ from the Wilson mechanism alone, and $A(x)\sim(16+2\sqrt2)\sqrt x/L^2$ from all of them.
  * ([JACOBI_FAMILY.md](JACOBI_FAMILY.md), Theorem 2) the Bateman–Horn conjecture for $(9s^2+1)/2$ and $(27s^2+1)/4$, together with a positive proportion of $((q-1)/3)!\equiv1$ among those $q$. In that family Wilson's theorem at $p$ and the third-index lemma at $q$ force $pq\mid(p-1)!+1$, so no two-prime coincidence is needed. It gives $A(x)\ge x^{1/4-o(1)}$.

  Each hypothesis is checked separately against the data up to $10^{12}$. The three mechanisms match their models with ratios 0.996, 1.009 and 1.002. A positive answer would force the residues of $n!$ modulo the coprime moduli $n+1$ and $q$ to be almost exclusive at $-1$. In the data they are independent (ratio 0.985–1.007).

* **Rigorous random model** ([RANDOM_MODEL.md](RANDOM_MODEL.md)). In the structured random model that keeps Wilson, the reflection orbits and Mordell's theorem, we prove $A^*(x)\sim(16+2\sqrt2)\sqrt x/L^2$ almost surely, with variance $O(\sqrt x/L^2)$. In the data, the two-prime terms deviate by $+0.53$ standard deviations from the model at $10^{12}$ and $-0.39$ at $10^{14}$, once the clustering of terms by witness is counted. The model predicts that clustering to within 1% ([SECOND_MOMENT.md](SECOND_MOMENT.md)).

Open directions: prove W(K, c) for some $K$ and $c>0$, i.e. a lower bound for solutions of $n!\equiv-1$ modulo $(n+1)q$; obtain any power-saving upper bound; extend the enumeration (the cost is linear in $x$).

These computations and arguments were developed with Claude (Anthropic). Independent review is welcome.

## References

* [HaSu02] G. E. Hardy, M. V. Subbarao, *A modified problem of Pillai and some related questions*, Amer. Math. Monthly 109 (2002), 554–559.
* [St04] C. L. Stewart, *On the greatest and least prime factors of n!+1, II*, Publ. Math. Debrecen 65 (2004), 461–480.
* [La] L. Lai, *On the largest prime divisor of n!+1*, Bull. Aust. Math. Soc. (2025); arXiv:2103.14894.
* [Mo61] L. J. Mordell, *The congruence $((p-1)/2)!\equiv\pm1\pmod p$*, Amer. Math. Monthly 68 (1961), 145–146.
* [Ja26] B. Jain, preprint, Zenodo doi:10.5281/zenodo.25141004 (12 Dec 2026).
* [Ru26] J. Rusakiewicz, github.com/AshSparkSoftware/erdos-1073; erdosproblemaday.com/submission/xwnxwp (21 Dec 2026).
* [BHT] A. Beeren, D. Harvey, T. Trudgian, arXiv:1310.2691 (2013).
* T. F. Bloom, Erdős Problem #1073, https://www.erdosproblems.com/1073.
* OEIS A256519.
