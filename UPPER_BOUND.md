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

Lemma S counts one prime at a time and gives $\pi_Q(3M^{2/3}+2)$. Lemma A is better when $M<\pi_Q$. Counting from $n$ gives $\sum_{n\le M}\log(n!+1)/\log Q\approx\lambda M^2/2$, and Lemma A is better than that when $\pi_Q^{2/3}<M$. So it wins in the range $Q^{2/3}\lesssim M\lesssim Q$. We have not found it in the literature. Klurman–Munsch (JTNB 2017, §3) do average over primes, but for a different quantity: they count the roots of $t(t+1)\cdots(t+n-1)-1$ modulo $p$, with the prime ideal theorem, to show that $n!$ misses many residues on average. The other results we saw (Stewart, Garaev–Luca–Shparlinski, Garaev–Hernández) concern one prime at a time. The argument is elementary, so it may well be known. It was checked against the complete sets $N_q$ for $Q=2^{17},\dots,2^{22}$ and $M=Q^{0.3},\dots,Q$ ([lemma_a_check.py](lemma_a_check.py)).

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

**The exponent 5/6 is a barrier for Lemmas S and A** (Theorem T below moves it to $4/5$). Case (i) is exactly $\sum_{p<\sqrt x}|N_p|$, the average of Stewart's bound over whole intervals, whose best known estimate is $Y^{5/3}/\log Y$ at $Y=\sqrt x$. In case (ii), Lemma A is used near $M\approx Q\approx\sqrt x$, where it is no better than that average. Going below $x^{5/6}$ would need an average bound $\sum_{p<Y}|N_p|\ll Y^{5/3-\delta}$, and correspondingly for $M$ slightly below $Q$.

**What it shows.** Every structured mechanism, Wilson's included, is provably $O(x^{5/6})$, while the model predicts about $\sqrt x/\log^2x$ for each. Together with the two remarks below, this splits the two-prime terms below $10^{14}$ ([region_shares.py](region_shares.py), on Rusakiewicz's list):

| witness of $u=pq$ | share at $10^{10}$ | at $10^{12}$ | at $10^{14}$ | proved bound |
|---|---|---|---|---|
| structured (fixed fraction of $p-1$ or $q-1$) | 57.7% | 57.0% | 57.3% | $O(x^{4/5}(\log x)^{1/5})$ (Theorem S′) |
| small, $n\le p^{2/3}$ | 1.7% | 1.0% | 0.5% | $O(x^{1-\delta})$ for $n\le p^{\theta}$, $\theta<\frac23$ |
| near $p$, $p-1-n\le p^{1/2}$ | 0.5% | 0.2% | 0.1% | $O(x^{1-\delta})$ for $p-1-n\le p^\theta$, $\theta<\frac12$ |
| generic, in $(p^{2/3},\,p-p^{1/2})$ | 40.1% | 41.8% | 42.1% | $O(x/\log x)$ only (constant $0.538$, Theorem T) |

The barrier at $x/\log x$ thus comes only from the generic middle range, where neither prime is determined by $n$, and from terms with $\Omega(u)\ge3$.

**Remark (small witnesses).** Let $n\le p^\theta$ with $p=P^-(u)$. For $p$ in a dyadic block $(P,2P]$, Lemma A with $M=(2P)^\theta$ bounds the pairs $(p,n)$ by $\ll P^{2/3+\theta}+P/\log P$. Each pair gives at most $n\le M$ primes $q$. Summing over $P<\sqrt x$, the two-prime terms with a witness $n\le P^-(u)^\theta$ number $O(x^{1/3+\theta}+x^{(1+\theta)/2})$, a power saving for every $\theta<2/3$. With Lemma S alone the range was $\theta<3/5$.

**Remark (witnesses near $p$).** Let $j=p-1-n\le p^\theta$, $j\ge1$. By Wilson's reflection, $n\in N_p$ if and only if $p\mid D_j=j!-(-1)^j$. For $p\in(P,2P]$ and $j\le J=(2P)^\theta$, the pairs $(p,j)$ number at most $\sum_{j\le J}\log(j!)/\log P\le J^2$. Each gives at most $n<2P$ primes $q$. Summing, these terms number $O(x^{1/2+\theta})$, a power saving for $\theta<1/2$.

