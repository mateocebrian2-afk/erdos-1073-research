# Erdős #1073 conditionally: the answer is "no" under explicit hypotheses on factorials modulo primes

**Mateo Cebrián Fraile** · 23 December 2026 · Conditional results with proofs, and numerical tests of every hypothesis. Not peer reviewed.

**Summary.** Each hypothesis below says that the residues of factorials modulo primes behave as in the random model of [NOTE.md](NOTE.md). The results:

* **Theorem 1.** The answer is no as soon as $(p-1)!\equiv-1\pmod q$ holds for only $y^{c}$ pairs of primes $p\le y<q\le y^{K}$. The random model predicts about $\pi(y)\log K$ such pairs. So only a vanishing fraction is needed.
* **Theorem 2.** The answer is also no under a hypothesis that does not involve primality at all. It does, however, need a positive proportion of the predicted incidences.
* **Theorem 3.** A positive answer would force an almost perfect *anti-correlation* between the residues of $n!$ modulo $n+1$ and modulo a prime $q>n+1$.
* **Theorem 4.**
  * Under the asymptotic form of the Wilson hypothesis, $A(x)\ge(8+o(1))\sqrt x/(\log x)^2$.
  * Under hypotheses for the other two mechanisms and on multiple witnesses, $A(x)\ge(16+2\sqrt2+o(1))\sqrt x/(\log x)^2$.
  * Adding a hypothesis on terms with three or more prime factors gives the asymptotic $A(x)\sim(16+2\sqrt2)\sqrt x/(\log x)^2$.

Every hypothesis is tested against the complete data up to $10^{12}$ (§5). The deviations are within a few percent.

Notation: $N_q=\{1\le n<q:\ n!\equiv-1\pmod q\}$ for a prime $q$, $L=\log x$, and $h_x(p)=\sum_{p<q<x/p}1/q$ (sums over primes).

## 0. Three elementary lemmas

**Lemma 1** (NOTE.md). If a composite $u$ divides $n!+1$, then $n<P^-(u)$.

**Lemma 2 (three descriptions of a Wilson incidence).** For primes $3\le p<q$ the following are equivalent:
1. $q\mid (p-1)!+1$;
2. $p-1\in N_q$;
3. $q\mid (q-p)!-1$;
4. $(p-1)!\equiv-1 \pmod{pq}$.

When they hold, $n=p-1$ is an even element of $N_q$, different from $q-1$ and from $(q-1)/2$. Conversely, for $n\ge5$, an element $n\in N_q$ with $n<q-1$ satisfies $n!\equiv-1\pmod{(n+1)q}$ if and only if $n+1$ is prime.

*Proof.* (1)⇔(2) by definition. (1)⇔(3): $(q-1)!=(p-1)!\prod_{i=1}^{q-p}(q-i)\equiv(-1)^{q-p}(q-p)!\,(p-1)!$, and $(q-1)!\equiv-1$; moreover $q-p$ is even. (1)⇔(4) by Wilson's theorem for $p$ and the Chinese remainder theorem. $p-1$ is even. If $p-1=(q-1)/2$, then $q=2p-1\equiv1\pmod4$, and then $((q-1)/2)!^2\equiv-1$, so $((q-1)/2)!\ne-1$. For the converse: if $n+1\ge6$ is composite then $(n+1)\mid n!$, so $n!\not\equiv-1\pmod{n+1}$; if $n+1$ is prime, Wilson's theorem applies. ∎

So a Wilson incidence is a solution of $n!\equiv-1$ modulo the product of the two coprime moduli $n+1$ and $q$.

**Lemma 3.** $A(x)\ge R_W(x):=\#\{(p,q):\ 5\le p<q,\ pq<x,\ q\mid (p-1)!+1\}$.

*Proof.* $u=pq$ is composite and divides $(p-1)!+1$. Distinct pairs give distinct $u$. ∎

## 1. The minimal hypothesis (route 1)

> **Hypothesis W(K, c).** There are infinitely many $y$ with
> $$\#\{(p,q):\ p\le y<q\le y^{K},\ p,q\ \text{prime},\ (p-1)!\equiv-1 \pmod q\}\ \ge\ y^{c}.$$

