# A first non-trivial upper bound for A(x)

**Theorem.** As $x\to\infty$,
$$A(x)\ \le\ \Big(\frac{2e^{-\gamma}}{\sqrt3}+o(1)\Big)\,\frac{x}{\sqrt{\log x\,\log\log x}}\qquad\Big(\tfrac{2e^{-\gamma}}{\sqrt3}=0.6484\ldots\Big).$$

> **Superseded.** A bound of the same order was obtained earlier by B. Jain (Zenodo doi:10.5281/zenodo.25141004, 12 Dec 2026). J. Rusakiewicz (21 Dec 2026) proved $A(x)\le(0.5926+o(1))x/\log x$. See [PRIOR_WORK.md](PRIOR_WORK.md). The proof below is kept as an independent derivation.

This improves the elementary bound $A(x)\ll x/\log\log x$ (Lemma 4 of [NOTE.md](NOTE.md)). It is still very far from the predicted $x^{1/2+o(1)}$, so it does not settle Erdős's question. Both ingredients are elementary: a divisor count for $n!+1$ and Stewart's lemma.

**Stewart's lemma** [St04, Lemma 3]. There is an absolute constant $c$ with the following property. For every prime $p$ and every interval $I$ of length $\ell\ge1$, at most $c\,\ell^{2/3}$ integers $k\in I$ satisfy $p\mid k!+1$. In particular $|N_p|\le c\,p^{2/3}$.

**Lemma A (divisor count).** Let $M\ge2$ be an integer all of whose prime factors are $\ge P$, with $\Omega(M)\le r$. Then the number of divisors $m\le Y$ of $M$ is at most $\sum_{j\le J}\binom{r}{j}$, where $J=\lfloor \log Y/\log P\rfloor$. If $1\le J\le r$ this is at most $(er/J)^J$.

*Proof.* Write $M=\prod q_i^{a_i}$. The number of divisors with $\Omega(d)=j$ is the coefficient of $t^j$ in $\prod_i(1+t+\dots+t^{a_i})$. Coefficientwise this is at most $(1+t)^{\sum a_i}$, whose $t^j$ coefficient is $\binom{\Omega(M)}{j}\le\binom{r}{j}$. A divisor $d\le Y$ has $\Omega(d)\le J$. The last inequality is the standard bound $\sum_{j\le J}\binom rj\le(er/J)^J$. ∎

**Proof of the theorem.** Let $L=\log x$. Fix $b<3/4$ and put $s=\sqrt{bL\log L}$ and $z=e^{s}$. Every counted $u<x$ has a witness $n<p:=P^-(u)$ with $u\mid n!+1$ (Lemma 1 of the note).

