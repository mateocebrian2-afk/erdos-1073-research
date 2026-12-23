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

All the general upper bounds (Theorem 5 above; Jain; Rusakiewicz's $0.5926\,x/\log x$) lose because a prime $p$ can carry up to $p^{2/3}$ witnesses $n$, and each $n!+1$ up to $n$ prime factors. When the witness *determines* one of the two primes, as in Wilson's mechanism $p=n+1$, one can count from the other prime instead. Stewart's lemma then gives a power saving, and an average form of it, Lemma A below, gives a better one.

**Lemma S (Stewart, explicit).** Let $q$ be prime, $\lambda\not\equiv0$, and $I$ a set of $\ell\le q$ consecutive integers. Then $\#\{n\in I: n!\equiv\lambda\pmod q\}\le3\ell^{2/3}+2$.

*Proof.* Let $n_1<\dots<n_k$ be the solutions. If $n_{i+1}-n_i=h$, then $(n_i+1)\cdots(n_i+h)\equiv1$, so $n_i$ is a root of the monic polynomial $(X+1)\cdots(X+h)-1$ of degree $h$. The $n_i$ are distinct mod $q$, so at most $h$ gaps equal $h$. Gaps larger than $H$ number less than $\ell/H$. Hence $k\le1+H(H+1)/2+\ell/H$. Take $H=\lceil\ell^{1/3}\rceil$. ∎

(On all 664,411 sets $N_q$ with $10^3<q\le10^7$, the largest ratio of the number of solutions in a window to $3\ell^{2/3}+2$ is 0.21; [stewart_check.py](stewart_check.py).)

**Lemma A (Stewart on average over primes, 23 December 2026).** Let $M,Q\ge2$, let $\pi_Q$ be the number of primes in $(Q,2Q]$, and $\lambda=\log(2M)/\log Q$. Then
$$K(M,Q):=\#\{(n,q): 1\le n\le M,\ q\in(Q,2Q]\text{ prime},\ q\mid n!+1\}\ \le\ 3.3\,\pi_Q^{2/3}\lambda^{1/3}M+\lambda M+4\pi_Q .$$

*Proof.* Write $k_q$ for the number of $n\le M$ with $q\mid n!+1$, so $K=\sum_qk_q$.
* *Pairs with a given gap.* If $q$ divides $n!+1$ and $(n+h)!+1$, then it divides $F_h(n)=(n+1)\cdots(n+h)-1$, since $(n+h)!+1-(n+1)\cdots(n+h)\,(n!+1)=-F_h(n)$. Now $1\le F_h(n)<(2M)^h$ for $n,h\le M$, so $F_h(n)$ has at most $h\lambda$ prime factors above $Q$. Summing over $n$, the pairs $(n,n+h)$ of solutions, counted over all $q\in(Q,2Q]$, number at most $\lambda hM$.
* *Pigeonhole.* Cut $[1,M]$ into $\lceil M/H\rceil\le2M/H$ blocks of $H$ consecutive integers. A set of $k_q$ solutions has at least $k_q^2H/(4M)-k_q/2$ pairs inside one block, hence at gap $<H$.
* Summing over $q$ and $h<H$: $\sum_q k_q^2\le2\lambda M^2H+2MK/H$.
* Cauchy–Schwarz gives $K^2\le\pi_Q\sum_qk_q^2$.
  * If $K\ge\lambda M$ and $H=\lceil\sqrt{K/(\lambda M)}\rceil\le M$, the right side is at most $6\pi_Q\sqrt{\lambda M^3K}$, so $K\le6^{2/3}\pi_Q^{2/3}\lambda^{1/3}M$.
  * If that $H$ exceeds $M$, take $H=M$: then $K^2\le\pi_Q(2\lambda M^3+2K)\le4\pi_QK$.
  * If $K<\lambda M$, there is nothing to prove. ∎

Lemma S counts one prime at a time and gives $\pi_Q(3M^{2/3}+2)$. Lemma A is better when $M<\pi_Q$. Counting from $n$ gives $\sum_{n\le M}\log(n!+1)/\log Q\approx\lambda M^2/2$, and Lemma A is better than that when $\pi_Q^{2/3}<M$. So it wins in the range $Q^{2/3}\lesssim M\lesssim Q$. We have not found it in the literature (the published results on $n!\bmod p$ that we saw concern one prime at a time: Stewart, Garaev–Luca–Shparlinski, Klurman–Munsch, Garaev–Hernández). The argument is elementary, so it may well be known. It was checked against the complete sets $N_q$ for $Q=2^{17},\dots,2^{22}$ and $M=Q^{0.3},\dots,Q$ ([lemma_a_check.py](lemma_a_check.py)).

Call a two-prime term $u=pq<x$ ($p<q$) **$\varphi$-structured**, for an affine map $\varphi(n)=(an+b)/c$ with integers $a,c\ge1$, if some witness $n$ of $u$ has $\varphi(n)\in\{p,q\}$. Examples:
* Wilson: $\varphi(n)=n+1$ at $p$.
* Mordell: $\varphi(n)=2n+1$, at $p$ or at $q$.
* Third index: $\varphi(n)=(3n+2)/2$, at either prime.
* Sixth indices: $\varphi(n)=6n+1$ and $\varphi(n)=(6n+5)/5$.
* Witness close to a prime: $\varphi(n)=n+1+j$ means $r-1-n=j$ for $r\in\{p,q\}$.

**Theorem S.** There is an absolute constant $C$ such that for every affine map $\varphi$ as above and every $x\ge2$, the number of $\varphi$-structured two-prime terms below $x$ is at most $C\,x^{5/6}$. Consequently:
* the two-prime terms with witness $n=p-1$, $n=\frac{p-1}2$, $n=\frac{q-1}2$, $n=\frac{2(r-1)}3$, $n=\frac{r-1}6$ or $n=\frac{5(r-1)}6$ number $O(x^{5/6})$;
* the two-prime terms with a witness $n$ such that $r-1-n\le J$ for $r=p$ or $r=q$ number $O(J\,x^{5/6})$, uniformly in $J$.

(The version submitted on 23 December 2026, reference hqfz4c, used only Lemma S and gave $x^{6/7}$. Lemma A improves this to $x^{5/6}$.)

*Proof.* There are two cases, according to which prime $\varphi$ determines.

*(i) $\varphi(n)=q$, the larger prime.* Count pairs $(p,n)$ with $p<\sqrt x$ and $n\in N_p$; then $q$ is determined by $n$. By Lemma S on $[1,p)$, $|N_p|\le3p^{2/3}+2$, so the number is at most $\sum_{p<\sqrt x}(3p^{2/3}+2)\ll x^{5/6}/\log x$.

*(ii) $\varphi(n)=p$, the smaller prime.* Now $p$ is determined by $n$, and $n<p<q$, $n<p<x/q$. A term gives a pair $(n,q)$ with $q\mid n!+1$, and the pair gives back the term. Group the terms by the dyadic block $(Q,2Q]$ containing $q$.
* $Q<\sqrt x$: here $n<2Q$, so Lemma A with $M=2Q$ (where $\lambda\le3$) gives $\ll Q^{5/3}(\log Q)^{-2/3}$ per block. Summed: $\ll x^{5/6}(\log x)^{-2/3}$.
* $\sqrt x\le Q\le x^{2/3}$: here $n<x/Q$, so Lemma A with $M=x/Q$ gives $\ll xQ^{-1/3}(\log Q)^{-2/3}+x/Q+Q/\log Q$ per block. Summed: $\ll x^{5/6}(\log x)^{-2/3}$.
* $Q>x^{2/3}$: count from $n$. Each $n<x/Q$ gives at most $\log(n!+1)/\log Q\le\frac32n$ primes $q$, so a block contributes at most $\frac34(x/Q)^2$. Summed: $\ll x^{2/3}$.

The constants do not depend on $\varphi$. For the second consequence, apply the theorem to the $2(J+1)$ maps $n+1+j$, $0\le j\le J$, one for each prime. ∎

**The exponent 5/6 is a barrier for this method.** Case (i) is exactly $\sum_{p<\sqrt x}|N_p|$, the average of Stewart's bound over whole intervals, whose best known estimate is $Y^{5/3}/\log Y$ at $Y=\sqrt x$. In case (ii), Lemma A is used near $M\approx Q\approx\sqrt x$, where it is no better than that average. Going below $x^{5/6}$ would need an average bound $\sum_{p<Y}|N_p|\ll Y^{5/3-\delta}$, and correspondingly for $M$ slightly below $Q$.

**What it shows.** Every structured mechanism, Wilson's included, is provably $O(x^{5/6})$, while the model predicts about $\sqrt x/\log^2x$ for each. Together with the two remarks below, this splits the two-prime terms below $10^{14}$ ([region_shares.py](region_shares.py), on Rusakiewicz's list):

