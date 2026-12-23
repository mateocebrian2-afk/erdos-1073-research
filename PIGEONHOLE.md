# Where the negative answer would come from: an incidence criterion

For $N<Q$ define the incidence count
$$I(N,Q)=\#\{(n,q):\ 1\le n\le N,\ q\le Q \text{ prime},\ q\mid n!+1\}.$$
Every such $q$ exceeds $n$. Wilson's theorem alone gives $I(N,Q)\ge\pi(N+1)$.

**Proposition.** Suppose that for some fixed $K>1$ and $\delta>0$ we have $I(N,N^K)\ge N+N^{2/3+\delta}$ for infinitely many $N$. Then $A(N^{2K}+1)\gg N^{\delta}$ for those $N$, so $A(x)\ge x^{\delta/(2K)+o(1)}$ infinitely often. In that case **the answer to Erdős's question is no.**

In particular, it is enough that $n!+1$ has, on average over $n\le N$, at least $1+\delta$ distinct prime factors below $N^{K}$.

*Proof.* For $n\le N$ let $k_n$ be the number of primes $q\le Q=N^K$ dividing $n!+1$, so $\sum_n k_n=I$. If $k_n\ge2$, let $q_1<\dots<q_{k_n}$ be these primes. Then $q_1q_j$ for $2\le j\le k_n$ are $k_n-1$ distinct composite numbers below $Q^2$. Each divides $n!+1$, so each is counted by $A(Q^2+1)$. Altogether this produces at least $\sum_n(k_n-1)_+\ge I-N$ pairs $(n,u)$. A fixed $u=qq'$ with $q<q'$ occurs for at most $\#\{n\le N: q\mid n!+1\}\le cN^{2/3}$ values of $n$, by Stewart's lemma. Hence $A(Q^2+1)\ge (I-N)/(cN^{2/3})$. ∎

**What is known and what is needed.**
* Unconditionally, only $I(N,Q)\ge\pi(N+1)\sim N/\log N$ is available. We need a factor of $\log N$ more.
* The strongest results on small prime factors of $n!+1$ come from comparing the size of $\prod_n(n!+1)$ with $p$-adic valuations, together with the reflection $n!(q-1-n)!\equiv(-1)^{n+1}$. These are Erdős–Stewart, Stewart and Lai, the last giving $p(n!+1)<1.293\,n$ infinitely often. They give *upper* bounds on how much small primes contribute, and *existence* of individual large or small prime factors. They do not give a lower bound on the *number* of incidences of the required order $N$. Lai notes that the methods cannot even give a positive density of $n$ with $p(n!+1)<cn$.
* The random model of §3–4 of the note predicts
$$I(N,N^K)\approx \tfrac94\pi(N)+\tfrac14\big(\pi(2N)-\pi(N)\big)+N\log K .$$
For primes $q>N+1$ only the generic solutions of $n!\equiv-1\pmod q$, about one per $q$, can fall in $[1,N]$; the Wilson and Mordell solutions lie above $N$. So the hypothesis should hold for every $K>e$, and in practice already at $K=2$ for moderate $N$.

**Numerical check** ([incidences.c](incidences.c), [pigeonhole_check.py](pigeonhole_check.py), [log](pigeonhole_check.log)). All incidences were computed for $N=1000$, $Q=10^9$ and for $N=2\cdot10^4$, $Q=2\cdot10^7$. The incidence program agrees with the main enumeration on every pair with $q\le10^6$, apart from the two pairs (2,3) and (3,7), which cannot occur in a composite and are skipped there.

| $N$ | $K$ | $I(N,N^K)/N$ | model$/N$ | $n$ with $\ge2$ primes | composites $qq'$ produced |
|---|---|---|---|---|---|
| 1000 | 1.5 | 0.777 | 0.817 | 165 | 270 |
| 1000 | 2 | 1.042 | 1.105 | 274 | 509 |
| 1000 | 2.5 | 1.288 | 1.328 | 365 | 818 |
| 1000 | 3 | 1.477 | 1.510 | 441 | 1076 |
| 3000 | 2 | 1.037 | 1.046 | 821 | 1595 |
| 20000 | 1.5 | 0.687 | 0.684 | 3004 | 4678 |

**Conclusion.** One direction of the problem has been reduced to a single statement: *the numbers $n!+1$, $n\le N$, have on average more than one prime factor below a fixed power of $N$.* Equivalently, the generic solutions of $n!\equiv-1\pmod q$ for primes $q$ up to $N^K$ fall into $[1,N]$ about as often as the random model predicts. Any lower bound of the form $I(N,N^K)\ge(1+\delta)N$ disproves Erdős's conjecture. This appears to be the most promising target. It is a statement about the prime factors of a very sparse sequence, where current sieve methods give no lower bounds, so it is likely hard. **Why it is hard: level of distribution above 1.** The primes $q\le N+1$ contribute only about $\tfrac94\pi(N)=o(N)$ incidences. Everything therefore has to come from moduli $q\in(N,N^K]$, and each of them contributes on average $N/q<1$. The statement needed is a signed equidistribution lower bound,
$$\sum_{N<q\le N^{K}}\Big(\#\{n\le N:\ q\mid n!+1\}-\frac Nq\Big)\ \ge\ -(\log K-1-\delta)\,N,$$
for the $N$ integers $n!+1$, with moduli up to $N^K$ and $K>e$. That is a "level of distribution" well above 1. Sieve methods reach levels below 1 and only give upper bounds in this setting, so a hypothesis of this kind is exactly what is missing. Any proof that the factorials $n!$, $n\le N$, are well distributed modulo most primes $q\in(N,N^{3})$ would settle the question negatively.