**Theorem 1.** If W(K, c) holds for some $K>1$ and $c>0$, then $A(x)\ge \tfrac12x^{c/(K+1)}$ for infinitely many $x$. In particular $A(x)\ne x^{o(1)}$: Erdős's question has a negative answer.

*Proof.* Each pair in W(K, c) has $pq\le y^{K+1}$ and $p\ge5$, because $(p-1)!+1\in\{2,3\}$ for $p\le3$. By Lemma 3, $A(x)\ge y^c\ge\frac12x^{c/(K+1)}$ for $x=y^{K+1}+1$. ∎

*Remarks.*
1. In the random model the count is $\sum_{p\le y}\sum_{y<q\le y^K}1/q\sim\pi(y)\log K$. W(K, c) asks for a fraction $y^{c-1}\log y$ of it. The measured ratio to the model is 0.94–1.05 (§5).
2. By Lemma 2, W(K, c) can be restated in two equivalent ways:
   * at least $y^c$ of the even solutions $n\le y-1$ of $n!\equiv-1\pmod q$, with $y<q\le y^K$, have $n+1$ prime;
   * at least $y^c$ prime factors $q\in(y,y^K]$ of numbers $k!-1$, $k$ even, have $q-k$ prime and $\le y$.

## 2. A hypothesis without primality (route 2)

> **Hypothesis F(K, δ).** There are infinitely many $N$ with
> $$I(N,N^K):=\sum_{q\le N^K}\#\big(N_q\cap[1,N]\big)\ \ge\ N+N^{2/3+\delta}.$$

**Theorem 2.** If F(K, δ) holds for some $K>1$ and $\delta>0$, then $A(x)\ge x^{\delta/(2K)+o(1)}$ for infinitely many $x$.

*Proof.* This is the Proposition of [PIGEONHOLE.md](PIGEONHOLE.md). If $n\le N$ has $k_n$ prime factors $q_1<\dots<q_{k_n}\le N^K$, the products $q_1q_j$ ($j\ge2$) are $k_n-1$ distinct composite divisors of $n!+1$ below $N^{2K}$. This gives at least $I-N$ pairs $(n,u)$. Each $u=qq'$ occurs for at most $\#\{n\le N: q\mid n!+1\}\le cN^{2/3}$ values of $n$, by Stewart's lemma. ∎

*Remark.* F only involves residues of factorials, but it needs more than $N$ incidences, a positive proportion of the predicted $\frac94\pi(N)+N\log K$. Route 1 needs only $y^c$ incidences but uses primality. Data: $I(N,N^3)=1.48N$ at $N=1000$.

## 3. What a positive answer would force

**Theorem 3.** Suppose $A(x)\le x^{o(1)}$. Then for every fixed $K>1$, as $y,N\to\infty$:
1. $\#\{(p,q): p\le y<q\le y^K,\ q\mid(p-1)!+1\}\le y^{o(1)}$. Equivalently, by Lemma 2, all but $y^{o(1)}$ of the pairs $(n,q)$ with $n<y$, $y<q\le y^K$, $n!\equiv-1\pmod q$ and $n$ even satisfy $n!\not\equiv-1\pmod{n+1}$.
2. $I(N,N^K)\le N+N^{2/3+o(1)}$.
3. All but $y^{o(1)}$ primes $p\le y$ have no prime factor of $\frac{(p-1)!+1}{p}$ below $p^K$.

*Proof.* (1) and (2) are the contrapositives of Theorems 1 and 2. (3) follows from Lemma 3 of NOTE.md: $u_p=p\,P^-(W_p)$ is counted and $u_p\le p^{K+1}$ when $P^-(W_p)\le p^K$. ∎

**How implausible is (1)?** For the primes $r\le10^6$:
* $N_r$ contains on average $0.5010$ even and $0.4989$ odd elements besides $r-1$ and $(r-1)/2$. The model, based on reflection orbits, predicts $\tfrac12$ and $\tfrac12$.
* Among the even ones, $n+1$ is prime with frequency $0.985$–$1.007$ times the probability $2/\log(n+1)$ for a random odd number.