| witness of $u=pq$ | share at $10^{10}$ | at $10^{12}$ | at $10^{14}$ | proved bound |
|---|---|---|---|---|
| structured (fixed fraction of $p-1$ or $q-1$) | 57.7% | 57.0% | 57.3% | $O(x^{5/6})$ |
| small, $n\le p^{2/3}$ | 1.7% | 1.0% | 0.5% | $O(x^{1-\delta})$ for $n\le p^{\theta}$, $\theta<\frac23$ |
| near $p$, $p-1-n\le p^{1/2}$ | 0.5% | 0.2% | 0.1% | $O(x^{1-\delta})$ for $p-1-n\le p^\theta$, $\theta<\frac12$ |
| generic, in $(p^{2/3},\,p-p^{1/2})$ | 40.1% | 41.8% | 42.1% | $O(x/\log x)$ only |

The barrier at $x/\log x$ thus comes only from the generic middle range, where neither prime is determined by $n$, and from terms with $\Omega(u)\ge3$.

**Remark (small witnesses).** Let $n\le p^\theta$ with $p=P^-(u)$. For $p$ in a dyadic block $(P,2P]$, Lemma A with $M=(2P)^\theta$ bounds the pairs $(p,n)$ by $\ll P^{2/3+\theta}+P/\log P$. Each pair gives at most $n\le M$ primes $q$. Summing over $P<\sqrt x$, the two-prime terms with a witness $n\le P^-(u)^\theta$ number $O(x^{1/3+\theta}+x^{(1+\theta)/2})$, a power saving for every $\theta<2/3$. With Lemma S alone the range was $\theta<3/5$.

