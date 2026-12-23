**Erdős #1073 — update to submission xuwyyx: an unconditional average bound $\sum_{p<Y}|N_p|\ll Y^{8/5}$, hence $A(x)\le(0.5380+o(1))\,x/\log x$**

Mateo Cebrián Fraile · 23 December 2026 · repository: https://github.com/mateocebrian2-afk/erdos-1073-research · this text replaces the upper-bound parts of xuwyyx (its Theorem G under GRH, and the exponent $5/6$ of its Theorem S); everything else in xuwyyx stands.

**New since xuwyyx.**
* Lemma T and Theorem T: triples of consecutive solutions of $n!\equiv\lambda\pmod p$, together with resultants, give $\sum_{p<Y}|N_p|\ll Y^{8/5}(\log Y)^{-4/5}$ **without any hypothesis**. Stewart's bound gives $Y^{5/3}$, and GRH gave us $Y^{13/8}$.
* Consequences:
  * $A(x)\le(0.537960+o(1))\,x/\log x$ unconditionally, against Rusakiewicz's $0.592551$;
  * structured two-prime terms $O(x^{4/5}(\log x)^{1/5})$, against $x^{5/6}$;
  * for all but $O(Q^{1-\varepsilon})$ primes $p\in(Q,2Q]$, no value is taken by $n!$, $n<p$, more than $p^{3/5+\varepsilon}$ times.

**What is ours and what is not.** We do not settle the question. The generic two-prime terms keep the order $x/\log x$; only the constant improves.
* *Not ours:*
  * Rusakiewicz's Theorem 1 and Remark 2.3.1, which turns $G(Y)\le CY^{1+\theta}$ into the constant $c(\theta)=\sum_{s\ge2}I_s(1/(s+\theta))$ (submission xwnxwp);
  * Stewart's lemma; Schur's irreducibility of $\prod_{i}(X+a_i)-1$;
  * the standard facts on resultants and the Smith normal form.
* *Ours:* Lemma T, Theorem T and the consequences below. Bounding how often a prime divides through the size of an auxiliary nonzero integer is a standard device (L. Lai, Bull. Austral. Math. Soc. 2025, uses an elimination of this kind for $P(n!+1)$). We have not found an average-over-primes bound for $n!\equiv\lambda\pmod p$ in the literature we checked: Stewart; Garaev–Luca–Shparlinski 2004–05; Klurman–Munsch 2017; Garaev–Hernández 2017; Grebennikov–Sagdeev–Semchankau–Vasilevskii 2022.

**Notation.** $A(x)$ is the number of composite $u<x$ with $u\mid n!+1$ for some $n$ (Erdos1073.A in Formal Conjectures); the question is whether $A(x)\le x^{o(1)}$. Write $N_p$ for the set of $n<p$ with $p\mid n!+1$, $G(Y)=\sum_{p<Y}|N_p|$, $\pi_Q=\pi(2Q)-\pi(Q)$, and $F_h(X)=(X+1)\cdots(X+h)-1$.

## Lemma T [proved]

