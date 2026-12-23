# A rigorous random model for Erdős #1073

**Mateo Cebrián Fraile** · 23 December 2026 · A theorem about a probabilistic model, in the spirit of Cramér's model for primes. It does not prove anything about the true factorials. Not peer reviewed.

The heuristic of [NOTE.md](NOTE.md) is made precise here. The model keeps every structural fact about the sets $N_p=\{n<p:\ n!\equiv-1\pmod p\}$ that we know (Wilson's theorem, the reflection, Mordell's theorem). Everything else is replaced by independent randomness. We prove that, almost surely, the model count satisfies the conjectured asymptotic $(16+2\sqrt2)\sqrt x/(\log x)^2$, with fluctuations of order $\sqrt{\text{mean}}$ (asymptotically Poisson; at accessible $x$ the clustering of terms by witness roughly doubles the variance, [SECOND_MOMENT.md](SECOND_MOMENT.md)). The same model predicts the full distribution of $f(p)=\min N_p$ in problem #1072. That prediction matches the data for $p\le10^6$ to two or three decimal places ([SIDE_1072.md](SIDE_1072.md)). This tests the single-prime part of the model. The two-prime part is tested in [CONDITIONAL.md](CONDITIONAL.md) §5.

## 1. The model

For every prime $p\ge5$, independently, let $N_p^\*\subseteq\{1,\dots,p-1\}$ be the random set built as follows. All choices are independent.

* **(M1) Wilson:** $p-1\in N_p^\*$.
* **(M2) Mordell:** if $p\equiv3\pmod4$, then $\frac{p-1}2\in N_p^\*$ with probability $\frac12$. If $p\equiv1\pmod 4$, then $\frac{p-1}2\notin N_p^\*$.
* **(M3) odd orbits:** for each odd $n<\frac{p-1}2$, with probability $\frac1{p-1}$ both $n$ and $p-1-n$ lie in $N_p^\*$. Otherwise neither does.
* **(M4) even orbits:** for each even $n$ with $2\le n<\frac{p-1}2$, with probability $\frac1{p-1}$ exactly $n\in N_p^\*$, and with probability $\frac1{p-1}$ exactly $p-1-n\in N_p^\*$. Otherwise neither.

M3 and M4 encode the reflection $n!\,(p-1-n)!\equiv(-1)^{n+1}\pmod p$ (Lemma 2 of the note). For odd $n$ it forces $n$ and $p-1-n$ to be solutions together. For even $n$ it makes them mutually exclusive, since one of $n!,(p-1-n)!$ is then $\equiv1$. The probability $\frac1{p-1}$ is that of a uniformly distributed value of $n!$ being $-1$. M2 is Mordell's theorem with the sign of $((p-1)/2)!$ taken at random. Independence over $p$ models the Chinese remainder theorem.

For $n<p$ put $\pi_p(n)=\mathbb P(n\in N_p^\*)$. Then:
* $\pi_p(p-1)=1$;
* $\pi_p(\frac{p-1}2)=\frac12[p\equiv3\ (4)]$;
* $\pi_p(n)=\frac1{p-1}$ otherwise.

Counting $\frac{p-1}{2}$ odd and $\frac{p-3}{2}$ even elements, minus the middle one, gives
$$e_p:=\mathbb E|N_p^\*|=2-\frac{2}{p-1}+\tfrac12[p\equiv3\ (4)].$$

The **model count** is
$$A^\*(x)=\#\{u<x:\ u \text{ squarefree},\ \omega(u)\ge2,\ P^-(u)\ge5,\ \exists\,n<P^-(u)\ \text{with}\ n\in N_r^\*\ \text{for every prime } r\mid u\}.$$
This mirrors Lemma 1 of the note: $u\mid n!+1$ exactly when $n!\equiv-1$ modulo every prime factor $r$ of $u$. Non-squarefree terms are left out of the model. There are 11 of them below $10^{12}$.

## 2. The theorem

