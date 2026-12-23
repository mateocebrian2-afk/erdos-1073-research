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