**Remark (more prime factors).** Count the Wilson-type terms with exactly $s$ prime factors ($n=P^-(u)-1$, $\Omega(u)=s$) from the largest prime factor $q\in(Q,2Q]$:
* for $Q<x^{1/s}$, use Lemma A with $M=2Q$;
* for larger $Q$, use Lemma A with $M=(x/Q)^{1/(s-1)}$;
* for large $Q$, count from $n$.

In each case there are at most $n^{s-2}$ choices of the middle factors. This gives $O_s(x^{1-1/(3s)})$, which is $x^{5/6}$ for $s=2$ and $x^{8/9}$ for $s=3$. The exponent tends to 1 as $s$ grows. Without information on how $W_p=((p-1)!+1)/p$ factors, the divisor count $\binom{p}{v}\approx(x/p)/v!$ cannot be beaten, so these methods give no saving uniform in $s$.

## Triples of solutions: $\sum_{p<Y}|N_p|\ll Y^{8/5}$ unconditionally

Stewart's argument uses *pairs* of consecutive solutions. A pair at gap $h$ makes the smaller one a root of $F_h(X)=(X+1)\cdots(X+h)-1$, and for a single prime the bound $h$ on the number of roots cannot be improved. A *triple* of consecutive solutions is a common root of two such polynomials, so the prime must divide their resultant, which is a fixed nonzero integer. A fixed integer has few prime factors in $(Q,2Q]$, so on average over primes this is much stronger.

