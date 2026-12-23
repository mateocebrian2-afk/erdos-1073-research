**Erdős #1073 — structured witnesses: a power saving $O(x^{6/7})$, a doubly forced family, and conditional negative answers**

Mateo Cebrián Fraile · 23 December 2026 · submitted to erdosproblemaday.com on 23 December 2026 (reference hqfz4c, verdict pending) · repository: https://github.com/mateocebrian2-afk/erdos-1073-research

*Added after submission (23 Dec 2026, 18:40): an averaged form of Stewart's lemma (Lemma A in UPPER_BOUND.md) improves Theorem S from $x^{6/7}$ to $x^{5/6}$; the text below is as submitted.*

**What is ours and what is not.** We do not settle the question.
* *Not ours:*
  * J. Rusakiewicz's $A(x)\le(0.5926+o(1))x/\log x$, his list to $10^{14}$, the BHT model for $|N_p|$, and the route to a negative answer via $N(y)\ge y^\delta$ (submission xwnxwp here, 21 Dec);
  * B. Jain's $A(x)\ll x/\sqrt{\log x\log\log x}$, list to $10^{12}$, and conjecture $A(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ (Zenodo 10.5281/zenodo.25141004, 12 Dec);
  * this site's July report ($x/\log\log x$; $A(2\cdot10^8)=960$);
  * Stewart's $O(\ell^{2/3})$ lemma;
  * Jacobi's congruence and the level-0 Jacobi primes of Cosgrave–Dilcher.
  We found Jain's three results independently and claim none of them.
* *Ours:* Theorem S (§1, proved); the doubly forced family with its classification (§2, proved) and the conditional negative answer it gives (§2); the incidence criterion (§3); the almost-all remark (§4); the conditional and random-model theorems and the out-of-sample tests (§5–6).

**Statement.** $A(x)$ is the number of composite $u<x$ with $u\mid n!+1$ for some $n$ (Erdos1073.A in Formal Conjectures). Is $A(x)\le x^{o(1)}$? Write $N_p$ for the set of $n$ with $1\le n<p$ and $p\mid n!+1$. Every witness $n$ of $u$ satisfies $n<P^-(u)$.

## 1. Theorem S: a power saving for structured witnesses [proved]

**Lemma S** (Stewart, explicit). For $q$ prime, $\lambda\not\equiv0$ and $\ell\le q$ consecutive integers, at most $3\ell^{2/3}+2$ of them satisfy $n!\equiv\lambda\pmod q$.
*Proof.* Consecutive solutions at distance $h$ make $n_i$ a root of $(X+1)\cdots(X+h)-1$, which is monic of degree $h$. So at most $h$ gaps equal $h$, and fewer than $\ell/H$ gaps exceed $H$. Take $H=\lceil\ell^{1/3}\rceil$. ∎ [On all 664,411 sets $N_q$, $10^3<q\le10^7$, the worst window reaches 0.21 of this bound.]

A two-prime term $u=pq<x$ ($p<q$) is called $\varphi$-structured, for $\varphi(n)=(an+b)/c$ with $a,c\ge1$, if some witness $n$ has $\varphi(n)\in\lbrace p,q\rbrace $.

**Theorem S.** There is an absolute $C$ such that, for every such $\varphi$, the $\varphi$-structured two-prime terms below $x$ number at most $Cx^{6/7}$.

*Proof.* There are two cases.
* Case $\varphi(n)=q$. Each pair $(p,n)$ with $p<\sqrt x$, $n\in N_p$ gives at most one term, and $|N_p|\le3p^{2/3}+2$. Total $\ll x^{5/6}/\log x$.
* Case $\varphi(n)=p$. Then $n<p<\min(q,x/q)$. Split $q$ into dyadic blocks $(Q,2Q]$:
  * $Q<\sqrt x$: Lemma S on $[1,q)$ gives $\ll x^{5/6}/\log x$ in total.
  * $\sqrt x\le Q\le x^{4/7}$: Lemma S on $[1,x/Q]$ (length $<q$) gives $\ll\pi(2Q)(x/Q)^{2/3}\ll Q^{1/3}x^{2/3}/\log Q$ per block. Summing the blocks gives $\ll x^{6/7}/\log x$.
  * $Q>x^{4/7}$: count the pairs $(n,q)$ with $n<x/Q$ and $q\in(Q,2Q]$ dividing $n!+1$. There are at most $\sum_{n<x/Q}\log(n!+1)/\log Q\le\frac78(x/Q)^2$, and these blocks sum to $\ll x^{6/7}$.

No constant depends on $\varphi$. ∎