*(a) $p>z$.* Then $u$ is $z$-rough. Since $z\to\infty$ and $L/s\to\infty$, the fundamental lemma of the sieve (or de Bruijn's asymptotic for $\Phi(x,z)$) gives
$$\#\{u<x:\ P^-(u)>z\}=(1+o(1))\,x\prod_{q\le z}\Big(1-\frac1q\Big)=(e^{-\gamma}+o(1))\frac{x}{s}.$$

*(b) $p\le z$.* Write $u=pm$. Then $m<x/p$, every prime factor of $m$ is $\ge p$, and $m\mid n!+1$ for some $n\in N_p$. Fix $p$ and $n\in N_p$, and let $M$ be the part of $n!+1$ made of primes $\ge p$. Since $n!+1\le n^n$ and $n<p$,
$$\Omega(M)\le \frac{\log(n!+1)}{\log p}\le\frac{n\log n}{\log p}< p .$$
Lemma A with $r=p$, $P=p$, $Y=x/p$ and $J_p=\lfloor\log(x/p)/\log p\rfloor$ bounds the number of possible $m$ by $(ep/J_p)^{J_p}\le (x/p)(e/J_p)^{J_p}$, as long as $1\le J_p\le p$. When $J_p>p$, which needs $p\log p<L$, the bound is $2^p\le 2^{2L/\log L}=x^{o(1)}$. Summing over $n\in N_p$ with Stewart's lemma and then over $p\le z$:
$$\#(b)\ \le\ x^{o(1)}+c\,x\sum_{p\le z}p^{-1/3}\Big(\frac{e}{J_p}\Big)^{J_p}\ \le\ x^{o(1)}+2c\,x\,z^{2/3}\Big(\frac eJ\Big)^{J}.$$
Here $J=L/s-2\le J_p$ for $p\le z$, and $(e/J)^J$ is decreasing for $J\ge1$. Now
$$\log\Big(z^{2/3}(e/J)^J\Big)=\tfrac23 s-J(\log J-1)=\sqrt{L\log L}\Big(\tfrac23\sqrt b-\tfrac1{2\sqrt b}+o(1)\Big),$$
because $J=\sqrt{L/(b\log L)}\,(1+o(1))$ and $\log J=\tfrac12\log L\,(1+o(1))$. The bracket is negative exactly when $b<3/4$. So $\#(b)\le x\exp(-c_b\sqrt{L\log L})=o(x/s)$.

Adding (a) and (b) gives $A(x)\le(e^{-\gamma}/\sqrt b+o(1))\,x/\sqrt{L\log L}$ for every $b<3/4$. ∎

**Remarks.**
1. Without Stewart's lemma, using only $|N_p|<p$, the same argument works for $b<1/2$ and gives the constant $\sqrt2e^{-\gamma}$. More generally, a bound $|N_p|\ll p^{\theta}$ gives $b<1/(2\theta)$.
2. The loss is entirely in (a): there are many $z$-rough integers, and nothing is known about which of them divide some $n!+1$. Going beyond $x/(\log x)^{1/2+o(1)}$ with this method needs better control of $\Omega$ of the $p$-rough part of $n!+1$ than the trivial bound $\log(n!+1)/\log p$. Even under the heuristic $|N_p|=O(1)$ this method stops at about $x\log\log x/\log x$.

## A power saving for structured witnesses

All the general upper bounds (Theorem 5 above; Jain; Rusakiewicz's $0.5926\,x/\log x$) lose because a prime $p$ can carry up to $p^{2/3}$ witnesses $n$, and each $n!+1$ up to $n$ prime factors. When the witness *determines* one of the two primes, as in Wilson's mechanism $p=n+1$, one can count from the other prime instead, and Stewart's lemma then gives a power saving.

**Lemma S (Stewart, explicit).** Let $q$ be prime, $\lambda\not\equiv0$, and $I$ a set of $\ell\le q$ consecutive integers. Then $\#\{n\in I: n!\equiv\lambda\pmod q\}\le3\ell^{2/3}+2$.

*Proof.* Let $n_1<\dots<n_k$ be the solutions. If $n_{i+1}-n_i=h$, then $(n_i+1)\cdots(n_i+h)\equiv1$, so $n_i$ is a root of the monic polynomial $(X+1)\cdots(X+h)-1$ of degree $h$. The $n_i$ are distinct mod $q$, so at most $h$ gaps equal $h$. Gaps larger than $H$ number less than $\ell/H$. Hence $k\le1+H(H+1)/2+\ell/H$. Take $H=\lceil\ell^{1/3}\rceil$. ∎

(On all 664,411 sets $N_q$ with $10^3<q\le10^7$, the largest ratio of the number of solutions in a window to $3\ell^{2/3}+2$ is 0.21.)

Call a two-prime term $u=pq<x$ ($p<q$) **$\varphi$-structured**, for an affine map $\varphi(n)=(an+b)/c$ with integers $a,c\ge1$, if some witness $n$ of $u$ has $\varphi(n)\in\{p,q\}$. Examples:
* Wilson: $\varphi(n)=n+1$ at $p$.
* Mordell: $\varphi(n)=2n+1$, at $p$ or at $q$.
* Third index: $\varphi(n)=(3n+2)/2$, at either prime.
* Sixth indices: $\varphi(n)=6n+1$ and $\varphi(n)=(6n+5)/5$.
* Witness close to a prime: $\varphi(n)=n+1+j$ means $r-1-n=j$ for $r\in\{p,q\}$.

**Theorem S (23 December 2026).** There is an absolute constant $C$ such that for every affine map $\varphi$ as above and every $x\ge2$, the number of $\varphi$-structured two-prime terms below $x$ is at most $C\,x^{6/7}$. Consequently:
* the two-prime terms with witness $n=p-1$, $n=\frac{p-1}2$, $n=\frac{q-1}2$, $n=\frac{2(r-1)}3$, $n=\frac{r-1}6$ or $n=\frac{5(r-1)}6$ number $O(x^{6/7})$;
* the two-prime terms with a witness $n$ such that $r-1-n\le J$ for $r=p$ or $r=q$ number $O(J\,x^{6/7})$, uniformly in $J$.

*Proof.* There are two cases, according to which prime $\varphi$ determines.

*(i) $\varphi(n)=q$, the larger prime.* Count pairs $(p,n)$ with $p<\sqrt x$ and $n\in N_p$; then $q$ is determined by $n$. By Lemma S on $[1,p)$, $|N_p|\le3p^{2/3}+2$, so the number is at most $\sum_{p<\sqrt x}(3p^{2/3}+2)\ll x^{5/6}/\log x$.

*(ii) $\varphi(n)=p$, the smaller prime.* Now $p$ is determined by $n$, and $n<p<q$, $n<p<x/q$. Group the terms by the dyadic block $(Q,2Q]$ containing $q$.
* $Q<\sqrt x$: the witness lies in $N_q\cap[1,q)$, so by Lemma S at most $\pi(2Q)\,(3(2Q)^{2/3}+2)$ terms. Summed over these blocks: $\ll x^{5/6}/\log x$.
* $\sqrt x\le Q\le x^{4/7}$: the witness lies in $N_q\cap[1,x/Q]$, an interval of length $x/Q\le Q<q$. By Lemma S there are at most $\pi(2Q)\,(3(x/Q)^{2/3}+2)\ll Q^{1/3}x^{2/3}/\log Q$ terms. Summed over these blocks: $\ll x^{4/21+2/3}/\log x=x^{6/7}/\log x$.
* $Q>x^{4/7}$: count instead the pairs $(n,q)$ with $n<x/Q$ and $q\in(Q,2Q]$ a prime factor of $n!+1$. Each $n$ gives at most $\log(n!+1)/\log Q\le n\log x/\log Q\le\frac74n$ of them, so the block contributes at most $\frac78(x/Q)^2$. Summed over $Q>x^{4/7}$: $\ll x^{6/7}$.

The constants do not depend on $\varphi$. For the second consequence, apply the theorem to the $2(J+1)$ maps $n+1+j$, $0\le j\le J$, one for each prime. ∎

**What it shows.** At $x=10^{14}$, 120,914 of the 210,892 two-prime terms have one of the witnesses $p-1$, $\frac{p-1}2$, $\frac{q-1}2$. Every structured mechanism, Wilson's included, is now provably $O(x^{6/7})$. The model predicts about $\sqrt x/\log^2x$ for each, so the barrier at $x/\log x$ comes only from **generic** witnesses, which are far from $p-1$ and from every fixed fraction of $p-1$ and $q-1$, and from terms with $\Omega(u)\ge3$. For a generic witness neither prime is determined by $n$, and this proof does not apply.

**Remark (small witnesses).** Small generic witnesses are also harmless. If $n\le p^{\theta}$ with $p=P^-(u)$, then for each $p$ Lemma S gives at most $3p^{2\theta/3}+2$ such $n\in N_p$, and each $n$ gives at most $n\le p^\theta$ primes $q$. Summing over $p<\sqrt x$, the two-prime terms with a witness $n\le P^-(u)^\theta$ number $O(x^{1/2+5\theta/6})$, a power saving for every $\theta<3/5$. The terms that the methods of this repository cannot bound by a power of $x$ are therefore exactly the two-prime terms whose witnesses all lie in $[p^{3/5},\,p-J]$ and are not at a fixed fraction of $p-1$ or $q-1$, together with the terms with $\Omega(u)\ge3$.

**Remark (more prime factors).** The same argument, counting from the largest prime factor $q$, bounds the Wilson-type terms with exactly $s$ prime factors ($n=P^-(u)-1$, $\Omega(u)=s$) by $O_s(x^{3s/(3s+1)})$. It balances Lemma S on $[1,(x/q)^{1/(s-1)}]$, with at most $n^{s-2}$ choices of the middle factors, against the count from $n$. The exponent tends to 1 as $s$ grows. Without information on how $W_p=((p-1)!+1)/p$ factors, the divisor count $\binom{p}{v}\approx(x/p)/v!$ cannot be beaten, so these methods give no saving uniform in $s$.

## An almost-all bound for $g(p)$ would suffice

Write $g(p)=|N_p|$. Rusakiewicz's proof of $A(x)\le(0.5926+o(1))x/\log x$ ([Ru26], Theorem 1) uses $g$ only through $G(Y)=\sum_{p<Y}g(p)$. His Remark 2.3.1 shows that an average bound $G(Y)\ll Y^{1+\theta}$ gives the constant $c(\theta)=\sum_{s\ge2}I_s(1/(s+\theta))$, with $c(\theta)\approx\theta$ as $\theta\to0$. It adds that a bound for almost all $p$ would not suffice. That is true for his counting lemma alone, but the trivial bound on the exceptional primes closes the gap.

**Proposition (23 December 2026).** Let $0<\theta\le2/3$. Suppose there are a constant $C$ and a set $E$ of primes with $\#(E\cap(Y,2Y])=o(Y/\log Y)$ such that $g(p)\le Cp^\theta$ for every prime $p\notin E$. Then
$$A(x)\le(c(\theta)+o(1))\,\frac{x}{\log x}.$$
In particular, if such an $E$ exists for every $\theta>0$, then $A(x)=o(x/\log x)$.

*Proof.* We follow the proof of [Ru26, Theorem 1] and use its notation: Lemma 5, Fact 7, Lemma 8, $L=\log x$, $S=\lceil3L/\log L\rceil$, and the thresholds $Y_s\ge x^{3/(3s+2)-o(1)}$. Classes (a) ($\Omega(u)\ge S$) and the non-squarefree $u$ are as there. Split the remaining $u$ by whether $p=P^-(u)$ lies in $E$.
* *$p\notin E$.* Lemma 5, summed only over $p\notin E$, gives $H_s^{\notin E}(Y)\le C\,2^{s-1}Y^{s+\theta}/(s-1)!$. With the thresholds $Y'_s=\lfloor((s-1)!\,x/(C2^{s-1}L^2))^{1/(s+\theta)}\rfloor\ge x^{1/(s+\theta)-o(1)}$ of Remark 2.3.1:
  * the $u$ with $p<Y'_s$ number at most $x/L^2$ for each $s<S$;
  * for each fixed $s$, the $u$ with $p\ge Y'_s$ number at most $(I_s(1/(s+\theta))+o(1))\,x/L$, by Fact 7.
* *$p\in E$, $p<Y_s$.* Lemma 5 with Stewart's bound (all $p$), as in [Ru26]: at most $x/L^2$ for each $s<S$.
* *$p\in E$, $p\ge Y_s$, $s$ fixed.* Repeat the first step of the proof of Fact 7 with the sum restricted to $p\in E$. The count is at most $B_s\,(x/L)\sum_{p\in E,\ x^{3/(3s+2)-\varepsilon}\le p\le x^{1/s}}1/p$ with $B_s$ bounded. Each dyadic block $(Y,2Y]$ contributes $o(1/\log Y)$ to this sum, there are $O(L)$ blocks, and $\log Y\asymp L$ throughout, so the sum is $o(1)$.
* *Large $s$.* For $s_0<s<S$, Lemma 8 bounds all squarefree $u$ with $P^-(u)\ge\min(Y_s,Y'_s)$, whether or not $p\in E$, by $\eta(s_0)\,x/L$ in total, with $\eta(s_0)\to0$.

Adding up, $\limsup_{x\to\infty}A(x)L/x\le\sum_{s\le s_0}I_s(1/(s+\theta))+\eta(s_0)$ for every $s_0$. ∎

The point of the proposition is the shape of the missing input. It is enough to show that $g(p)\le p^{\theta}$ outside a sparse set of primes, rather than to control the average $G(Y)$. Stewart's bound does not give this. Markov's inequality applied to $G(Y)\le3Y^{5/3}$ bounds the exceptional set by $3Y^{5/3-\theta}$, which is $o(Y/\log Y)$ only when $\theta>2/3$. The model predicts $g(p)\le3$ for about 84% of primes, and $g(p)\le\log p$ outside a set of density zero.

[Ru26] J. Rusakiewicz, github.com/AshSparkSoftware/erdos-1073, `proof.md` (21 Dec 2026).

[St04] C. L. Stewart, *On the greatest and least prime factors of n!+1, II*, Publ. Math. Debrecen 65 (2004), 461–480.
