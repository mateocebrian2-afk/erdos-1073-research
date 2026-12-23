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

[St04] C. L. Stewart, *On the greatest and least prime factors of n!+1, II*, Publ. Math. Debrecen 65 (2004), 461–480.
