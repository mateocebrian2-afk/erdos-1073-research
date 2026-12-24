# Factorials modulo almost all primes: consequences of Lemma T

Lemma T ([UPPER_BOUND.md](UPPER_BOUND.md)) is a statement about $n!\bmod p$ in general, not only about $n!\equiv-1$. Because its bound does not depend on the residue $\lambda$ or on the position of the interval, it gives results for **almost all primes** on short intervals. These complement the results that hold for every prime: Stewart's $3N^{2/3}+2$ solutions, the trivial $\sqrt N$ distinct values, Klurman–Munsch's $\sqrt{3N/2}$ for $N\gg p^{1/4}$, Garaev–Hernández's $c\,(N\log(p/N))^{1/2}$ for $p^{1/2+\varepsilon}<N<p^{1-\varepsilon}$, and Grebennikov–Sagdeev–Semchankau–Vasilevskii's $(1+o(1))\sqrt p$ for $N>p^{7/8+\varepsilon}$. Klurman and Munsch (JTNB 29 (2017), §3) average over primes the number of roots of $t(t+1)\cdots(t+n-1)-1$, with the prime ideal theorem, to show that $n!$ misses many residues on average. **Priority:** Corollary 1, and Corollary 2 in an equivalent or stronger form (an exceptional-prime count $\ll N^4\log/(u^5\log Y)$ for windows with $\ge u$ hits), appear first in `proofs/factorial-average-residue-multiplicity-resultants.md` of [github.com/philip-how/number-theory-proofs](https://github.com/philip-how/number-theory-proofs) (19 December 2026). Our versions were found independently and later.

Notation: $F_h(X)=(X+1)\cdots(X+h)-1$, $R_{h,h'}=\mathrm{Res}(F_h(X),F_{h'}(X+h))$, so that $\log|R_{h,h'}|\le h(h'\log(2h+h'+2)+1)$ (Lemma T(1)). An *interval* is a set of consecutive integers in $[0,p-1]$, and $V_p(I)$ is the number of distinct residues $n!\bmod p$, $n\in I$.

**Corollary 1 (very short intervals: each value at most twice).** Let $\delta>0$. For all but $O(Q^{1-4\delta})$ primes $p\in(Q,2Q]$ the following holds. For every interval $I$ of length $N\le Q^{1/4-\delta}$ and every $\lambda\not\equiv0$, at most two $n\in I$ have $n!\equiv\lambda\pmod p$. In particular $V_p(I)\ge N/2$.

*Proof.* Call $p$ exceptional if it divides some $R_{h,h'}$ with $h+h'\le N_0-1$, where $N_0=\lfloor Q^{1/4-\delta}\rfloor$. Since $\sum_{p>Q}v_p(R)\le\log|R|/\log Q$, the number of exceptional $p\in(Q,2Q]$ is at most
$$\frac1{\log Q}\sum_{h+h'\le N_0}h\big(h'\log(2h+h'+2)+1\big)\ \le\ N_0^4\ \le\ Q^{1-4\delta}.$$
Let $p$ be non-exceptional. Suppose three elements $n_1<n_2<n_3$ of an interval of length $N\le N_0$ have equal factorials mod $p$. With $h=n_2-n_1$ and $h'=n_3-n_2$ we have $h+h'\le N-1$, and $n_1$ is a common root of $F_h$ and $F_{h'}(X+h)$ mod $p$, as in Lemma T. Then $p\mid R_{h,h'}$ (Lemma T(1) and the valuation step), a contradiction. ∎

"Twice" cannot be replaced by "once". Trivially $0!=1!$, so the value $1$ is always taken twice. Away from this, the method cannot give "once" either. Collisions $n!\equiv m!$ with $|n-m|\le N$ come from roots of $F_{|n-m|}$, which has about one root mod $p$ on average. So a typical prime has about $N$ such pairs, and some window of length $N$ contains one.

**Corollary 2 (longer intervals).** Let $\varepsilon>0$. For all but $O(Q^{1-\varepsilon}\log Q)$ primes $p\in(Q,2Q]$, every interval $I\subseteq[0,p-1]$ of length $N\in[Q^{1/4},2Q]$ satisfies
$$\max_{\lambda\not\equiv0}\#\{n\in I:\ n!\equiv\lambda\}\ \le\ N^{4/5}Q^{-1/5+\varepsilon},\qquad V_p(I)\ \ge\ (NQ)^{1/5}Q^{-\varepsilon}.$$

*Proof.* For $Q^{1/4}\le N\le2Q$, Theorem T gives $\sum_{Q<p\le2Q}\max_{\lambda,|I|\le N}\#\{\cdots\}\le c\,(NQ)^{4/5}$. By Markov's inequality, all but $O(Q^{1-\varepsilon})$ primes have this maximum at most $2^{-4/5}N^{4/5}Q^{-1/5+\varepsilon}$; the factor $2^{-4/5}$ only changes the implied constant. Apply this to the $O(\log Q)$ lengths $N=2^j\le2Q$. An interval of length $N$ lies in one of length at most $\min(2N,2Q)$, which we intersect with $[0,p-1]$, since $n!\equiv0$ for $n\ge p$. ∎

The multiplicity bound is better than Stewart's $N^{2/3}$ for every $N\le p$. The bound on distinct values is better than $\sqrt N$ for $N<Q^{2/3-5\varepsilon}$. In particular it improves the known bounds for almost all $p$ throughout $Q^{1/4}\le N\le Q^{2/3-4\varepsilon}$ (the exact limit is $N<Q^{2/3-10\varepsilon/3}$). For example, at $N=p^{1/2}$ it gives $p^{3/10-\varepsilon}$ distinct values, against $\asymp p^{1/4}$.

**Data** ([window_mult.c](window_mult.c), [window_mult.log](window_mult.log)). Here is the number of primes $p\in(Q,2Q]$ for which some window of length $N$ contains three equal factorials, with the proved upper bound from the proof of Corollary 1.

| $Q$ | primes | $N=8$ | $N=16$ | $N=32$ | $N=64$ |
|---|---|---|---|---|---|
| $2^{14}$ | 1612 | 2 (bound 37) | 10 (793) | 36 (15,904) | 116 (305,930) |
| $2^{16}$ | 5709 | 0 (32) | 2 (693) | 20 (13,916) | 122 (267,689) |

The proportion of exceptional primes falls as $Q$ grows, as Corollary 1 predicts. The heuristic count is about $\tfrac12N^2\sum_p1/p$ (for example 119 for $Q=2^{16}$, $N=64$, against 122 observed), so the proved bound is far from sharp. [UPPER_BOUND.md](UPPER_BOUND.md), "Limits of the method", explains where it loses.