**Remark (witnesses near $p$).** Let $j=p-1-n\le p^\theta$, $j\ge1$. By Wilson's reflection, $n\in N_p$ if and only if $p\mid D_j=j!-(-1)^j$. For $p\in(P,2P]$ and $j\le J=(2P)^\theta$, the pairs $(p,j)$ number at most $\sum_{j\le J}\log(j!)/\log P\le J^2$. Each gives at most $n<2P$ primes $q$. Summing, these terms number $O(x^{1/2+\theta})$, a power saving for $\theta<1/2$.

**Remark (more prime factors).** Count the Wilson-type terms with exactly $s$ prime factors ($n=P^-(u)-1$, $\Omega(u)=s$) from the largest prime factor $q\in(Q,2Q]$:
* for $Q<x^{1/s}$, use Lemma A with $M=2Q$;
* for larger $Q$, use Lemma A with $M=(x/Q)^{1/(s-1)}$;
* for large $Q$, count from $n$.

In each case there are at most $n^{s-2}$ choices of the middle factors. This gives $O_s(x^{1-1/(3s)})$, which is $x^{5/6}$ for $s=2$ and $x^{8/9}$ for $s=3$. The exponent tends to 1 as $s$ grows. Without information on how $W_p=((p-1)!+1)/p$ factors, the divisor count $\binom{p}{v}\approx(x/p)/v!$ cannot be beaten, so these methods give no saving uniform in $s$.

## Under GRH: the average of Stewart's bound improves to $Y^{13/8}$

