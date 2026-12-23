# Special indices: where the uniform model is exactly wrong (and why it does not matter)

**Mateo Cebrián Fraile** · 23 December 2026 · Observation with a partial proof. Not peer reviewed.

The random model ([RANDOM_MODEL.md](RANDOM_MODEL.md)) treats $n!\bmod p$ as uniform for every $n$ except $n=p-1$ (Wilson) and $n=\frac{p-1}2$ (Mordell). At fractional indices $n=j\frac{p-1}{m}$, however, $n!\bmod p$ is tied to Gauss and Jacobi sums. There it can be forced. [fractional_indices.py](fractional_indices.py) ([log](fractional_indices.log)) checks every prime $1000<p\le10^6$ and every $j/m$ with $m\le12$. The uniform model predicts at most $0.34$ hits per index:

* **$j/m=2/3$: 19 hits.** Every one of the 19 primes satisfies $4p=1+27s^2$, i.e. $r=1$ in $4p=r^2+27s^2$, and has $((p-1)/3)!\equiv1\pmod p$. By the reflection with $n=\frac{2(p-1)}3$ even, $((p-1)/3)!\equiv1$ is equivalent to $\frac{2(p-1)}3\in N_p$.
* **$1/6$ and $5/6$: 4 and 3 hits.** Three of these primes again have $4p=1+27s^2$, but with $((p-1)/3)!$ a *non-trivial* cube root of unity. The fourth, $p=4729$, has $r=58$ and is consistent with chance.
* **$3/8$ and $5/8$: one hit each**, both at $p=555097$. This is not investigated further.
* **$1/4$ and $3/4$: 0 hits.** This is a theorem.

**Lemma (quarter indices).** For a prime $p\equiv1\pmod4$, $p>5$, we have $((p-1)/4)!\not\equiv\pm1\pmod p$. Hence neither $\frac{p-1}4$ nor $\frac{3(p-1)}4$ lies in $N_p$.

*Proof.* Write $m=\frac{p-1}4$ and $p=a^2+b^2$ with $a\equiv1\pmod 4$.
* Gauss's congruence gives $\binom{2m}{m}\equiv2a\pmod p$. Together with $(2m)!^2\equiv-1$, this yields $(m!)^4\equiv-1/(4a^2)$.
* If $m!\equiv\pm1$, then $4a^2\equiv-1$. Since $a^2\equiv-b^2$, this gives $(2b)^2\equiv1$, so $2b\equiv\pm1\pmod p$. That is impossible, because $0<2b<2\sqrt p<p-1$.
* For $\frac{3(p-1)}4$: the reflection gives $(3m)!\,m!\equiv(-1)^{m+1}$. So $(3m)!\equiv-1$ would force $m!\equiv\pm1$. ∎

**Literature.** The $r=1$ primes match the special primes studied by Cosgrave and Dilcher. They call primes $p\equiv1\pmod 3$ **Jacobi primes** when the multiplicative order of $\frac{p-1}{3}!$ modulo $p$ is a power of 2 or 3 times a power of 2 A fundamental role is played by those primes $p\equiv 1\pmod{3}$ with the property that the order of $\frac{p-1}{3}!$ modulo $p$ is a power of 2 or 3 times a power of 2; we call them Jacobi primes.</cite>. They also treat the orders of these Gauss factorials for $M=3,4,6$ with particular emphasis on the cases $M=3$, $M=4$ and $M=6$</cite>. We did not check whether their theorems contain the precise statement "order 1 or 3 iff $4p=1+27s^2$", nor whether the quarter-index lemma above is already there. It may well be.

**Effect on #1073.** The forced solutions live on thin families of primes, with roughly $\sqrt y/\log y$ members up to $y$, and on $O(1)$ indices per prime. They change $\mathbb E|N_p|$ only on a set of primes of density zero. They change every count in [CONDITIONAL.md](CONDITIONAL.md) and [RANDOM_MODEL.md](RANDOM_MODEL.md) by $o(\sqrt x/\log^2x)$. They are, however, further *structured* ("free") solutions besides Wilson and Mordell, in the sense of Route 1. For a prime $p=(1+27s^2)/4$, the number $(\frac{2(p-1)}{3})!+1$ or $(\frac{p-1}{6})!+1$ has a known prime factor $p$. A second prime factor below $p^K$ for $\ge y^c$ such $p\le y$ would also disprove the conjecture. So these give a third family to which W(K, c) can be applied.

[CD] J. B. Cosgrave, K. Dilcher, *The multiplicative orders of certain Gauss factorials*, Int. J. Number Theory 7 (2011), 145–171; *II*, Funct. Approx. Comment. Math. 54 (2016), 73–93; *A role for generalized Fermat numbers*, Math. Comp. 86 (2017), 899–933.
