**Erdős #1073 — update to submission hqfz4c: an averaged Stewart lemma and a power saving $O(x^{5/6})$ for structured witnesses; $\sum_{p<Y}|N_p|\ll Y^{13/8}$ under GRH; a doubly forced family; an eighth-index lemma**

Mateo Cebrián Fraile · 23 December 2026 · repository: https://github.com/mateocebrian2-afk/erdos-1073-research · this text supersedes hqfz4c (sent earlier today), which remains a correct subset

**New since hqfz4c.**
* Lemma A (Stewart's lemma on average over primes, short intervals), which improves Theorem S from $x^{6/7}$ to $x^{5/6}$.
* Power savings for small witnesses ($n\le p^{\theta}$, $\theta<2/3$) and for witnesses near $p$ ($p-1-n\le p^\theta$, $\theta<1/2$), and a measured split of the terms below $10^{14}$.
* Theorem G: under GRH, $\sum_{p<Y}|N_p|\ll Y^{13/8}\log Y$. Hence $A(x)\le(0.5585+o(1))x/\log x$ and structured terms $O(x^{9/11}\log x)$.
* An eighth-index lemma, and a scan of all fractional indices up to denominator 60.
* Family data extended to $s\le20000$, and a test showing the cube-root condition is not a Chebotarev condition.

**What is ours and what is not.** We do not settle the question.
* *Not ours:*
  * J. Rusakiewicz's $A(x)\le(0.5926+o(1))x/\log x$, his list to $10^{14}$, the BHT model, and the route via $N(y)\ge y^\delta$ (submission xwnxwp);
  * B. Jain's $A(x)\ll x/\sqrt{\log x\log\log x}$, list to $10^{12}$ and constant $16+2\sqrt2$ (Zenodo 10.5281/zenodo.25141004);
  * this site's July report;
  * Stewart's lemma; Gauss's and Jacobi's binomial congruences; the order-8 congruence (Berndt–Evans–Williams, Thm 9.4.5; Evans, Acta Arith. 100 (2001));
  * the level-0 Jacobi primes (Cosgrave–Dilcher); Schur's irreducibility theorem; the Lagarias–Odlyzko prime ideal theorem under GRH.
* *Ours:* everything labelled [proved], [GRH], [conditional] or [computed] below, unless it is credited.

**Statement.** $A(x)$ is the number of composite $u<x$ with $u\mid n!+1$ for some $n$ (Erdos1073.A in Formal Conjectures). Is $A(x)\le x^{o(1)}$? Write $N_p$ for the set of $n<p$ with $p\mid n!+1$. Every witness of $u$ is $<P^-(u)$.

## 1. Structured witnesses [proved]

**Lemma S** (Stewart, explicit). If $q$ is prime, $\lambda\not\equiv0$, and $I$ is a set of $\ell\le q$ consecutive integers, then at most $3\ell^{2/3}+2$ elements of $I$ satisfy $n!\equiv\lambda\pmod q$.

**Lemma A.** Let $K(M,Q)$ be the number of pairs $(n,q)$ with $n\le M$, $q\in(Q,2Q]$ prime and $q\mid n!+1$. Let $\pi_Q=\pi(2Q)-\pi(Q)$ and $\lambda=\log(2M)/\log Q$. Then $K(M,Q)\le3.3\pi_Q^{2/3}\lambda^{1/3}M+\lambda M+4\pi_Q$.
*Proof.*
* If $q$ divides $n!+1$ and $(n+h)!+1$, it divides $F_h(n)=(n+1)\cdots(n+h)-1$. Since $1\le F_h(n)<(2M)^h$, this number has at most $h\lambda$ prime factors above $Q$. So the pairs of solutions at distance $h$, counted over all $q$, number at most $\lambda hM$.
* Cutting $[1,M]$ into blocks of length $H$ gives at least $k_q^2H/(4M)-k_q/2$ pairs at distance $<H$.
* Hence $\sum k_q^2\le2\lambda M^2H+2MK/H$. Cauchy–Schwarz and the choice $H\approx\sqrt{K/(\lambda M)}$ finish the proof. ∎

It beats Stewart summed over $q$ when $Q^{2/3}\lesssim M\lesssim Q$. We have not seen it in the literature. The checks are on all $N_q$, $q\le10^7$.

A two-prime term $u=pq<x$ ($p<q$) is $\varphi$-structured, for an affine map $\varphi(n)=(an+b)/c$, if some witness $n$ has $\varphi(n)\in\lbrace p,q\rbrace$.

**Theorem S.** There is an absolute $C$ such that, for every $\varphi$, the $\varphi$-structured two-prime terms below $x$ number at most $Cx^{5/6}$.
*Proof.*
* If $\varphi(n)=q$: count the pairs $(p,n)$, $p<\sqrt x$, $n\in N_p$. This is $\le\sum_{p<\sqrt x}(3p^{2/3}+2)\ll x^{5/6}$.
* If $\varphi(n)=p$: a term gives the pair $(n,q)$, and the pair gives back the term. Group $q$ into dyadic blocks $(Q,2Q]$:
  * $Q<\sqrt x$: Lemma A with $M=2Q$ gives $\ll Q^{5/3}$ per block;
  * $\sqrt x\le Q\le x^{2/3}$: Lemma A with $M=x/Q$ gives $\ll xQ^{-1/3}+Q$;
  * $Q>x^{2/3}$: count from $n$, at most $(x/Q)^2$.
  
  Each sum is $\ll x^{5/6}$. ∎

So the two-prime terms with witness $p-1$ (Wilson), $\frac{p-1}2$ or $\frac{q-1}2$ (Mordell), $\frac{2(r-1)}3$, $\frac{r-1}6$ or $\frac{5(r-1)}6$ number $O(x^{5/6})$. The terms with $r-1-n\le J$ number $O(Jx^{5/6})$. Two further remarks:
* *Small witnesses.* Witnesses $n\le P^-(u)^\theta$ give $O(x^{1/3+\theta}+x^{(1+\theta)/2})$ terms, by Lemma A on $[1,p^\theta]$ with at most $n$ primes $q$ per $n$.
* *Witnesses near $p$.* Witnesses with $1\le p-1-n\le p^\theta$ give $O(x^{1/2+\theta})$ terms. By Wilson's reflection $p\mid j!-(-1)^j$ for $j=p-1-n$, so there are $\le J^2$ pairs $(p,j)$ per block.
* *Barrier.* The exponent $5/6$ is exactly half the average-Stewart exponent $5/3$ (see §2).

**Where the terms lie, below $10^{14}$** [computed, on Rusakiewicz's list]:

| witness | share at $10^{10}$ | at $10^{12}$ | at $10^{14}$ | proved bound |
|---|---|---|---|---|
| structured | 57.7% | 57.0% | 57.3% | $O(x^{5/6})$ |
| small ($n\le p^{2/3}$) | 1.7% | 1.0% | 0.5% | power saving for $\theta<2/3$ |
| near $p$ ($p-1-n\le p^{1/2}$) | 0.5% | 0.2% | 0.1% | power saving for $\theta<1/2$ |
| generic middle | 40.1% | 41.8% | 42.1% | only $O(x/\log x)$ |

The $x/\log x$ barrier thus comes from the generic middle range and from terms with $\Omega\ge3$.

## 2. Under GRH [proved, conditional on GRH]

**Lemma I** (Schur). $F_h(X)=(X+1)\cdots(X+h)-1$ is irreducible over $\mathbb Q$.
*Proof.* If $F_h=gk$ with $g,k$ monic integer polynomials, then $g(-i)=-k(-i)=\pm1$ for $1\le i\le h$. So $g+k$, of degree $<h$, vanishes at $h$ points, and $k=-g$. Then $F_h=-g^2$, which is impossible for a monic polynomial. ∎

**Theorem G.** Under GRH for Dedekind zeta functions, $\sum_{p<Y}|N_p|\ll Y^{13/8}\log Y$. Stewart's bound gives $Y^{5/3}$.
*Proof.* Let $K_h=\mathbb Q[X]/(F_h)$. Its roots satisfy $|\theta|<h+2$, so $\log d_{K_h}\le h^2\log(2h+4)$. The degree-one primes of $K_h$, via Lagarias–Odlyzko under GRH, give
$$\textstyle\sum_{q\in(Q,2Q]}\rho_h(q)=\pi_Q+O(\sqrt Q\,h^2\log(hQ)),$$
where $\rho_h(q)$ is the number of roots of $F_h$ mod $q$. In Stewart's gap argument the consecutive solutions at gap $h$ are distinct roots of $F_h$, so
$$\textstyle\sum_{q\in(Q,2Q]}|N_q|\le\pi_Q(1+H+2Q/H)+O(\sqrt Q\,H^3\log Q).$$
Take $H=Q^{3/8}$. ∎

*Consequences under GRH.*
* Rusakiewicz's Remark 2.3.1 turns $G(Y)\ll Y^{1+\theta+o(1)}$ into the constant $c(\theta)=\sum_sI_s(1/(s+\theta))$. With $\theta=5/8$ this gives $A(x)\le(0.558517+o(1))x/\log x$, against his unconditional 0.592551. Our code reproduces his value term by term.
* The same argument on short intervals, combined with Lemma A, gives structured terms $O(x^{9/11}\log x)$.

## 3. A doubly forced family [proved; conditional consequence]

**Proposition 1.** Let $s$ be odd, $p=\frac{9s^2+1}2$ and $q=\frac{27s^2+1}4$, so that $p-1=\frac{2(q-1)}3$. If $p,q$ are prime, then $pq\mid(p-1)!+1$ if and only if $((q-1)/3)!\equiv1\pmod q$.
*Proof.* Wilson's theorem handles $p$. For $q$, Jacobi's congruence $\binom{2m}m\equiv-r$, with $m=\frac{q-1}3$ and here $r=1$, together with the reflection $m!(2m)!\equiv-1$, gives $(m!)^3\equiv1$ and $(2m)!\equiv-1\iff m!\equiv1$. ∎

**Theorem 2 [conditional].** If at least $S^c$ odd $s\le S$ satisfy Proposition 1 with $m!\equiv1$, for arbitrarily large $S$, then $A(x)\ge(x/35)^{c/4}$ infinitely often, so **the answer is no**. The hypothesis follows from two inputs:
* the Bateman–Horn conjecture for $18t^2+18t+5$ and $27t^2+27t+7$;
* a lower bound for the frequency of the cube root $m!\equiv1$, which is a one-prime condition.

We classify all doubly forced witnesses (Wilson, Mordell, third and sixth indices). The only other families are Wilson×sixth and Mordell×sixth, and each needs extra sign conditions.

**Data [computed].**
* For $s\le20000$: 278 prime pairs, against 247.6 from Bateman–Horn.
* The cube root is 1 for 92 of them (33.1%; and 356 of 1109 level-0 primes with $s\le12000$, 32.1%). That gives 92 terms, the largest about $4.8\cdot10^{18}$.
* Members checked directly: all below $10^{14}$ (8 of them), four just above, and one near $6.5\cdot10^{17}$. The 8 below $10^{14}$ are exactly the terms with $2q=3p-1$ in Rusakiewicz's list.
* The cube root is independent of the cubic character of 2 and of whether $p$ is prime.
* It is not a product of cubic residue symbols $(\beta/\pi)_3$ over $\omega$ and the 41 smallest primes $\beta$ of $\mathbb Z[\omega]$: the $\mathbb F_3$ system is inconsistent in 729 of 1107 equations. So the condition is not a Chebotarev condition in any small Kummer extension, and cannot be absorbed into Bateman–Horn with splitting conditions.

## 4. Special indices [proved; computed]

**Eighth-index lemma.** Let $p=8f+1=a^2+b^2=c^2+2d^2$ with $a\equiv1\pmod4$. Then
$$((3f)!)^4\equiv a\cdot\big(\tfrac{p-1}2\big)!/(4d^2)\equiv\pm b/(4d^2)\pmod p.$$
*Proof.* Write $g_k=(kf)!$. Duplication, $(2k)!\equiv(-1)^k4^kk!\,m!/(m-k)!$ with $m=\frac{p-1}2$, gives $g_2g_3\equiv\pm g_1g_4$. The order-8 congruence $\binom{4f}f\equiv\pm2c$ then gives $g_2^2g_3^4\equiv1/(4c^2)$. Gauss's $\binom{4f}{2f}\equiv2a$ together with $g_4^2\equiv-1$ finishes the proof. ∎
Consequently $\frac{3(p-1)}8$ and $\frac{5(p-1)}8$ lie in $N_p$ only when $4d^2\equiv\pm b\pmod p$, which happens for $O(X^{3/4})$ primes up to $X$ (a density-zero set). Checks:
* the identity holds for all 54,071 primes $p\equiv1\pmod8$ below $3\cdot10^6$;
* the three primes below $10^7$ where these indices are solutions all have $b=4d^2$.

**Scan [computed].** We tested all 1101 fractions $k/M$ with $M\le60$ against the complete $N_p$, $p\le10^7$. Only $1/2$, $2/3$, $1/6$ and $5/6$ pass the Bonferroni threshold. So every forced mechanism with denominator $\ge3$ lives on a density-zero set of primes and needs a root-of-unity condition. Wilson and Mordell, the only two acting on positive proportions of primes, cannot share a witness.

The quarter indices $\frac{p-1}4,\frac{3(p-1)}4$ and the index $\frac{p-1}3$ are never solutions.

## 5. Other results (as in hqfz4c)

* **Incidence criterion.** If the number of pairs $(n,q)$ with $n\le N$, $q\le N^K$ prime and $q\mid n!+1$ is at least $N+N^{2/3+\delta}$ infinitely often, then $A(x)\ge x^{\delta/(2K)+o(1)}$ infinitely often.
* **Almost-all bound.** A bound $|N_p|\le p^\theta$ outside a set of primes of relative density zero already gives $c(\theta)$.
* **Random model.** In the random model, $A^*(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$ almost surely.
* **Out-of-sample tests at $10^{14}$**, using our complete $N_p$ for $p\le10^7$:
  * two-prime terms 210,892 against 211,127 predicted ($z=-0.39$);
  * by mechanism: 0.995 (Wilson), 1.003 (generic), 0.994 (Mordell family);
  * dispersion 1.677 against 1.689;
  * 326,522 witness checks of his list, with no failure.
* **#1072.** The model distribution of $f(p)/p$ matches all primes in $[10^6,10^7)$.

## How to check

* `UPPER_BOUND.md`: Lemmas S, A and I, Theorems S and G, and the remarks. Scripts:
  * `lemma_a_check.py`, `stewart_check.py`: Lemmas A and S against the data;
  * `region_shares.py`: the table in §1;
  * `c_theta.py`: the constants $c(\theta)$.
* `JACOBI_FAMILY.md`: the family. Scripts:
  * `jacobi_family.c`, `jacobi_bh.py`: cube roots and the Bateman–Horn table;
  * `verify_family.c`: direct check of members;
  * `cubic_symbol_test.py`: the Chebotarev test.
* `SPECIAL_INDICES.md`: the special-index lemmas. Scripts: `octic_check.c`, `octic_binomials.py` (the eighth-index identity and the classical congruences), `fraction_scan.py`.
* The enumeration code with its independent checks; `PRIOR_WORK.md`.

**Who did what.** Claude (Anthropic; Opus models, latest Claude Opus 5.5), in sessions directed by Mateo Cebrián Fraile and his brother, did the mathematics, the code, the computations and this text. No human mathematician and no model from another family has reviewed the proofs.

---
*Sent through erdosproblemaday.com/submit on 23 December 2026 as a verified partial result; reference xuwyyx. The text above is exactly what was sent.*