*Consequences.* The two-prime terms with a witness $n=p-1$ (Wilson), $\frac{p-1}2$, $\frac{q-1}2$ (Mordell), $\frac{2(r-1)}3$ or $\frac{r-1}6,\frac{5(r-1)}6$ number $O(x^{6/7})$. Those with $r-1-n\le J$ for $r\in\lbrace p,q\rbrace $ number $O(Jx^{6/7})$, using the $2(J+1)$ maps $n+1+j$. At $10^{14}$ the first three kinds are 120,914 of the 210,892 two-prime terms. Two more remarks:
* A witness $n\le P^-(u)^\theta$ gives $O(x^{1/2+5\theta/6})$ terms (Lemma S on $[1,p^\theta]$, at most $n$ primes $q$ per $n$). This is a power saving for $\theta<3/5$.
* Wilson-type terms with exactly $s$ prime factors number $O_s(x^{3s/(3s+1)})$, by the same argument counted from $P^+(u)$.

So the $x/\log x$ barrier comes only from witnesses in $[p^{3/5},p-J]$ at no fixed fraction of $p-1$ or $q-1$, and from terms with $\Omega\ge3$. Rusakiewicz remarks that a power saving would need information on simultaneous congruences. For structured witnesses, counting from the undetermined prime avoids that.

## 2. A doubly forced family [proved; conditional consequence]

In every model so far, one of the two congruences behind a term holds by chance, with probability about $1/q$. Here both are forced, except for one cube-root condition at a single prime.

**Proposition 1.** Let $s$ be odd, $p=\frac{9s^2+1}2$ and $q=\frac{27s^2+1}4$, so that $p-1=\frac{2(q-1)}3$. If $p,q$ are prime, then $pq\mid(p-1)!+1\iff((q-1)/3)!\equiv1\pmod q$, and then $pq\le35s^4$ is a term with witness $p-1$.
*Proof.* Wilson gives $p\mid(p-1)!+1$. Write $m=\frac{q-1}3$ (even). By Jacobi's congruence $\binom{2m}m\equiv-r$, where $4q=r^2+27s^2$ and $r\equiv1\pmod3$; here $r=1$. The reflection $m!\,(2m)!\equiv-1$ then gives $(m!)^3\equiv1$, so $(2m)!\equiv-1\iff m!\equiv1$. ∎

**Theorem 2 (conditional).** If, for some $c>0$ and arbitrarily large $S$, at least $S^c$ odd $s\le S$ satisfy the hypotheses of Proposition 1 with $m!\equiv1$, then $A(x)\ge(x/35)^{c/4}$ for arbitrarily large $x$, so **the answer is no**.
The hypothesis follows from two inputs:
* the Bateman–Horn conjecture for the admissible pair $18t^2+18t+5$, $27t^2+27t+7$ (with $3g_1-2g_2=1$, constant $C=8.863$);
* a lower bound for how often the cube root of unity $((q-1)/3)!\bmod q$ equals 1. This is a one-prime statement, the analogue of the Mordell sign $h(-q)\bmod4$.

No coincidence between two unrelated primes is assumed. The family gives $x^{1/4-o(1)}$, which is enough.

**Proposition 3 (classification).** Consider the mechanisms that force $n\in N_r$:
* Wilson: $n=r-1$;
* Mordell: $n=\frac{r-1}2$, $h(-r)\equiv1\pmod 4$;
* third index: $n=\frac{2(r-1)}3$, $m!\equiv1$;
* sixth index: $n=\frac{r-1}6$ or $\frac{5(r-1)}6$, for level-0 $r$, which requires $r\equiv3\pmod4$, $((r-1)/2)!\equiv1$ and $(m!)^2\equiv2^{(r-1)/3}$ (derived from the duplication identity; checked on 41 primes).

A single $n$ forced at two primes occurs only for:
* Wilson×third (Proposition 1);
* Wilson×sixth, with $q=6p-5$;
* Mordell×sixth, with $p=\frac{45s^2-1}4$, $q=\frac{27s^2+1}4$.

The other pairs reduce to congruences that fail mod 3 or mod 4. Wilson×third is the only family with a single non-standard condition.

**Data [computed].**
* For $s\le12000$: 192 pairs $(p,q)$ are prime, against 167.6 from Bateman–Horn.
* The cube root is 1 for 356 of the 1109 primes $q$ (32.1%), and for 53 of the 192 pairs.
* We found no rule deciding which root occurs. It is independent of the cubic character of 2 and is not a combination of the cubic characters of the primes below 200; $s\bmod3$ gives $\chi^2=10.7$ on 4 degrees of freedom, not significant.
* Below $10^{14}$ there are 8 members (from $2381\cdot3571=8502551$ to $94188962819051$), all in Rusakiewicz's list. They are exactly his terms with $2q=3p-1$.
* There is one Mordell×sixth term: $6549019\cdot10915031$, witness $5457515$.
* Above $10^{14}$, the next four members (up to $s=1767$) were checked directly by computing $n!+1\bmod u$.