So the events "$n!\equiv-1 \pmod q$" and "$n!\equiv-1\pmod{n+1}$" behave as independent. A positive answer would require them to become almost exclusive, for every $K$. That would be a correlation between the residues of the same integer $n!$ modulo two coprime moduli, which nothing in the structure of factorials suggests.

## 4. The conjectured order of magnitude, conditionally

The witness $n$ of a two-prime term $u=pq$ ($p<q$) lies in $N_p\cap N_q$ with $n<p$, by Lemma 1. Classify it as follows:
* type **W**: $n=p-1$;
* type **B**: $q=2n+1$, which forces $q\equiv3\pmod4$, $q\mid((q-1)/2)!+1$ and $(q-1)/2<p<q$;
* type **A**: all other $n\in N_p$.

Write $R_W,R_A,R_B$ for the numbers of such incidences $(p,q,n)$ with $pq<x$. Let $\mathcal Q_M$ be the set of primes $q\equiv3\pmod4$ with $((q-1)/2)!\equiv-1\pmod q$; by Mordell's theorem these are exactly those with $h(-q)\equiv1\pmod 4$.

> **Hypotheses.**
> * **W\*:** $R_W(x)\sim\sum_{5\le p\le\sqrt x}h_x(p)$.
> * **A\*:** $R_A(x)\sim\sum_{p\le\sqrt x}(|N_p|-1)\,h_x(p)$, and **D\*:** $\sum_{p\le t}(|N_p|-1)\sim\frac54\pi(t)$.
> * **B\*:** $R_B(x)\sim\sum_{q\in\mathcal Q_M,\ q<\sqrt{2x}}\ \sum_{(q-1)/2<p<\min(q,x/q)}\frac1p$, and **D$_M$\*:** $\#(\mathcal Q_M\cap[1,t])\sim\frac14\pi(t)$.
> * **O:** $\sum_{u<x}\big(\mathrm{wit}(u)-1\big)_+=o(\sqrt x/L^2)$, where $\mathrm{wit}(u)$ is the number of witnesses $n<P^-(u)$.
> * **T:** the number of counted $u<x$ that are not products of two distinct primes is $o(\sqrt x/L^2)$.

W\*, A\* and B\* say that each mechanism occurs with its model frequency. D\* and D$_M$\* give the mean sizes predicted in §3 of the note.

**Theorem 4.**
1. Under W\*: $A(x)\ge(8+o(1))\,\sqrt x/L^2$. In particular $A(x)\ge x^{1/2-o(1)}$.
2. Under W\*, A\*, D\*, B\*, D$_M$\* and O: $A(x)\ge(16+2\sqrt2+o(1))\,\sqrt x/L^2$.
3. Under W\*, A\*, D\*, B\*, D$_M$\* and T: $A(x)\le(16+2\sqrt2+o(1))\,\sqrt x/L^2$. Hence, under all hypotheses, $A(x)\sim(16+2\sqrt2)\sqrt x/(\log x)^2$.

**Lemma 4 (the three sums).** As $x\to\infty$:
* (a) $S_W(x):=\sum_{5\le p\le\sqrt x}h_x(p)=(8+o(1))\sqrt x/L^2$.
* (b) If $a_p\ge0$ and $\sum_{p\le t}a_p\sim\alpha\pi(t)$, then $\sum_{p\le\sqrt x}a_p\,h_x(p)=(8\alpha+o(1))\sqrt x/L^2$.
* (c) If $\mathcal Q$ is a set of primes with $\#(\mathcal Q\cap[1,t])\sim\beta\pi(t)$, then
$$\sum_{q\in\mathcal Q,\ q<\sqrt{2x}}\ \sum_{(q-1)/2<p<\min(q,x/q)}\frac1p=\big(\beta(8\sqrt2-8)+o(1)\big)\frac{\sqrt x}{L^2}.$$

