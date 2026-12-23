# Special indices: where the uniform model is exactly wrong (and why it does not matter)

**Mateo Cebrián Fraile** · 23 December 2026 · Observation with a partial proof. Not peer reviewed.

The random model ([RANDOM_MODEL.md](RANDOM_MODEL.md)) treats $n!\bmod p$ as uniform for every $n$ except $n=p-1$ (Wilson) and $n=\frac{p-1}2$ (Mordell). At fractional indices $n=j\frac{p-1}{m}$, however, $n!\bmod p$ is tied to Gauss and Jacobi sums. There it can be forced. [fractional_indices.py](fractional_indices.py) ([log](fractional_indices.log)) checks every prime $1000<p\le10^6$ and every $j/m$ with $m\le12$. The uniform model predicts at most $0.34$ hits per index:

* **$j/m=2/3$: 19 hits.** Every one of the 19 primes satisfies $4p=1+27s^2$, i.e. $r=1$ in $4p=r^2+27s^2$, and has $((p-1)/3)!\equiv1\pmod p$. By the reflection with $n=\frac{2(p-1)}3$ even, $((p-1)/3)!\equiv1$ is equivalent to $\frac{2(p-1)}3\in N_p$.
* **$1/6$ and $5/6$: 4 and 3 hits.** Three of these primes again have $4p=1+27s^2$, but with $((p-1)/3)!$ a *non-trivial* cube root of unity. The fourth, $p=4729$, has $r=58$ and is consistent with chance.
* **$3/8$ and $5/8$: one hit each**, both at $p=555097$. This is not investigated further.
* **$1/4$ and $3/4$: 0 hits.** This is a theorem.
* **$1/3$: 0 hits.** This is also a theorem, and so is the restriction of the $2/3$ hits to $r=1$ (lemma on third indices below).

**Lemma (quarter indices).** For a prime $p\equiv1\pmod4$, $p>5$, we have $((p-1)/4)!\not\equiv\pm1\pmod p$. Hence neither $\frac{p-1}4$ nor $\frac{3(p-1)}4$ lies in $N_p$.

*Proof.* Write $m=\frac{p-1}4$ and $p=a^2+b^2$ with $a\equiv1\pmod 4$.
* Gauss's congruence gives $\binom{2m}{m}\equiv2a\pmod p$. Together with $(2m)!^2\equiv-1$, this yields $(m!)^4\equiv-1/(4a^2)$.
* If $m!\equiv\pm1$, then $4a^2\equiv-1$. Since $a^2\equiv-b^2$, this gives $(2b)^2\equiv1$, so $2b\equiv\pm1\pmod p$. That is impossible, because $0<2b<2\sqrt p<p-1$.
* For $\frac{3(p-1)}4$: the reflection gives $(3m)!\,m!\equiv(-1)^{m+1}$. So $(3m)!\equiv-1$ would force $m!\equiv\pm1$. ∎

**Lemma (third indices).** Let $p\equiv1\pmod 3$ be prime, $m=\frac{p-1}3$, and write $4p=r^2+27s^2$ with $r\equiv1\pmod3$. Then:
1. $(m!)^3\equiv r^{-1}\pmod p$.
2. $\frac{p-1}3\notin N_p$ for every such $p$.
3. $\frac{2(p-1)}3\in N_p$ if and only if $m!\equiv1$. This forces $r=1$, i.e. $4p=1+27s^2$.
4. Conversely, if $r=1$ then $m!$ is a cube root of unity modulo $p$. So the multiplicative order of $m!$ divides 3 exactly when $4p=1+27s^2$.

*Proof.* $m$ is even, since $6\mid p-1$. The reflection (Lemma 2 of [NOTE.md](NOTE.md)) with $n=m$ gives $m!\,(2m)!\equiv(-1)^{m+1}=-1$. Gauss's congruence for $p\equiv1\pmod3$ [BEW] is $\binom{2m}{m}\equiv-r\pmod p$. Since $\binom{2m}m=(2m)!/(m!)^2\equiv-1/(m!)^3$, this is (1).
* (2): if $m!\equiv-1$ then $r\equiv-1\pmod p$. As $|r|<2\sqrt p<p-1$, this means $r=-1$, which is not $\equiv1\pmod 3$.
* (3): $(2m)!\equiv-1/m!$, so $(2m)!\equiv-1$ iff $m!\equiv1$. Then $r\equiv1\pmod p$, and as before $r=1$.
* (4): $r=1$ in (1). ∎