> **Priority.** The triple–resultant argument and its average bound (Lemma T, Theorem T) appear first in the AI-assisted note `proofs/factorial-residue-fibre-average.md` of [github.com/philip-how/number-theory-proofs](https://github.com/philip-how/number-theory-proofs) (17 December 2026), modulo every prime power. The constant $0.538$ appears in `proofs/factorial-composite-divisor-count.md` (21 December 2026). We found these independently on 23 December and learned of them on 24 December.

**Lemma T (23 December 2026).** For $h,h'\ge1$ let $R_{h,h'}=\mathrm{Res}\big(F_h(X),\,F_{h'}(X+h)\big)$.
1. $R_{h,h'}\ne0$, and $\log|R_{h,h'}|\le h\big(h'\log(2h+h'+2)+1\big)$.
2. Let $p$ be prime, $\lambda\not\equiv0\pmod p$, and $I\subseteq[0,p-1]$ a set of $M$ consecutive integers. Then for every $H\ge1$
$$\#\{n\in I:\ n!\equiv\lambda\pmod p\}\ \le\ 2+\frac{2M}{H+1}+\sum_{h,h'\le H}v_p(R_{h,h'}).$$

*Proof.*
* *$R_{h,h'}\ne0$.* $F_h$ is irreducible (Lemma I below), and so is its shift $F_{h'}(X+h)$. Two monic irreducible polynomials with a common root are equal. These two are not: for $h\ne h'$ the degrees differ, and $F_h(X+h)=F_h(X)$ is impossible for a non-constant polynomial.
* *Size.* $F_h$ is monic, so $R_{h,h'}=\prod_\theta F_{h'}(\theta+h)$ over the roots $\theta$ of $F_h$. Every root has $|\theta|<h+2$, since otherwise every factor $|\theta+i|\ge2$. Hence $|F_{h'}(\theta+h)|\le(2h+h'+2)^{h'}+1$, which gives the bound.
* *Common roots and valuations.* Let $f,g\in\mathbb Z[X]$ be monic. Over $\mathbb F_p$ the Sylvester matrix of $f,g$ has rank $\deg f+\deg g-\deg\gcd(\bar f,\bar g)$. By the Smith normal form over $\mathbb Z$, $p^{\deg\gcd(\bar f,\bar g)}$ divides its determinant $\mathrm{Res}(f,g)$. So $\bar f$ and $\bar g$ have at most $v_p(\mathrm{Res}(f,g))$ common roots in $\mathbb F_p$.
* *Triples.* Let $n_1<\dots<n_k$ be the solutions in $I$ and $g_i=n_{i+1}-n_i$. If $(g_i,g_{i+1})=(h,h')$, then
$$(n_i+1)\cdots(n_i+h)\equiv\frac{n_{i+1}!}{n_i!}\equiv1,\qquad(n_i+h+1)\cdots(n_i+h+h')\equiv\frac{n_{i+2}!}{n_{i+1}!}\equiv1,$$
so $n_i$ is a common root mod $p$ of $F_h(X)$ and $F_{h'}(X+h)$. Distinct $i$ give distinct residues. Hence at most $v_p(R_{h,h'})$ of the $k-2$ consecutive triples have gaps $(h,h')$.
* *Long gaps.* Since $\sum g_i\le M-1$, fewer than $M/(H+1)$ gaps exceed $H$. Each lies in at most two triples, and every other triple has both gaps $\le H$. ∎

**Theorem T.** For $Q\ge2$ and $1\le M\le2Q$,
$$\sum_{Q<p\le2Q}\ \max_{\lambda,\,I}\ \#\{n\in I:\ n!\equiv\lambda\pmod p\}\ \ll\ \frac{(MQ)^{4/5}}{(\log Q)^{4/5}}+\frac{Q}{\log Q},$$
where the maximum is over $\lambda\not\equiv0$ and sets $I$ of at most $M$ consecutive integers in $[0,p-1]$ (the bound of Lemma T(2) increases with $M$). In particular
$$G(Y)=\sum_{p<Y}|N_p|\ \ll\ Y^{8/5}(\log Y)^{-4/5},$$
against $Y^{5/3}/\log Y$ from Lemma S and $Y^{13/8}\log Y$ from GRH (Theorem G below).

*Proof.* The bound of Lemma T(2) does not depend on $\lambda$ or $I$. Sum it over $p\in(Q,2Q]$, using $\sum_pv_p(R)\log p\le\log|R|$:
$$\sum_{Q<p\le2Q}\max_{\lambda,I}(\cdots)\ \le\ 2\pi_Q+\frac{2M\pi_Q}{H+1}+\frac1{\log Q}\sum_{h,h'\le H}h\big(h'\log(2h+h'+2)+1\big).$$
The last sum is at most $\big(H(H+1)/2\big)^2\log(3H+2)+H^2(H+1)$. Take $H=\lceil(MQ/\log Q)^{1/5}\rceil$. Then $\log(3H+2)\ll\log Q$, because $MQ\le2Q^2$, and both main terms are $\ll(MQ)^{4/5}(\log Q)^{-4/5}$. For $G(Y)$ take $I=[0,p-1]$, with $M=2Q$, and sum over dyadic blocks. ∎

For a single prime the bound is useless, because $v_p(R_{h,h'})$ can be as large as $\log|R_{h,h'}|/\log p$. Lemma S stays the best individual bound. The gain comes from the fact that large valuations are rare among the primes of $(Q,2Q]$.

*Checks* ([triple_check.py](triple_check.py), [triple_aggregate.py](triple_aggregate.py), [triple_aggregate.log](triple_aggregate.log)):
* Exact resultants for all $h,h'\le9$: none vanishes, and all satisfy the size bound (for example $\log|R_{9,9}|=169.1$, against $281.8$).
* $\deg\gcd\le v_p(R_{h,h'})$ for every prime $p<3000$ and $h,h'\le9$: 75 cases with a common root, 64 of them with equality.
* On the complete $N_p$, $p<10^7$: the start of every consecutive triple is a common root (20,000 sampled), and the per-prime inequality holds with $H\le9$ for every prime.
* Consecutive triples with both gaps $\le20$ are almost absent from the data: 3 in all blocks $(Q,2Q]$ with $2^{10}\le Q\le2^{22}$, against proved bounds of $11{,}000$ to $24{,}000$ per block.

*Independent check (second session, 23 December 2026).* We re-derived every step of Lemma T, Theorem T and Lemma I without finding a gap:
* the Sylvester-rank/Smith-form step for the valuations;
* the irreducibility argument that gives $R_{h,h'}\ne0$, including $h=h'$;
* the root bound $|\theta|<h+2$ and the size bound;
* the count of long gaps ($<M/(H+1)$, each in at most two triples);
* the choice $H\asymp(MQ/\log Q)^{1/5}$.

The constant was recomputed by a different method: Gauss–Legendre quadrature at each level of the recursion, in [c_theta_check.py](c_theta_check.py) ([log](c_theta_check.log)). The terms $s\le5$ give $0.537956$ for $\theta=3/5$, against $0.537960$ with all terms; for $\theta=2/3$ and $5/8$ they give $0.592546$ and $0.558513$. The remaining step, from $G(Y)\ll Y^{1+\theta}$ to $c(\theta)$, is Rusakiewicz's Remark 2.3.1, with thresholds $Y_s=x^{1/(s+\theta)-o(1)}$. We checked that only the exponent of $G$ enters it.

**Consequences.**
* *Rusakiewicz's constant, unconditionally.* His Remark 2.3.1 needs only $G(Y)\le CY^{1+\theta}$. With $\theta=3/5$,
$$A(x)\ \le\ (0.537960\ldots+o(1))\,\frac{x}{\log x},$$
against $0.592551$ from Stewart's bound and $0.558517$ from GRH ([c_theta.py](c_theta.py); terms $0.470004$, $0.063784$, $0.004023$, $0.000146$). The semiprimes $pq$ now enter only for $p\ge x^{5/13}$ instead of $x^{3/8}$.
* *Almost all primes.* For all but $O(Q^{1-\varepsilon})$ primes $p\in(Q,2Q]$, every $\lambda\not\equiv0$ is taken by $n!$, $n<p$, at most $p^{3/5+\varepsilon}$ times. On short intervals more is true; see [FACTORIALS_MOD_P.md](FACTORIALS_MOD_P.md). For example, for all but $O(Q^{1-4\delta})$ primes $p\in(Q,2Q]$, no value is taken more than twice on any interval of length $\le Q^{1/4-\delta}$.
* *Structured witnesses (Theorem S′).* Use Theorem T in place of Lemmas S and A in the proof of Theorem S.
  * Case (i) is $G(\sqrt x)\ll x^{4/5}(\log x)^{-4/5}$.
  * In case (ii), the blocks $Q<\sqrt x$ give $\ll Q^{8/5}(\log Q)^{-4/5}$ each.
  * The blocks $\sqrt x\le Q\le x^{4/5}$ give $\ll x^{4/5}(\log x)^{-4/5}+Q/\log Q$ each, with $M=x/Q$.
  * The blocks $Q>x^{4/5}$ give at most $\frac34(x/Q)^2$ each, counting from $n$.

  So the $\varphi$-structured two-prime terms number $O(x^{4/5}(\log x)^{1/5})$, uniformly in $\varphi$, and those with $r-1-n\le J$ number $O(Jx^{4/5}(\log x)^{1/5})$. The exponent $4/5$ is half of $8/5$, as before.
* *Against Lemma A.* For $M<Q$, Theorem T beats Lemma A when $M>Q^{2/3}$. Lemma A stays better on shorter intervals, because it uses the size of $F_h(n)$ for small $n$. So the remark on small witnesses is unchanged.

**Limits of the method.** The loss is in the step $\sum_pv_p(R)\log p\le\log|R|$, which allows every resultant to have all its prime factors in $(Q,2Q]$. A typical integer has about $\log2/\log Q$ prime factors there.
* With $r\ge4$ consecutive solutions there are $H^{r-1}$ gap patterns, and one resultant still costs $\asymp H^2$ per pattern. The exponents get worse than $3/5$, so triples are the best case.
* More generally, if $\sum_{Q<p\le2Q}\sum_{h,h'\le H}(\text{common roots of }F_h,\,F_{h'}(X+h)\bmod p)\ll H^{a}Q^{o(1)}$, the same argument gives $G(Y)\ll Y^{1+\theta}$ with $\theta=(a-1)/(a+1)$. Lemma T gives $a=4$, so $\theta=3/5$.
* The truth looks like $a=2$. That sum counts the $n<p$ with $n!\equiv(n+h)!\equiv(n+h+h')!\pmod p$, and a random model predicts about $H^2\sum_{Q<p\le2Q}1/p$ of them ([window_triples.c](window_triples.c), [window_triples.log](window_triples.log)). With $H=64$ we found 316 against the predicted 309 for $Q=2^{12}$, 289 against 269 for $Q=2^{14}$, and 262 against 238 for $Q=2^{16}$. The proved bound is about $10^7$ in each case. The pairs behave the same way: $\sum_{h\le H}\rho_h(p)$ averages $64.0$, against the prediction $H=64$.
* The resultants themselves look like random integers. For $h,h'\le12$, primes below $2\cdot10^5$ account for 17.6% of $\log|R_{h,h'}|$ in total, and the share falls as $h,h'$ grow. So there is no hidden smooth factor to remove.
* With $a=2$ one would get $\theta=1/3$ and $A(x)\le(0.311180+o(1))\,x/\log x$. We see no way to prove any $a<4$: the primes where two fixed polynomials have a common root are the prime factors of one fixed integer, and neither GRH nor a sieve says more about them than its size.

**Proposition B (the exponent $3/5$ is a barrier for size arguments).** Theorem T uses only the *sizes* of fixed integers that the primes must divide. Every solution set $S_p=\{n<p:\ n!\equiv\lambda\pmod p\}$, $Q<p\le2Q$, satisfies the following size constraints. They are all the size constraints used anywhere in this work. Write $\tau_p(h,h')=\#\{x:\ x,\,x+h,\,x+h+h'\in S_p\}$ (all triples, consecutive or not) and $\pi_p(d)=\#\{x:\ x,\,x+d\in S_p\}$.
* (T) For every $h,h'$: $\sum_p\tau_p(h,h')\log p\le B(h,h'):=h\big(h'\log(2h+h'+2)+1\big)$. Each $x$ counted is a common root of $F_h$ and $F_{h'}(X+h)$ mod $p$, so $\tau_p\le v_p(R_{h,h'})$, and $\log|R_{h,h'}|\le B(h,h')$ (Lemma T).
* (S) For every $p$ and $d$: $\pi_p(d)\le d$, because each such $x$ is a root of $F_d$ mod $p$ (Stewart).
* (D) For every $p,h,h'$: $\tau_p(h,h')\le\min(h,h')$. This follows from (S), since $\tau_p(h,h')\le\min(\pi_p(h),\pi_p(h'))$.
* (A) For every integer $x\ge0$ and $h\ge1$ with $(x,h)\ne(0,1)$: $\#\{p:\ x,\,x+h\in S_p\}\le\log|F_h(x)|/\log Q$, because each such $p>Q$ divides $F_h(x)\ne0$. This is the input of Lemma A.
* (A′) For $\lambda=-1$ (the case of $G(Y)$) and every $x\ge1$: $\#\{p:\ x\in S_p\}\le\log(x!+1)/\log Q$. This is "counting from $n$".
* (W) For $\lambda=-1$ and every $j\ge1$: $\#\{p:\ p-1-j\in S_p\}\le\log|j!-(-1)^j|/\log Q$. By reflection, $p-1-j\in N_p$ if and only if $p\mid j!-(-1)^j$. This is the "witnesses near $p$" bound.

*Claim.* For all large $Q$ there are sets $S_p\subseteq[0,p-1]$ satisfying (T), (S), (D), (A), (A′) and (W), with
$$\sum_{Q<p\le2Q}|S_p|\ \ge\ (100^{-1/5}+o(1))\,\frac{Q^{8/5}}{(\log Q)^{4/5}}\qquad(100^{-1/5}=0.398).$$
So any argument that uses only these constraints gives at best $\sum_{p\sim Q}|N_p|\ll Q^{8/5}(\log Q)^{-4/5}$, which is Theorem T. This covers Lemma T applied to non-consecutive triples, Hölder-type combinations of triple counts, Stewart's bound used prime by prime, Lemma A, counting from $n$, and the witnesses near $p$.
* Configurations of $r\ge4$ solutions are covered only in a modelling sense. Sizes bound the relevant gcd of resultants only by the smaller resultant, which gives nothing beyond (T).

*Construction.* Let $H=\lceil(100Q^2/\log Q)^{1/5}\rceil$, $A=(H/2,H]\cap\mathbb Z$, $a=|A|\ge H/2$, $X=\lceil Q^{0.7}\rceil$ and $t=\lfloor(Q-X-H)/H\rfloor$. For each prime $p$ independently:
* take an offset $o_p$ uniform in $[X,X+H)$ and gaps $g_1,\dots,g_t$ i.i.d. uniform on $A$;
* put $S_p=\{o_p,\,o_p+g_1,\dots,o_p+g_1+\dots+g_t\}\subseteq[X,Q)$.

Then $\sum_p|S_p|=\pi_Q(t+1)=(1+o(1))\,Q^2/(H\log Q)$, which is the bound in the claim.

*Proof that all six constraints hold with probability $1-o(1)$.*
* *Renewal bounds.*
  * Let $u(z)$ be the probability that $z$ is a partial sum of an infinite i.i.d. sequence uniform on $A$. Then $u(z)\le1/a$ for every $z\ge1$. For $z\le H$, only $g=z$ can contribute, since no partial sum lies in $(0,H/2]$; so $u(z)=\frac1a[z\in A]$. For $z>H$, $u(z)=\frac1a\sum_{g\in A}u(z-g)$ is an average of earlier values.
  * By the strong Markov property at the elements of $S_p$, any $m$ given points lie in $S_p$ with probability at most $a^{-(m-1)}$.
  * Also $\Pr(x\in S_p)\le2/H$ for every $x$, because the uniform offset ranges over $H$ values and an interval of length $H$ contains at most two partial sums.
* *(T), expectation.* $\tau_p$ is translation invariant, and two elements of $S_p$ differ by more than $H/2$. So $\tau_p(h,h')=0$ unless $h,h'>H/2$. For such $h,h'$ we have $\mathbb E\,\tau_p(h,h')\le\mathbb E|S_p|\cdot a^{-2}\le4(t+1)/H^2$. Hence $\mathbb E\,C\le(1+o(1))\,4Q^2/H^3$, where $C=\sum_p\tau_p(h,h')\log p$. Also $B(h,h')\ge\frac{H^2}4\log H$, so $\mathbb E\,C\le B/2$ as soon as $H^5\log H\ge(32+o(1))Q^2$; the choice of $H$ gives $(40-o(1))Q^2$.
* *(T), concentration.* $C$ is a sum of independent terms $0\le X_p\le M:=(t+1)\log(2Q)$, with $\sum_p\operatorname{Var}X_p\le M\,\mathbb E\,C$. Bernstein's inequality with deviation $s=B/2$ gives $\Pr(C>B)\le\exp(-3B/16M)$, and $3B/16M\gg Q^{1/5}(\log Q)^{-3/5}$. A union bound over the fewer than $Q^2$ patterns with $h+h'<Q$ (the others have $\tau_p=0$) finishes this part.
* *(S).* For $d\le H/2$, $\pi_p(d)=0$, and for $d>t$, $\pi_p(d)\le|S_p|-1=t<d$. For $H/2<d\le t$, bound the factorial moments of $\pi_p(d)$:
  * A $k$-set of left endpoints splits into $r$ maximal chains $x,x+d,x+2d,\dots$, so it requires $k+r$ points.
  * There are at most $\binom Qr\binom{k-1}{r-1}\le\binom Qr2^k$ such sets.
  * Each term satisfies $\binom Qra^{-r}\le(eQ/(ra))^r$, and $(eQ/(ra))^r$ increases for $r\le Q/a$. Since $k\le t+1$ and $(t+1)a\le Q(H+1)/(2H)<Q$, every term with $r\le k$ is at most $(eQ/(ka))^k$. Hence
  $$\mathbb E\binom{\pi_p(d)}k\le\sum_{r\le k}\binom Qr2^ka^{-(k+r-1)}\le a\,k\Big(\frac{2eQ}{a^2k}\Big)^k\le a\,k\Big(\frac{16eQ}{H^3}\Big)^k\quad(k>H/2).$$
  * With $k=d+1$, $\Pr(\pi_p(d)>d)\le a(d+1)(16eQ/H^3)^{d+1}=\exp(-\Omega(H\log Q))$, which survives a union bound over $p$ and $d$.
* *(D)* follows from (S).
* *(A).* Both $x,x+h\in S_p$ requires $x\ge X$ and $h>H/2$. The events are independent over $p$, and $\Pr(x,x+h\in S_p)\le\frac2H\cdot\frac1a$. So the count has mean $\mu\le4\pi_Q/H^2\ll Q^{1/5}(\log Q)^{-3/5}$. The budget is $\kappa\ge(h\log x-\log2)/\log Q\ge0.7h-o(1)\ge0.3H$. By Chernoff, $\Pr(\text{count}\ge\kappa)\le(e\mu/\kappa)^{\kappa}=\exp(-\Omega(H\log Q))$. Take a union bound over $x,h<Q$.
* *(A′).* $x\in S_p$ requires $x\ge X$. The mean is $\mu\le2\pi_Q/H\ll Q^{3/5}(\log Q)^{-4/5}$, while the budget is at least $\log(x!)/\log Q\ge0.6x\ge0.6Q^{0.7}$. Chernoff and a union bound over $x<Q$ finish this part.
* *(W).* The gaps have mean $(3/4+o(1))H$, so by Hoeffding's inequality $\max S_p\le0.76\,Q$ for all $p$ with probability $1-o(1)$. Then $p-1-j\in S_p$ forces $j\ge0.2\,Q$, and the budget is at least $\log(j!/2)/\log Q>0.2\,Q>\pi_Q$, which bounds every count. ∎

*Numerical instance* ([barrier_random.c](barrier_random.c), [log](barrier_random.log)), on every prime of the block:

| | $Q=10^5$ | $Q=10^6$ | $Q=10^7$ |
|---|---|---|---|
| $H$ | 155 | 374 | 909 |
| primes | 8392 | 70,435 | 606,028 |
| (T), max $C/B$ | 0.31 ($h,h'\le8H$) | 0.34 ($h,h'\le2H$) | 0.36 ($h,h'\le H$, consecutive triples only) |
| (S), max $\pi_p(d)/d$, every $d$ | 0.27 | 0.20 | 0.11 |
| (A), max ratio | 0.12 ($h\le4H$, all $x$) | 0.07 ($h\le H$, all $x$) | 0.04 ($h\le H$, the 3 lowest $x$-blocks) |
| (A′), max ratio, all $x$ | 0.06 | 0.04 | 0.03 |
| (W), max ratio, all $j$ | $1.0\cdot10^{-3}$ ($\max S_p=0.78Q$) | $2.8\cdot10^{-4}$ ($\max S_p=0.77Q$) | not checked |
| $\sum_p|S_p|/(Q^{8/5}(\log Q)^{-4/5})$ | 0.37 | 0.38 | 0.39 |

*Scope.*
* The budget in (T) is the upper bound $B(h,h')$ of Lemma T(1), which is what the method knows. The true sizes are of the same order: $\log|R_{h,h'}|/B(h,h')$ lies between $0.58$ and $0.72$ for $h,h'\le32$. With the true sizes, the claim would still hold with a smaller constant if this ratio stays bounded below for $h,h'\asymp Q^{2/5}$, but we have no proof of that.
* The claim concerns full intervals, that is $M\asymp Q$ in Theorem T. The shorter intervals used in Theorem S′ are not addressed.
* The sets are not symmetric under $n\mapsto p-1-n$, and they do not contain the Wilson element $p-1$. So arguments that use the reflection of $N_p$ are not covered. We checked that the reflection changes only the constant in Lemma T.
* History: the first version of this proposition used only consecutive triples and a deterministic gap sequence. The second version did not respect (A) and (A′). Both were found by the adversarial review ([REVIEW.md](REVIEW.md)).

So an improvement must use some arithmetic fact beyond sizes: about *which* primes divide the resultants, or about how the roots of $F_h$ are distributed modulo primes. The ones we know of all fail:
* *GRH* says nothing about the prime factors of one fixed integer, such as $R_{h,h'}$. Applied to pairs it gives Theorem G, which is weaker.
* *Effective Chebotarev without GRH* controls the roots of $F_h$ modulo primes only for $h\ll(\log Q)^{1/5}$, because $\log d_{K_h}\asymp h^2\log h$.
* *Equidistribution of roots of polynomials modulo primes* is known only in degree 2 (Duke–Friedlander–Iwaniec, Tóth).
* *Lattice reduction* (writing the common root as $a/b$ with $|a|,|b|\le\sqrt p$, or using higher-degree relations with small coefficients) saves only powers of $\log Q$.
* *More points*: non-consecutive triples, with or without Hölder's inequality, give no constraint beyond (T), so Proposition B covers them. Configurations of $r\ge4$ solutions give nothing more in the size-only model. The reflected set $S_p\cup(p-1-S_p)$ is not covered by Proposition B, but in Lemma T it changes only the constant.
* *Stewart's bound* $3p^{2/3}$ for a single prime has not been improved, as far as we know.

**What would suffice.** Each line is a hypothesis about factorials modulo primes, with the exponent it gives through the same argument.

| hypothesis, uniform for $Q<p\le2Q$ | $\theta$ | constant $c(\theta)$ |
|---|---|---|
| none (Theorem T) | $3/5$ | $0.537960$ |
| $\sum_p\rho_h(p)\ll\pi_Qh^{\varepsilon}$ for $h\le Q^{1/2}$ (roots of $F_h$; GRH gives it only for $h\le Q^{1/4-\varepsilon}$) | $1/2$ | $0.454626$ |
| triples random: common roots of $F_h,F_{h'}(X+h)$ total $\ll H^2Q^{o(1)}$ | $1/3$ | $0.311180$ |
| $r$ consecutive solutions random: $\ll H^{r-1}\pi_QQ^{2-r+o(1)}$ | $1/r$ | $\to0$ |

The data support all of them ([window_triples.log](window_triples.log)). Only the last, for every $r$, would reach $o(x/\log x)$, and none would reach the true order $\sqrt x/(\log x)^2$ of the random model.

The generic two-prime terms keep the order $x/\log x$. Only the constant improves.

## Under GRH: the average of Stewart's bound improves to $Y^{13/8}$

> **Superseded by Theorem T.** The unconditional bound $Y^{8/5}$ above is better than this conditional $Y^{13/8}$, and so are its consequences ($0.537960$ against $0.558517$; $x^{4/5}$ against $x^{9/11}$). The section is kept because Lemma I is used in Lemma T.

Both the $x/\log x$ barrier (through Rusakiewicz's constant) and the exponent $5/6$ of Theorem S come from the single estimate $G(Y)=\sum_{p<Y}|N_p|\ll Y^{5/3}$. Its source is Stewart's gap argument: a gap $h$ between consecutive solutions mod $q$ makes the smaller one a root of
$$F_h(X)=(X+1)(X+2)\cdots(X+h)-1,$$
and Stewart bounds the number of roots by the degree $h$. On average over $q$ the right number is $1$, because $F_h$ is irreducible.

**Lemma I (Schur).** For every $h\ge1$, $F_h$ is irreducible over $\mathbb Q$. (Klurman and Munsch use the same polynomials and the same irreducibility, with an effective prime ideal theorem, to average their roots over primes, unconditionally and under GRH. The averaging idea of Theorem G below is theirs in this sense.)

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

The point of the proposition is the shape of the missing input. It is enough to show that $g(p)\le p^{\theta}$ outside a sparse set of primes, rather than to control the average $G(Y)$. Stewart's bound does not give this. Markov's inequality applied to $G(Y)\le3Y^{5/3}$ bounds the exceptional set by $3Y^{5/3-\theta}$, which is $o(Y/\log Y)$ only when $\theta>2/3$. Theorem T gives it for every $\theta>3/5$, although its average bound already suffices for Remark 2.3.1. The model predicts $g(p)\le3$ for about 84% of primes, and $g(p)\le\log p$ outside a set of density zero.

[Ru26] J. Rusakiewicz, github.com/AshSparkSoftware/erdos-1073, `proof.md` (21 Dec 2026).

[St04] C. L. Stewart, *On the greatest and least prime factors of n!+1, II*, Publ. Math. Debrecen 65 (2004), 461–480.
