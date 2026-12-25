# Erdős #1073 reduces to semiprimes

25 December 2026 · Partial results for independent review

Let $\mathcal A$ consist of the composite integers dividing at least one $n!+1$ for $n\ge1$. Write $\mathcal B$ for its semiprimes **including prime squares**. Let $A(x),B(x)$ count the respective sets below $x$, without multiplicity. All logarithms are natural. We obtain two different reductions.

1. **At every power scale**, the two sets have the same upper growth exponent. In particular the question $A(x)\le x^{o(1)}$ is equivalent to $B(x)\le x^{o(1)}$.
2. **At the scale of the known upper bound**, we prove
$$
0\le A(x)-B(x)\ll \frac{x(\log\log x)^2}{(\log x)^3},\qquad
\limsup_{x\to\infty}\frac{A(x)\log x}{x}\le \log(8/5)=0.4700036292\ldots .
$$

The second estimate removes all the terms of order $x/\log x$ with at least three prime factors from the earlier $0.537960\ldots$ calculation in [Theorem T](UPPER_BOUND.md). It gives no asymptotic equivalence at the predicted scale $\sqrt x/\log^2 x$. Neither result decides the question.

## 1. An exact reduction via weighted triangles

For $\sigma>0$ denote the sums of $u^{-\sigma}$ over the two sets below $x$ by $A_\sigma(x), B_\sigma(x)$. Put $b=B_\sigma(x)$. Then
$$
 b\le A_\sigma(x)\le
 \big(1+(2b)^{3/2}\big)
 \exp\!\left(\frac{b}{1-4^{-\sigma}}\right)-1. \tag{1}
$$

In fact only closure under taking composite divisors is needed. With rows and columns indexed by primes below $x$, take the real symmetric matrix
$$
 K_{pq}=\mathbf 1_{pq\in\mathcal B,\ pq<x}(pq)^{-\sigma/2}.
$$
For each $pqr\in\mathcal A$ below $x$, all three pairs belong to $\mathcal B$. The term $K_{pq}K_{qr}K_{rp}$ is exactly $(pqr)^{-\sigma}$, also when indices coincide. Counting once in the order $p\le q\le r$ and then dropping the order and product cutoff bounds the total weight of such triples by
$$
 \operatorname{tr}(K^3)\le \sum_i|\lambda_i(K)|^3
 \le \left(\operatorname{tr}(K^2)\right)^{3/2}
 \le (2b)^{3/2}.
$$
The last inequality counts each distinct-prime pair twice and each diagonal once.

Order the prime factors of $u$ with repetitions. For even $\Omega(u)$ group them into pairs. For odd $\Omega(u)\ge3$ first take a triple, then group the rest into pairs. Every group is itself an admissible divisor. This representation recovers $u$ by multiplication, so allowing any multiset of pairs after an optional triple can only overcount. The multiset generating product satisfies
$$
 \prod_{v\in\mathcal B,\ v<x}(1-v^{-\sigma})^{-1}
 \le \exp\!\left(b/(1-4^{-\sigma})\right)
$$
by $-\log(1-t)\le t/(1-t)$ and $v\ge4$. Removing the empty product proves (1).

Consequently the two positive Dirichlet series converge for exactly the same real $\sigma>0$, even at a positive endpoint. For either counting function $F$, convergence implies $F(x)\ll_\sigma x^\sigma$, while $F(x)\ll x^\tau$ implies convergence for $\sigma>\tau$ by dyadic summation. Thus
$$
 \limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x}
 =\limsup_{x\to\infty}\frac{\log(1+B(x))}{\log x}. \tag{2}
$$
In particular a polynomial lower bound along a subsequence for the full set would force one for semiprimes, possibly on different scales and with an arbitrarily small loss in exponent. The converse follows by inclusion. This argument makes no assertion that distinct-prime pairs alone suffice.

## 2. A bound on any selected set of factorial indices

For $1\le n\le N$ and a dyadic prime range $[Q,2Q)$, $Q\ge N/2$, let $a_Q(n)$ count the **distinct** primes in that range dividing $n!+1$. Every such prime exceeds $n$, hence $a_Q(n)\le n$ by $n!+1\le(n+1)^n$.

**Lemma.** For any $R\ge1$ selected indices $S\subseteq[1,N]$,
$$
 I=\sum_{n\in S}a_Q(n)\ll N^{1/3}(R Q)^{2/3}. \tag{3}