**Theorem RM.** Let $L=\log x$.
1. $\mathbb E A^\*(x)=(16+2\sqrt2+o(1))\sqrt x/L^2$.
2. $\operatorname{Var}A^\*(x)=O(\sqrt x/L^2)$.
3. Almost surely, $A^\*(x)\sim(16+2\sqrt2)\sqrt x/L^2$ as $x\to\infty$.

So in the model the answer to Erdős's question is "no" with probability 1, at the conjectured rate. The fluctuations are of order $\sqrt{\mathbb E A^\*}$, but the ratio of variance to mean tends to 1 only at the rate $1+O(1/\log x)$. At $10^{12}$–$10^{14}$ the clustering of terms by witness makes it 1.7–1.9, in the model and in the data alike ([SECOND_MOMENT.md](SECOND_MOMENT.md)). In the data, the two-prime counts at $10^{12}$ deviate from their model values by $-0.41$, $+1.08$ and $+0.07$ Poisson standard deviations for the W, A, B mechanisms, and $+0.54$ overall ([model_terms.log](model_terms.log)); with the clustering, the overall figure is about $+0.4$.

### Proof

Write $A^\*=A_2^\*+A_{\ge3}^\*$ according to $\omega(u)=2$ or $\ge3$. For primes $5\le p<q$ let
$$X_{pq}=\mathbb 1\big[\exists\,n<p:\ n\in N_p^\*\cap N_q^\*\big],\qquad A_2^\*(x)=\sum_{pq<x}X_{pq}.$$

**Step 1: one pair.** Let $n<p<q$. Then $n<q-1$, so $\pi_q(n)=\frac1{q-1}$ unless $n=\frac{q-1}2$. In that case $\pi_q(n)=\frac12[q\equiv3\ (4)]$, and $n<p$ forces $p>\frac{q-1}2$.

For $q\equiv3\pmod 4$ and $\frac{q-1}2<p$, the number $\frac{q-1}2$ is odd. It is not $p-1$, since otherwise $q=2p-1\equiv1\pmod4$. It is not $\frac{p-1}2$, since $q\ne p$. So $\pi_p(\frac{q-1}2)=\frac1{p-1}$.