*Proof.* **Two tools.** The prime number theorem with the de la Vallée Poussin error gives
$$\sum_{p\le t}\frac1p=\log\log t+B+O(e^{-c\sqrt{\log t}}),\qquad \pi(t)=\mathrm{li}(t)+O(te^{-c\sqrt{\log t}}).$$
Hence $h_x(p)=G(p)+O(e^{-c\sqrt{\log p}})$ with $G(t)=\log\frac{\log(x/t)}{\log t}$. The errors sum to $\sum_{p\le\sqrt x}e^{-c\sqrt{\log p}}\le\pi(x^{1/4})+\pi(\sqrt x)e^{-c\sqrt{L/4}}=o(\sqrt x/L^2)$.

**(a)** $G$ is decreasing on $[2,\sqrt x]$ and $G(\sqrt x)=0$. Put $t_0=\sqrt x\,e^{-\sqrt L}$.
* *Small primes.* The primes $p\le t_0$ contribute at most $\pi(t_0)\log L=o(\sqrt x/L^2)$.
* *Main range.* On $(t_0,\sqrt x]$, integrate by parts against $\pi=\mathrm{li}+R$. The $R$-terms are $\ll|R(t_0)|G(t_0)+\int_{t_0}^{\sqrt x}|R(t)||G'(t)|\,dt\ll \sqrt x\,e^{-c\sqrt{L/2}}$, since $|G'(t)|=\frac1t\big(\frac1{\log(x/t)}+\frac1{\log t}\big)\ll\frac1{tL}$ on this range. This is $o(\sqrt x/L^2)$.
* *Main term.* With $t=\sqrt x\,e^{-w}$,
$$\int_{t_0}^{\sqrt x}\frac{G(t)\,dt}{\log t}=\sqrt x\int_0^{\sqrt L}\log\frac{L/2+w}{L/2-w}\cdot\frac{e^{-w}\,dw}{L/2-w}=\frac{8\sqrt x}{L^2}\int_0^{\sqrt L}we^{-w}\Big(1+O\big(\tfrac{w+w^2}{L}\big)\Big)dw=\frac{(8+O(L^{-1}))\sqrt x}{L^2}.$$

**(b)** Let $\mathcal A(t)=\sum_{p\le t}a_p$. Since $G$ is non-increasing with $G(\sqrt x)=0$,
$$\sum_p a_pG(p)=\int_2^{\sqrt x}\mathcal A(t)\,d(-G)(t).$$
Fix $\varepsilon>0$ and choose $t_1$ with $|\mathcal A(t)-\alpha\pi(t)|\le\varepsilon\pi(t)$ for $t\ge t_1$. The part $t\le t_1$ is $\le\mathcal A(t_1)G(2)\ll_{t_1}\log L$. The rest equals $(\alpha+O(\varepsilon))\int_{t_1}^{\sqrt x}\pi\,d(-G)$, and the latter is $S_W(x)+O_{t_1}(\log L)$. Replacing $h_x$ by $G$ costs $o(\sqrt x/L^2)$ as above.

**(c)** The inner sum is $g(q)=\Gamma(q)+O(e^{-c\sqrt{\log q}})$ with $\Gamma(q)=\log\frac{\log\min(q,\,x/q)}{\log((q-1)/2)}$. $\Gamma$ is non-increasing for $q\ge7$ and vanishes at $q(q-1)=2x$. So the argument of (b) reduces (c) to $\sum_{q<\sqrt{2x}}\Gamma(q)$ over all primes.
* For $q\le\sqrt x$: $\Gamma(q)=\frac{\log 2}{\log q}+O(\log^{-2}q)$, so this range gives $\log2\cdot\frac{\pi(\sqrt x)}{L/2}(1+o(1))=\frac{4\log 2\,\sqrt x}{L^2}(1+o(1))$.
* For $\sqrt x<q<\sqrt{2x}$: write $q=\sqrt xe^{v}$ with $0<v<\frac{\log 2}2$. Then $\Gamma=\frac{2(\log2-2v)}{L}+O(L^{-2})$ and the prime density is $\frac{2\sqrt x\,e^{v}}{L}(1+o(1))\,dv$. This range gives $\frac{4\sqrt x}{L^2}\int_0^{\log2/2}(\log2-2v)e^v\,dv=\frac{4\sqrt x}{L^2}(2\sqrt2-2-\log2)$.

The total is $(8\sqrt2-8)\sqrt x/L^2$. ∎