So the "forced" solutions at $\frac{2(p-1)}3$ live only on the primes $4p=1+27s^2$. There, $m!$ is one of the three cube roots of unity, and nothing elementary seems to decide which one. Heuristically each should occur with frequency $1/3$. [third_indices.c](third_indices.c) ([log](third_indices.log), [list](third_indices_r1.txt)) checks all 74,411 primes $p\equiv1\pmod3$, $13\le p\le2\cdot10^6$:
* identity (1) holds for every one;
* $m!\equiv-1$ never occurs;
* $m!\equiv1$ occurs 24 times, always with $r=1$;
* of the 66 primes with $r=1$, 24 have $m!\equiv1$ (36%) and 42 a non-trivial cube root of unity.

*The index $1/6$.* For $p\equiv1\pmod 6$ put $k=\frac{p-1}6$ and $h=((p-1)/2)!$. Pairing the odd numbers below $2k$ with the even numbers in $[p+1-2k,p-1]$ gives the duplication identity $((2k)!)^2\equiv(-1)^k4^k\,k!\,h$. Combined with (1) and $4^{3k}=2^{p-1}\equiv1$, it gives $(k!)^3\equiv(-1)^kr^{-2}h^{-3}$; both identities were checked for all 1123 primes $p\equiv1\pmod6$ below $2\cdot10^4$. So $k\in N_p$ forces $r^2\equiv h\equiv\pm1$ when $p\equiv3\pmod4$, and $r^4\equiv-1$ when $p\equiv1\pmod 4$. The first case allows $r=1$ and the sparse family $r^2+1=2p$. The second is a weaker restriction. The prime $p=4729$, $r=58$, is of the second kind: $58^4+1=2393\cdot4729$. So the index $1/6$ is constrained but not forced in the way the index $2/3$ is.

**Literature.** The $r=1$ primes match the special primes studied by Cosgrave and Dilcher [CD]. They call a prime $p\equiv1\pmod 3$ a *Jacobi prime* when the multiplicative order of $\frac{p-1}{3}!$ modulo $p$ is a power of 2, or 3 times a power of 2. They also study the orders of these Gauss factorials for $M=3,4,6$. Parts 1 and 4 of the lemma on third indices are known: part 1 is Jacobi's congruence in the form $((p-1)/3)!^3\equiv1/r$, and Cosgrave and Dilcher show that the level-0 Jacobi primes (order of $\frac{p-1}3!$ dividing 3) are exactly the primes $27X^2+27X+7$, i.e. $4p=1+27(2X+1)^2$ ([CD], Math. Comp. 2017; stated as Theorem 22(a) in K. Dilcher's seminar slides of 28 Sep 2018). Parts 2 and 3 are immediate from part 1. The quarter-index lemma is probably also known. Combined with Wilson's theorem, part 3 gives a family of terms in which both congruences are forced: see [JACOBI_FAMILY.md](JACOBI_FAMILY.md).

**Effect on #1073.** The forced solutions live on thin families of primes, with roughly $\sqrt y/\log y$ members up to $y$, and on $O(1)$ indices per prime. They change $\mathbb E|N_p|$ only on a set of primes of density zero. They change every count in [CONDITIONAL.md](CONDITIONAL.md) and [RANDOM_MODEL.md](RANDOM_MODEL.md) by $o(\sqrt x/\log^2x)$. They are, however, further *structured* ("free") solutions besides Wilson and Mordell, in the sense of Route 1. For a prime $p=(1+27s^2)/4$, the number $(\frac{2(p-1)}{3})!+1$ or $(\frac{p-1}{6})!+1$ has a known prime factor $p$. A second prime factor below $p^K$ for $\ge y^c$ such $p\le y$ would also disprove the conjecture. So these give a third family to which W(K, c) can be applied.

[CD] J. B. Cosgrave, K. Dilcher, *The multiplicative orders of certain Gauss factorials*, Int. J. Number Theory 7 (2011), 145–171; *II*, Funct. Approx. Comment. Math. 54 (2016), 73–93; *A role for generalized Fermat numbers*, Math. Comp. 86 (2017), 899–933.

[BEW] B. C. Berndt, R. J. Evans, K. S. Williams, *Gauss and Jacobi Sums*, Wiley, 1998.