Both the $x/\log x$ barrier (through Rusakiewicz's constant) and the exponent $5/6$ of Theorem S come from the single estimate $G(Y)=\sum_{p<Y}|N_p|\ll Y^{5/3}$. Its source is Stewart's gap argument: a gap $h$ between consecutive solutions mod $q$ makes the smaller one a root of
$$F_h(X)=(X+1)(X+2)\cdots(X+h)-1,$$
and Stewart bounds the number of roots by the degree $h$. On average over $q$ the right number is $1$, because $F_h$ is irreducible.

**Lemma I (Schur).** For every $h\ge1$, $F_h$ is irreducible over $\mathbb Q$.

*Proof.* This is the classical fact that $\prod_{i=1}^h(X-a_i)-1$ is irreducible for distinct integers $a_i$. If $F_h=gk$ with $g,k\in\mathbb Z[X]$ monic of positive degree, then $g(-i)k(-i)=-1$, so $g(-i)=-k(-i)=\pm1$ for $i=1,\dots,h$. Then $g+k$ has degree $<h$ and $h$ roots, so $k=-g$. But then $F_h=-g^2$ would have a negative leading coefficient. ∎

(For $q\in(2\cdot10^4,4\cdot10^4]$ and $h\le14$, $\sum_q\rho_h(q)/\pi_Q$ lies between 0.98 and 1.05, where $\rho_h(q)$ is the number of roots of $F_h$ mod $q$.)

**Theorem G (conditional on GRH for Dedekind zeta functions).** $G(Y)\ll Y^{13/8}\log Y$.

*Proof.* Let $K_h=\mathbb Q[X]/(F_h)$, of degree $h$.
* *Size of the field.* Every root $\theta$ of $F_h$ has $|\theta|<h+2$; otherwise every factor $|\theta+i|\ge2$. Hence $\log d_{K_h}\le\log|\mathrm{disc}F_h|\le h^2\log(2h+4)$.
* *Roots mod $q$.* For $q$ not dividing $\mathrm{disc}F_h$, $\rho_h(q)$ is the number of degree-one prime ideals of $K_h$ above $q$. The prime ideal theorem under GRH (Lagarias–Odlyzko 1977) gives
$$\textstyle\sum_{q\in(Q,2Q]}\rho_h(q)=\pi_Q+O\big(\sqrt Q\,h^2\log(hQ)\big),$$
with an absolute constant. Prime ideals of degree $\ge2$ contribute $O(h\sqrt Q)$, and primes dividing the discriminant contribute $O(h^3\log h)$.
* *Gap argument.* For $q\in(Q,2Q]$, the consecutive solutions in $N_q$ at gap $h$ are distinct roots of $F_h$ mod $q$, and fewer than $2Q/H$ gaps exceed $H$. So $|N_q|\le1+\sum_{h<H}\rho_h(q)+2Q/H$. Summing over $q$:
$$\textstyle\sum_{q\in(Q,2Q]}|N_q|\le\pi_Q(1+H+2Q/H)+O(\sqrt Q\,H^3\log(HQ)).$$
* Take $H=\lceil Q^{3/8}\rceil$: the right side is $\ll Q^{13/8}\log Q$. Sum over dyadic blocks. ∎

Unconditionally, the needed uniformity in $h$ (up to $Q^{3/8}$, with fields of degree $h$) is far out of reach. Counting from $n$, as in Lemma A, loses a factor $\log Q$ in this range instead of gaining.

**Consequences under GRH.**
* *Rusakiewicz's constant.* His Remark 2.3.1 turns $G(Y)\ll Y^{1+\theta+o(1)}$ into $A(x)\le(c(\theta)+o(1))x/\log x$ with $c(\theta)=\sum_{s\ge2}I_s(1/(s+\theta))$. With $\theta=5/8$:
$$A(x)\le(0.558517\ldots+o(1))\,\frac{x}{\log x}\qquad\text{(GRH)},$$
against the unconditional $0.592551\ldots$ ([c_theta.py](c_theta.py), which reproduces his value term by term). The other values are $c(1/2)=0.454626$, and $c(\theta)\to0$ as $\theta\to0$.
* *Theorem S.* Run the gap argument on an interval $[1,M]$, $M<q$: it gives $\sum_{q\in(Q,2Q]}k_q(M)\ll Q^{7/8}M^{3/4}\log Q+Q^{9/8}M^{1/4}$ (with $H=Q^{1/8}M^{1/4}$). This beats Lemma A when $M>Q^{5/6}$.
  * In case (i) of the proof, $G(\sqrt x)\ll x^{13/16}\log x$.
  * In case (ii), the worst block is $Q=x^{6/11}$, where the two bounds meet at $x^{9/11}$.
  * So under GRH the structured two-prime terms number $O(x^{9/11}\log x)$, with $9/11\approx0.818<5/6$.

As far as we know this conditional estimate is not in the literature on $n!\bmod p$. The ingredients (Schur's irreducibility, effective Chebotarev) are standard.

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