## 3. Incidence criterion [proved]

Let $I(N,Q)$ be the number of pairs $(n,q)$ with $n\le N$, $q\le Q$ prime and $q\mid n!+1$. **If $I(N,N^K)\ge N+N^{2/3+\delta}$ for infinitely many $N$, then $A(x)\ge x^{\delta/(2K)+o(1)}$ infinitely often.** By pigeonhole, many $n$ have two prime factors below $N^K$. Lemma S bounds how many $n\le N$ can share a prime $q$, so many distinct composites $u<N^{2K}$ arise. Unconditionally only $I\ge\pi(N+1)$ is known. The model predicts $\approx N\log K$, and the data give $1.48N$ at $N=1000$, $K=3$.

## 4. An almost-all bound would suffice [proved, within Rusakiewicz's proof]

Suppose $|N_p|\le p^\theta$ for all primes outside a set $E$ with $|E\cap(Y,2Y]|=o(Y/\log Y)$. Then $A(x)\le(c(\theta)+o(1))x/\log x$, with his $c(\theta)\to0$. For $p\in E$, the trivial count of integers without small prime factors costs $o(x/\log x)$. This corrects his Remark 2.3.1, which says that an almost-all bound would not suffice.

## 5. Conditional theorems and a model theorem [proved, conditional / in a model]

* A negative answer follows from a positive proportion of the predicted incidences, with no primality condition.
* A positive answer would force $n!\bmod(n+1)$ and $n!\bmod q$ to be almost exclusive at $-1$. In the data they are independent (ratios 0.985–1.007).
* In the random model keeping Wilson, the reflection orbits and Mordell: $A^*(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ almost surely, with variance $O(\sqrt x/\log^2x)$.

## 6. Out-of-sample tests at $10^{14}$ [computed]

We computed the complete $N_p$ for all $p\le10^7$, and the Mordell set to $1.414\cdot10^7$. Against Rusakiewicz's list:
* Two-prime terms: 210,892 observed, 211,127 predicted, $z=-0.39$ with the model's variance including clustering.
* By mechanism: Wilson 0.995, generic 1.003, Mordell family 0.994.
* Dispersion of terms by witness: 1.870 at $10^{12}$ and 1.677 at $10^{14}$, against 1.874 and 1.689 predicted, with no free parameter.
* Terms with $\Omega\ge3$: 689 against 628 ($z=+0.95$ after clustering).
* All 326,522 witnesses in his list with primes below $10^7$ agree with our $N_p$.
* Problem #1072: the model distribution of $f(p)/p$ matches all primes in $[10^6,10^7)$ to within 1.5 standard errors (0.001). This includes the density $\frac34e^{-3/4}$ of $f(p)=p-1$.

Special indices [proved; partly classical]: $\frac{p-1}4$, $\frac{3(p-1)}4$ and $\frac{p-1}3$ never lie in $N_p$.

## How to check

* Theorem S: `UPPER_BOUND.md` (Lemma S, Theorem S, remarks). `zcat Np_1e7.txt.gz | python3 stewart_check.py` checks Lemma S on the data.
* The family:
  * `gcc -O3 -march=native -fopenmp -o jacobi_family jacobi_family.c && ./jacobi_family 12000 > jf_12000.txt`, then `python3 jacobi_bh.py` for the Bateman–Horn table and the members;
  * `verify_family.c` checks each member directly, without the lemma;
  * `structured_scan.py` scans a term list for fractional witnesses;
  * proofs in `JACOBI_FAMILY.md`.
* Enumeration to $10^{12}$: `enumerate.c` and `run.sh`, checked by brute force (to $10^7$), an independent program (to $10^8$), term-by-term re-verification and the OEIS b-files.
* `CONDITIONAL.md`, `PIGEONHOLE.md`, `RANDOM_MODEL.md`, `SECOND_MOMENT.md`, `PRIOR_WORK.md`, `SIDE_1072.md`.

**Who did what.** Claude (Anthropic; Opus models, latest Claude Opus 5.5), in sessions directed by Mateo Cebrián Fraile and his brother, did the mathematics, the code, the computations and this text. No human mathematician and no model from another family has reviewed the proofs.