*Proof of Theorem 4.*
1. By Lemma 3 and W\*, $A(x)\ge R_W(x)=(1+o(1))S_W(x)$. Apply Lemma 4(a).
2. For each two-prime $u=pq<x$ the classes W, A, B partition its witnesses, so $R_W+R_A+R_B=\sum_u\mathrm{wit}(u)$. Hence the number $A_2(x)$ of two-prime terms is $R_W+R_A+R_B-\sum_u(\mathrm{wit}(u)-1)$. By Lemma 4:
   * $R_W\sim8\sqrt x/L^2$;
   * $R_A\sim\frac54\cdot8\sqrt x/L^2$, using A\* and (b) with $\alpha=5/4$;
   * $R_B\sim\frac14(8\sqrt2-8)\sqrt x/L^2$, using B\* and (c) with $\beta=1/4$.

   The sum is $(8+10+2\sqrt2-2)\sqrt x/L^2=(16+2\sqrt2)\sqrt x/L^2$, and O removes the overcount.
3. $A(x)=A_2(x)+o(\sqrt x/L^2)$ by T, and $A_2(x)\le R_W+R_A+R_B$. ∎

## 5. Numerical tests of the hypotheses (all data up to $x=10^{12}$)

**W\*, A\*, B\*, T** ([mechanism_check.py](mechanism_check.py), [log](mechanism_check.log)). Observed counts against the model sums, with the true $N_p$ and the true set $\mathcal Q_M$:

| $x$ | W obs / model | ratio | A obs / model | ratio | B obs / model | ratio | other terms (T) |
|---|---|---|---|---|---|---|---|
| $10^{8}$ | 311 / 312.3 | 0.996 | 344 / 362.9 | 0.948 | 27 / 31.9 | 0.847 | 5.15% |
| $10^{9}$ | 798 / 760.4 | 1.049 | 907 / 909.4 | 0.997 | 81 / 78.3 | 1.035 | 2.78% |
| $10^{10}$ | 1916 / 1897.4 | 1.010 | 2366 / 2324.0 | 1.018 | 201 / 193.2 | 1.040 | 1.73% |
| $10^{11}$ | 4796 / 4843.3 | 0.990 | 6163 / 6024.3 | 1.023 | 510 / 496.5 | 1.027 | 1.15% |
| $10^{12}$ | 12565 / 12610.9 | 0.996 | 15901 / 15765.1 | 1.009 | 1292 / 1289.6 | 1.002 | 0.76% |
| $10^{13}$ | 33138 / 33399.7 | 0.992 | 41821 / 41746.8 | 1.002 | 3411 / 3422.8 | 0.997 | |
| $10^{14}$ | 89305 / 89751.2 | 0.995 | 112433 / 112118.0 | 1.003 | 9154 / 9211.8 | 0.994 | 0.33% |

The rows for $10^{13}$ and $10^{14}$ are out of sample. They use J. Rusakiewicz's lists ([PRIOR_WORK.md](PRIOR_WORK.md)) and the complete sets $N_p$ for all primes $p\le10^7$ and $\mathcal Q_M$ up to $1.414\cdot10^7$, computed for this purpose by [np_scan.c](np_scan.c) (data: [Np_1e7.txt.gz](Np_1e7.txt.gz); analysis: [np_analysis.py](np_analysis.py), [log](np_analysis.log); the W column also by [wilson_1e14.py](wilson_1e14.py)). At $10^{14}$ the three mechanisms deviate by $-1.5$, $+0.9$ and $-0.6$ Poisson standard deviations, and their sum is within 0.09% of the model (211,081). The Wilson counts run 0.4–0.8% below the model at all three points. The points are nested and the counts cluster ([SECOND_MOMENT.md](SECOND_MOMENT.md)), so this is not significant.

*Cross-check.* Every witness in Rusakiewicz's list to $10^{14}$ whose primes lie below $10^7$ was checked against our sets $N_p$: 326,522 checks, no failure. Our $N_p$ agree with the enumeration of this repository for all 78,330 primes $1000<p\le10^6$, and our $\mathcal Q_M$ with [mordell_primes.c](mordell_primes.c) up to $1.414\cdot10^6$.