$$

For $n<m$ a prime shared by the two rows divides
$$
 D_{n,m}=\prod_{j=n+1}^m j-1.
$$
This integer is positive, since $n\ge1$. Each shared prime exceeds $m$, and $D_{n,m}<m^{m-n}$. Thus there are at most $m-n$ shared primes.

Order $S$ and split it into consecutive blocks of $L$ **selected** indices, with a possibly shorter last block. Charge one incidence per prime present in each block. For a prime occurring $k\ge1$ times there, the remaining $k-1$ incidences cost at most $\binom{k}{2}$ pairs. In a block of span $\Delta$ the pair cost is at most $\binom L2\Delta$. The spans sum to at most $N$, so
$$
 I\le \lceil R/L\rceil Q + N\binom L2. \tag{4}
$$
Take $T=(RQ/N)^{1/3}$. If $T<1$ use $I\le RQ$, and if $T>R$ use $I\le NR$. Otherwise $L=\lfloor T\rfloor$ in (4) proves (3). Here dyadic endpoints are integer powers of two.

Taking $S$ to consist of the $r$ largest entries gives the decreasing rearrangement bound $a_Q^*(r)\ll N^{1/3}Q^{2/3} r^{-1/3}$. Cubing and summing yields
$$
 \sum_{n\le N}a_Q(n)^3\ll N Q^2\log(2N). \tag{5}
$$
The freedom to select scattered indices is needed for this step.

## 3. Three prime factors with a large ratio

Let $P\le Q\le R$ now be dyadic endpoints, $V=PQR$. Count triples of primes in the three ranges whose product divides a common $n!+1$. Repeated primes are allowed. The witness satisfies $n<2P=N$. Even ignoring the extra divisibility required for repetitions, Hölder's inequality and (5) give
$$
 \#\{\text{triples}\}\le\sum_{n\le N} a_P(n)a_Q(n)a_R(n)
 \ll P V^{2/3}\log(2P)
 \ll V (P/R)^{1/3}\log(2P). \tag{6}
$$
The last step uses $P\le Q$. Multiple witnesses can only increase the upper bound.

Let $L=\log x$, $\ell=\log L$. For $u<x$ with $\Omega(u)\ge3$, choose its least and greatest prime factors and one more factor from the remaining multiset. If the ratio of the extremes exceeds $L^{24}$, their boxes satisfy $R/P>L^{24}/2$. Each triple has at most $x/V$ multiples below $x$. Applying (6) to all $O(L^3)$ boxes gives a total
$$
 \ll x L^{3+1-24/3}=x/L^4. \tag{7}
$$
This argument works uniformly in $\Omega(u)$. More generally a ratio exceeding $D\ge1$ gives $O(x L^4 D^{-1/3})$.

## 4. Three or more comparable prime factors

We can discard $u\le x/L^4$. We can also discard $\Omega(u)>20\ell$ at cost $O(x/L^4)$, since for $z=3/2$,
$$
 \sum_{u\le x} z^{\Omega(u)}\le x\prod_{p\le x}(1-z/p)^{-1}\ll x L^z
$$
by Mertens' estimate for the reciprocal primes, and $z-20\log z<-4$.

Suppose $3\le s=\Omega(u)\le20\ell$ and the ratio of the extreme primes is at most $L^{24}$. Comparing every factor to $u^{1/s}$ puts all of them in
$$
 J_s=[x^{1/s} L^{-28},\ x^{1/s} L^{24}].
$$
Uniformly, $\log \inf J_s\ge L/(2s)$ for sufficiently large $x$. The interval is covered by $O(\ell)$ dyadic intervals, each with reciprocal prime mass $O(s/L)$ by $\pi(t)\ll t/\log t$. Hence $\sum_{p\in J_s}1/p\le C s\ell/L$.

Choose $s-1$ primes freely in $J_s$, with product $d$. When the last prime is feasible, $x/d\ge\inf J_s$, so there are at most $O(sx/(d L))$ choices. This bounds the count for a given $s$ by
$$
 \ll \frac{x}{L}\,s\left(\frac{C s\ell}{L}\right)^{s-1}.
$$
The ratio of successive majorants is $O(\ell^2/L)$ throughout the range, so their sum is bounded by a constant times the first term. Combining with (7) proves
$$
 A(x)-B(x)\ll x\ell^2/L^3. \tag{8}