For $h,h'\ge1$ let $R_{h,h'}=\mathrm{Res}\big(F_h(X),\,F_{h'}(X+h)\big)$.
1. $R_{h,h'}\ne0$, and $\log|R_{h,h'}|\le h\big(h'\log(2h+h'+2)+1\big)$.
2. Let $p$ be prime, $\lambda\not\equiv0\pmod p$, and $I\subseteq[0,p-1]$ a set of $M$ consecutive integers. Then for every $H\ge1$
$$\#\lbrace n\in I:\ n!\equiv\lambda\pmod p\rbrace\ \le\ 2+\frac{2M}{H+1}+\sum_{h,h'\le H}v_p(R_{h,h'}).$$

*Proof.*
* *$R_{h,h'}\ne0$.* $F_h$ is irreducible (Schur: if $F_h=gk$ with $g,k$ monic, then $g(-i)=-k(-i)=\pm1$ for $1\le i\le h$, so $g+k$, of degree $<h$, has $h$ roots and $k=-g$, which is absurd). Its shift $F_{h'}(X+h)$ is irreducible too. Two monic irreducible polynomials with a common root are equal, and these two are not: for $h\ne h'$ the degrees differ, and for $h=h'$ the root sets $\lbrace-i\rbrace$ and $\lbrace-h-i\rbrace$ of $F_h+1$ and $F_h(X+h)+1$ differ.
* *Size.* $F_h$ is monic, so $R_{h,h'}=\prod_\theta F_{h'}(\theta+h)$ over the roots $\theta$ of $F_h$. Every root has $|\theta|<h+2$, since otherwise every factor $|\theta+i|\ge2$. Hence $|F_{h'}(\theta+h)|\le(2h+h'+2)^{h'}+1$.
* *Common roots and valuations.* For monic $f,g\in\mathbb Z[X]$, the Sylvester matrix has rank $\deg f+\deg g-\deg\gcd(\bar f,\bar g)$ over $\mathbb F_p$. By the Smith normal form over $\mathbb Z$, $p^{\deg\gcd(\bar f,\bar g)}$ divides $\mathrm{Res}(f,g)$. So $\bar f,\bar g$ have at most $v_p(\mathrm{Res}(f,g))$ common roots in $\mathbb F_p$.
* *Triples.* Let $n_1<\dots<n_k$ be the solutions in $I$ and $g_i=n_{i+1}-n_i$. If $(g_i,g_{i+1})=(h,h')$, then $(n_i+1)\cdots(n_i+h)\equiv n_{i+1}!/n_i!\equiv1$ and $(n_i+h+1)\cdots(n_i+h+h')\equiv n_{i+2}!/n_{i+1}!\equiv1$. So $n_i$ is a common root mod $p$ of $F_h(X)$ and $F_{h'}(X+h)$, and distinct $i$ give distinct residues. Hence at most $v_p(R_{h,h'})$ of the $k-2$ consecutive triples have gaps $(h,h')$.
* *Long gaps.* Since $\sum g_i\le M-1$, fewer than $M/(H+1)$ gaps exceed $H$. Each lies in at most two triples, and every other triple has both gaps $\le H$. ∎

## Theorem T [proved]

For $Q\ge2$ and $1\le M\le2Q$,
$$\sum_{Q<p\le2Q}\ \max_{\lambda,\,I}\ \#\lbrace n\in I:\ n!\equiv\lambda\pmod p\rbrace\ \ll\ \frac{(MQ)^{4/5}}{(\log Q)^{4/5}}+\frac{Q}{\log Q},$$
where the maximum is over $\lambda\not\equiv0$ and sets $I$ of $M$ consecutive integers in $[0,p-1]$. In particular $G(Y)\ll Y^{8/5}(\log Y)^{-4/5}$.

*Proof.* The bound of Lemma T(2) does not depend on $\lambda$ or $I$. Sum it over $p\in(Q,2Q]$, using $\sum_pv_p(R)\log p\le\log|R|$:
$$\sum_{Q<p\le2Q}\max_{\lambda,I}(\cdots)\ \le\ 2\pi_Q+\frac{2M\pi_Q}{H+1}+\frac1{\log Q}\sum_{h,h'\le H}h\big(h'\log(2h+h'+2)+1\big).$$
The last sum is at most $\big(H(H+1)/2\big)^2\log(3H+2)+H^2(H+1)$. Take $H=\lceil(MQ/\log Q)^{1/5}\rceil$. Since $MQ\le2Q^2$, $\log(3H+2)\ll\log Q$, and both main terms are $\ll(MQ)^{4/5}(\log Q)^{-4/5}$. For $G(Y)$ take $I=[0,p-1]$, with $M=2Q$, and sum over dyadic blocks. ∎

For one prime the bound is useless, because $v_p(R_{h,h'})$ can be as large as $\log|R_{h,h'}|/\log p$; Stewart's $3p^{2/3}$ stays the best individual bound. The gain is that a fixed nonzero integer has few prime factors in $(Q,2Q]$.

## Consequences [proved]

* **The constant.** Rusakiewicz's Remark 2.3.1 uses $g(p)=|N_p|$ only through $G(Y)\le CY^{1+\theta}$. With $\theta=3/5$:
$$A(x)\ \le\ (0.537960\ldots+o(1))\,\frac{x}{\log x}.$$
The terms are $0.470004$ ($s=2$, which is $\log(8/5)$), $0.063784$, $0.004023$ and $0.000146$. Our code reproduces his $0.592551$ at $\theta=2/3$ term by term. The semiprimes $pq$ now enter only for $p\ge x^{5/13}$ instead of $x^{3/8}$.
* **Almost all primes.** By Markov's inequality, for all but $O(Q^{1-\varepsilon})$ primes $p\in(Q,2Q]$ every $\lambda\not\equiv0$ is taken by $n!$, $n<p$, at most $p^{3/5+\varepsilon}$ times.
* **Structured witnesses (Theorem S′).** A two-prime term $u=pq<x$ ($p<q$) is $\varphi$-structured, for an affine map $\varphi(n)=(an+b)/c$, if a witness $n$ has $\varphi(n)\in\lbrace p,q\rbrace$. Uniformly in $\varphi$, these terms number $O(x^{4/5}(\log x)^{1/5})$.
  * If $\varphi(n)=q$: count the pairs $(p,n)$ with $p<\sqrt x$ and $n\in N_p$. That is $G(\sqrt x)\ll x^{4/5}(\log x)^{-4/5}$.
  * If $\varphi(n)=p$: a term gives the pair $(n,q)$ with $q\mid n!+1$, and the pair gives back the term. Group $q$ into dyadic blocks $(Q,2Q]$:
    * $Q<\sqrt x$: Theorem T with $M=2Q$ gives $\ll Q^{8/5}(\log Q)^{-4/5}$;
    * $\sqrt x\le Q\le x^{4/5}$: Theorem T with $M=x/Q$ gives $\ll x^{4/5}(\log x)^{-4/5}+Q/\log Q$ per block;
    * $Q>x^{4/5}$: count from $n<x/Q$, at most $\frac34(x/Q)^2$ per block.
  
  This covers the witnesses $p-1$ (Wilson), $\frac{p-1}2$ and $\frac{q-1}2$ (Mordell), and the third and sixth indices. The terms with $r-1-n\le J$ for $r\in\lbrace p,q\rbrace$ number $O(Jx^{4/5}(\log x)^{1/5})$.
* **GRH no longer helps.** Theorem T is better than our conditional $Y^{13/8}$, and its consequences are better too ($0.537960$ against $0.558517$; $x^{4/5}$ against $x^{9/11}$).

## Limits of the method

* The loss is in $\sum_pv_p(R)\log p\le\log|R|$, which allows every resultant to have all its prime factors in $(Q,2Q]$. A typical integer has about $\log2/\log Q$ of them there.
* With $r\ge4$ consecutive solutions there are $H^{r-1}$ gap patterns, and one resultant still costs $\asymp H^2$ per pattern, so triples are the best case.
* If the resultants $R_{h,h'}$ had, on average over $h,h'\le H$, a bounded number of prime factors in $(Q,2Q]$, the same argument would give $G(Y)\ll Y^{4/3+o(1)}$. We see no way to prove this.

## Checks [computed]

* Exact resultants for all $h,h'\le9$: none vanishes, and all satisfy the size bound (for example $\log|R_{9,9}|=169.1$, against $281.8$).
* $\deg\gcd\le v_p(R_{h,h'})$ for every prime $p<3000$ and $h,h'\le9$: 75 cases with a common root, 64 of them with equality.
* On the complete $N_p$, $p<10^7$: the start of each consecutive triple is a common root (20,000 sampled), and the per-prime inequality of Lemma T(2) holds with $H\le9$ for every prime.
* Consecutive triples with both gaps $\le20$ are almost absent from the data: 3 in all blocks $(Q,2Q]$ with $2^{10}\le Q\le2^{22}$, against proved bounds of 11,000 to 24,000 per block.

## How to check

* `UPPER_BOUND.md`, section "Triples of solutions": Lemma T, Theorem T and the consequences.
* `triple_check.py` (+ `triple_check.log`): the resultant and valuation checks and the per-prime inequality on the data.
* `triple_aggregate.py` (+ `triple_aggregate.log`): the block counts.
* `c_theta.py`: the constants $c(\theta)$.

**Who did what.** Claude (Anthropic; Claude Opus 5.5), in sessions directed by Mateo Cebrián Fraile, did the mathematics, the code, the computations and this text. No human mathematician and no model from another family has reviewed the proofs.

---
*Sent through erdosproblemaday.com/submit on 23 December 2026 as a verified partial result; reference ffvjqc. The text above is exactly what was sent.*