**D\*, D$_M$\*.**
* Mean of $|N_p|-1$ over $30000\le p<10^6$: 1.2509; over $10^6\le p<3\cdot10^6$: 1.2472; over $3\cdot10^6\le p<10^7$: 1.2491. Model: 5/4.
* Proportion of primes below $1.414\cdot10^6$ lying in $\mathcal Q_M$: 0.2501; below $10^7$: 0.2500; below $1.414\cdot10^7$: 0.2501. Model: 1/4. Among primes $q\equiv3\pmod4$ below $1.414\cdot10^7$ the share is 0.5001, which is the statement that $h(-q)\equiv1$ and $\equiv3\pmod4$ are equally frequent. This uses [mordell_primes.c](mordell_primes.c), which agrees with the enumeration for $q\le10^6$, apart from $q=7$, which the enumeration skips as too small to occur in a counted term.

**O.**
* Every term below $10^{11}$ has exactly one witness.
* For $10^{11}<u<10^{12}$, multiplicity was checked only on the Wilson terms ([wilson_check.c](wilson_check.c)). None of the 12,565 Wilson incidences has a second, smaller witness. The A- and B-type terms in this range were not checked for multiplicity.
* The model predicts $O(1)$ such terms in total.

**W(K, c)** ([hypothesis_check.py](hypothesis_check.py), [log](hypothesis_check.log)). Incidences with $p\le y<q\le y^K$ against $\sum_{p\le y}\sum_{y<q\le y^K}1/q$:
* $y=10^3$, $K=3$: 186 against 181.7;
* $y=10^4$, $K=2$: 892 against 849.0;
* $y=10^{4.8}$, $K=1.5$: 2578 against 2562.2.

The required $y^c$ is exceeded by far.

**Independence (Theorem 3).**

| $n$ range | even solutions | $n+1$ prime | expected | ratio |
|---|---|---|---|---|
| $[10,10^3)$ | 398 | 140 | 142.0 | 0.986 |
| $[10^3,10^4)$ | 2245 | 544 | 540.3 | 1.007 |
| $[10^4,10^5)$ | 11230 | 2096 | 2118.8 | 0.989 |
| $[10^5,10^6)$ | 25447 | 3991 | 4050.0 | 0.985 |

**F(K, δ)**: see [PIGEONHOLE.md](PIGEONHOLE.md).

## 6. What remains

By Theorem 1, the negative answer follows from W(K, c) for **any** $K$ and **any** $c>0$. That is, $(p-1)!\equiv-1 \pmod q$ must hold for a power of $y$ many pairs $p\le y<q\le y^K$. Equivalently, by Lemma 2, $n!\equiv-1$ must be solvable modulo $(n+1)q$ that often.

Known results on factorials modulo primes control one modulus at a time:
* Stewart's bound $|N_q\cap I|\ll|I|^{2/3}$;
* character and exponential sum bounds of Garaev–Luca–Shparlinski, for example uniform distribution of $n!\,m!$ modulo $p$ for $n,m<p^{1/2+\varepsilon}$;
* the Erdős–Stewart and Lai results on $P(n!+1)$ and $p(n!+1)$.

None of them gives a lower bound for simultaneous solutions modulo two primes. That joint statement, even in the very weak form W(K, c), is the precise missing ingredient.

**A structured special case** ([JACOBI_FAMILY.md](JACOBI_FAMILY.md), Theorem 2). For odd $s$, when $p=(9s^2+1)/2$ and $q=(27s^2+1)/4$ are prime, $q\mid(p-1)!+1$ holds exactly when the cube root of unity $((q-1)/3)!\bmod q$ equals 1. So there the two-prime coincidence becomes a condition at the single prime $q$. As a result, the answer is no under the Bateman–Horn conjecture for this pair of quadratics together with a lower bound for how often that cube root is 1. Both inputs are of a more standard kind than W(K, c). The family has about $x^{1/4}/\log^2x$ members, 8 of them below $10^{14}$.

A natural first target: show that for infinitely many $y$ there are $\ge y^{c}$ primes $q\le y^K$ for which $N_q$ contains an even element $n<y$ with $n+1$ prime.