$$

## 5. The resulting constant

Write $g(p)=\#\{1\le n<p:p\mid n!+1\}$. We use the known estimate
$\sum_{p\le y}g(p)\ll y^{8/5}$ from the [factorial fibre note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-residue-fibre-average.md), also proved in [Theorem T](UPPER_BOUND.md). For completeness, §6 recalls an argument for the exponent.

Set $Z=x^{5/13}/L$. Semiprimes $pq$ with $p\le q$ and $p\le Z$ contribute at most
$$
 \sum_{p\le Z} p g(p)\ll Z^{13/5}=x/L^{13/5},
$$
since each possible witness $n<p$ has at most $n$ distinct prime divisors of $n!+1$. For the rest discard the factorial condition. The prime number theorem uniformly for $x/p\ge\sqrt x$, followed by partial summation over primes, gives
$$
 \sum_{Z<p\le\sqrt x}\pi(x/p)
 \le (1+o(1))\frac{x}{L}
 \int_{5/13}^{1/2}\frac{dt}{t(1-t)}
 = (\log(8/5)+o(1))\frac{x}{L}.
$$
Indeed $t=\log p/L$, the lower endpoint differs from $5/13$ by $\ell/L$, and the reciprocal prime measure converges to $dt/t$ on this compact range. Together with (8) this proves the claimed limsup. The part still capable of contributing at this scale is $pq$ with $Z<p<q$ and $pq<x$ (squares cost at most $\sqrt x$).

## 6. Background estimate for the small prime

Here is a short version of the earlier resultant argument. Put $F_h(X)=\prod_{i=1}^h(X+i)-1$ and $R_{h,k}=\operatorname{Res}(F_h(X),F_k(X+h))$. The resultant is nonzero. Indeed a shared complex root would give $z=X+h$ with both
$$
 z(z-1)\cdots(z-h+1)=1,\qquad (z+1)\cdots(z+k)=1.
$$
For $h=1$ or $k=1$ this is impossible directly. For $h,k\ge2$, comparing moduli forces $-1<\Re z<0$. If $h=2$, the two roots of $z(z-1)=1$ are conjugate over the rationals and one is positive, impossible for a shared root. If $k=2$, one conjugate is below $-2$, also impossible. For $h,k\ge3$, $|z|<1/(h-1)!$ and $|z+1|<1/(k-1)!$, contradicting the triangle inequality.

All roots of $F_h$ have modulus below $h+2$, so the product formula gives $\log |R_{h,k}|\ll hk\log(2h+2k)$. For any prime $p$, the number of distinct common roots modulo $p$ is bounded by $v_p(R_{h,k})$. Indeed the corresponding evaluation vectors on polynomials of degree below $h+k$ are independent by Vandermonde and annihilate the image of the Sylvester map modulo $p$. Each dimension of rank deficiency contributes at least one factor $p$ to its determinant by integer row reduction modulo $p$.

For $\sqrt y<p\le y$, order the $g(p)$ indices. There are at most $y/H$ gaps longer than $H$, each spoiling at most two consecutive triples. Every remaining triple with gaps $h,k\le H$ gives a distinct starting root modulo $p$ for that gap pair by dividing successive factorials. Since $\log p>\tfrac12\log y$, summing the valuation bound gives
$$
 \sum_{\sqrt y<p\le y}g(p)\ll y(1+y/H)+
 \frac{1}{\log y}\sum_{h,k\le H}\log|R_{h,k}|\ll y^{8/5}
$$
with $H=\lfloor y^{2/5}\rfloor$. Smaller primes contribute $O(y)$ trivially.

## Sources and checks

The comparison uses [prior work](PRIOR_WORK.md), especially the [earlier upper bound for composite divisors](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-composite-divisor-count.md) and the earlier prime-averaged estimate credited above. The new steps here are the weighted reduction and the selected-row argument. No priority claim is made.

Run `python3 three_factors.py` with assertions enabled to reproduce [the checks](three_factors.log). They test the intermediate inequalities with exact rational arithmetic at $\sigma=2$ and exhaust the selected sets for $N=12$ in four prime ranges. For $x=10^6$ the split by $\Omega=2,3,4$ is $113,16,2$, including the repeated triple $174511=47^2\cdot79$. The proofs above are independent of the computations.

Developed with OpenAI GPT-6 (Codex). Pending independent review.