*Upper bound.* By the union bound and independence of $N_p^\*$ and $N_q^\*$,
$$\mathbb P(X_{pq}=1)\le\sum_{n<p}\pi_p(n)\pi_q(n)\le\frac{e_p}{q-1}+b_{pq},\qquad b_{pq}:=\frac{[q\equiv3\ (4),\ \frac{q-1}2<p]}{2(p-1)} .$$
*Lower bound.* By Bonferroni, it suffices to bound $\sum_{n<n'}\mathbb P(n,n'\in N_p^\*)\,\mathbb P(n,n'\in N_q^\*)$. There are three cases.
* If $n+n'=q-1$: the pair is not a $p$-orbit, since $n+n'\ne p-1$. So $\mathbb P(n,n'\in N_p^\*)=\pi_p(n)\pi_p(n')$. Summed over these pairs this is $\le4/(p-1)$, and each pair carries the factor $\mathbb P(n,n'\in N_q^*)\le\frac1{q-1}$.
* If one of $n,n'$ is $\frac{q-1}2$: the $q$-factor is $\le\frac1{2(q-1)}$, and the sum of the $p$-factors is $\le\pi_p(\frac{q-1}2)\,\mathbb E|N_p^\*|\ll\frac1p$.
* Otherwise: the $q$-factor is $\le(q-1)^{-2}$, and $\sum\mathbb P(n,n'\in N_p^\*)\le\mathbb E|N_p^\*|^2=O(1)$.

Hence
$$\mathbb P(X_{pq}=1)=\frac{e_p}{q-1}+b_{pq}+O\Big(\frac1{pq}+\frac1{q^2}\Big).\tag{1}$$

**Step 2: the mean of $A_2^\*$.** Sum (1) over $5\le p<q$, $pq<x$.
* *Error terms.* The $O$-terms contribute $\sum_p\sum_{p<q<x/p}(\frac1{pq}+\frac1{q^2})\ll(\log L)^2$. Replacing $\frac1{q-1}$ by $\frac1q$ costs $\sum_pe_p/p\ll\log L$.
* *Main term.* By the prime number theorem in progressions, $\sum_{p\le t}e_p=(2+\frac14+o(1))\pi(t)$. Lemma 4(b) of [CONDITIONAL.md](CONDITIONAL.md) with $\alpha=\frac94$ then gives $\sum_pe_ph_x(p)=(18+o(1))\sqrt x/L^2$.
* *Mordell term.* The primes $q\equiv3\pmod 4$ have relative density $\frac12$. Lemma 4(c) with $\beta=\frac12$, times the factor $\frac12$ in $b_{pq}$, gives $\sum b_{pq}=(\frac14(8\sqrt2-8)+o(1))\sqrt x/L^2=(2\sqrt2-2+o(1))\sqrt x/L^2$. The difference between $\frac1{p-1}$ and $\frac1p$ is negligible.

Together, $\mathbb EA_2^\*(x)=(16+2\sqrt2+o(1))\sqrt x/L^2$.

**Step 3: three or more prime factors.** Let $u=r_1r_2\cdots r_k<x$ with $k\ge3$ and $r_1<r_2<\cdots$. Then $r_1<x^{1/3}$, and
$$\mathbb P(u \text{ counted})\le\sum_{n<r_1}\pi_{r_1}(n)\prod_{i\ge2}\pi_{r_i}(n).$$
* If no $r_i$ equals $2n+1$, the product is $\le\prod_{i\ge2}\frac2{r_i}$.
* Exactly one $r_j$ can equal $2n+1$. In that case $r_j<2r_1+1$, $\pi_{r_1}(n)\le\frac1{r_1-1}$ and $\pi_{r_j}(n)\le\frac12$.

Summing over $u$, with $\sum_{m}\prod_{r\mid m}\frac2r\le\prod_{r<x}(1+\frac2r)\ll L^2$:
$$\mathbb EA_{\ge3}^\*(x)\ll\sum_{r_1<x^{1/3}}\Big(e_{r_1}+\frac{\pi(2r_1+1)}{r_1}\Big)L^2\ll x^{1/3}L^2=o(\sqrt x/L^2).$$

**Step 4: variance of $A_2^\*$.** We have $\operatorname{Var}A_2^\*=\sum_{u,u'}\operatorname{Cov}(X_u,X_{u'})$. If $u$ and $u'$ share no prime, the covariance is $0$. The diagonal contributes $\le\mathbb EA_2^\*$.

If $u\ne u'$ share a prime $s$, then $X_u$ and $X_{u'}$ are conditionally independent given $N_s^\*$. Hence $\operatorname{Cov}(X_u,X_{u'})\le\mathbb E[F_uF_{u'}]$ for any random variables $F_u\ge\mathbb P(X_u=1\mid N_s^\*)$. We use:
$$\mathbb P(X_{pq}=1\mid N_p^\*)\le\frac{|N_p^\*|}{q-1}+\tfrac12\mathbb 1\big[\tfrac{q-1}2\in N_p^\*\big],$$
$$\mathbb P(X_{pq}=1\mid N_q^\*)\le\mathbb 1[p-1\in N_q^\*]+\tfrac12\mathbb 1\big[\tfrac{p-1}2\in N_q^\*\big]+\frac{|N_q^\*\cap[1,p)|}{p-1}.$$
Write $t_q=\min(q,x/q)$. Using $\mathbb E|N^\*|^2=O(1)$, and the fact that two distinct non-orbit elements are both present with probability $\le(q-1)^{-2}$, the three configurations give the following.

* **$u=pq$, $u'=pq'$** (common smaller prime): the total is $\ll\sum_{p\le\sqrt x}\big(h_x(p)^2+h_x(p)/\log p+(\log p)^{-2}\big)$.
* **$u=pq$, $u'=p'q$** (common larger prime): the total is $\ll\sum_q\big(\pi(t_q)^2q^{-2}+q^{-1}\sum_{p'<t_q}\pi(p')/p'+(\log q)^{-2}\big)$.
* **$u=pq$, $u'=qr$** (mixed): the total is $\ll\sum_{q\le\sqrt x}\big(\pi(q)h_x(q)/q+h_x(q)/\log q+(\log q)^{-2}\big)$.

Each of these sums is $O(\sqrt x/L^3)$. This uses $h_x(p)=G(p)+o(1)$ with $G(\sqrt xe^{-w})\approx4w/L$ (proof of Lemma 4(a)), $\sum_{p'<t}\pi(p')/p'\sim t/\log^2t$, and $\sum_{q\le\sqrt{2x}}(\log q)^{-2}\ll\sqrt x/L^3$. Hence $\operatorname{Var}A_2^\*(x)\le\mathbb EA_2^\*(x)+O(\sqrt x/L^3)=O(\sqrt x/L^2)$. Since $A_{\ge3}^\*$ is negligible by Step 3, this proves (2) for $A_2^\*$, which is the part used in Step 5.

**Step 5: almost sure asymptotic.** Fix $\varepsilon>0$ and put $x_k=(1+\varepsilon)^k$, $E_k=\mathbb EA_2^\*(x_k)$.
* By Chebyshev, $\mathbb P(|A_2^\*(x_k)-E_k|>\varepsilon E_k)\ll\varepsilon^{-2}E_k^{-1}\ll\varepsilon^{-2}L_k^2x_k^{-1/2}$.
* By Markov, $\mathbb P(A_{\ge3}^\*(x_k)>\varepsilon E_k)\ll\varepsilon^{-1}x_k^{-1/6}L_k^4$.

Both are summable in $k$. By Borel–Cantelli, almost surely $A^\*(x_k)=(1+O(\varepsilon))E_k$ for all large $k$. $A^\*$ is non-decreasing, and $E_{k+1}/E_k\to\sqrt{1+\varepsilon}$. So for $x_k\le x\le x_{k+1}$ the ratio $A^\*(x)/\big((16+2\sqrt2)\sqrt x/L^2\big)$ lies in $[(1-2\varepsilon)(1+\varepsilon)^{-1/2},(1+2\varepsilon)(1+\varepsilon)^{1/2}]$ eventually. Letting $\varepsilon\to0$ along a sequence proves (3). ∎

*Remark.* The proof gives more than the leading term. The mean has a closed integral form and an expansion $(16+2\sqrt2)\frac{\sqrt x}{L^2}\big(1+\frac4L+\frac{31.66}{L^2}+\cdots\big)$; see [SECOND_ORDER.md](SECOND_ORDER.md).

## 3. Single-prime predictions (problem #1072)

Let $f^\*(p)=\min N_p^\*$. Fix $0<t<1$.
* **$t<\frac12$:** the event $f^\*(p)>tp$ requires that no odd orbit has its smaller element below $tp$, and that no even element below $tp$ is chosen. Hence
$$\mathbb P(f^\*(p)>tp)=\Big(1-\tfrac1{p-1}\Big)^{(t+o(1))(p-1)}\to e^{-t}.$$
* **$\frac12<t<1$:** every odd orbit has an element below $p/2$, so no odd orbit may occur. The middle element must also be absent, which has probability $c_p$, with $c_p=1$ for $p\equiv1$ and $c_p=\frac12$ for $p\equiv3\pmod 4$. The limit is $c_pe^{-1/4-t/2}$. At $t\to1$ this gives $\mathbb P(f^\*(p)=p-1)\to c_pe^{-3/4}$.

The $N_p^\*$ are independent, so by the strong law of large numbers these are almost surely also the limiting proportions among the primes in each class. In the model, therefore:
* the primes with $f(p)=p-1$ have density $\frac34e^{-3/4}=0.3543$;
* $f(p)/p$ has a non-degenerate limiting distribution, with an atom of mass $\frac14e^{-1/2}$ at $\frac12$.

This answers both questions of #1072, heuristically: yes to (i) and no to (ii). The data agree to two or three decimal places across the whole distribution; see [SIDE_1072.md](SIDE_1072.md).
