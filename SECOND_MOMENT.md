# The second moment: clustering by witness, predicted and observed

**23 December 2026.** Computation, not a theorem. Not peer reviewed.

The two-prime terms $u=pq<x$ are not independent events. A witness $n$ whose $n!+1$ has $k$ prime factors above $n$ produces up to $\binom k2$ terms at once. So the count fluctuates more than a Poisson count with the same mean. We measure this by the **dispersion**
$$D(x)=\frac{\sum_n c_n^2}{\sum_n c_n},$$
where $c_n$ is the number of two-prime terms $u<x$ with least witness $n$. For a Poisson count, $D=1$.

**The model's prediction.** In the random model of [RANDOM_MODEL.md](RANDOM_MODEL.md), the primes $r>n$ with $n\in N_r^\*$ are independent. They are:
* $r=n+1$ with probability 1, when $n+1$ is prime (Wilson);
* $r=2n+1$ with probability $\frac12$, when $2n+1$ is a prime $\equiv3\pmod4$ (Mordell);
* any other prime $r$ with probability about $1/r$.

So the number $T_n$ of terms with witness $n$ is a sum over pairs of these primes with product below $x$. Its first two moments can be computed exactly. The prime sums are replaced by their Mertens integrals, and $\sum_n\mathbb E[T_n^2]/\sum_n\mathbb E[T_n]$ is the predicted $D(x)$. The model has no free parameters, and this second-moment statistic was never used to build it. Code: [second_moment.py](second_moment.py); output: [second_moment.log](second_moment.log). The data for $x=10^{14}$ are J. Rusakiewicz's list ([PRIOR_WORK.md](PRIOR_WORK.md)).

| $x$ | two-prime terms | distinct witnesses | largest cluster | $D$ observed | $D$ model |
|---|---|---|---|---|---|
| $10^{12}$ | 29,758 | 23,067 | 17 | 1.870 | 1.874 |
| $10^{14}$ | 210,892 | 171,258 | 24 | 1.677 | 1.689 |

The agreement is within 0.2% at $10^{12}$ and 0.7% at $10^{14}$. The model gets the mean and also the correlation structure between terms right. In particular, the Wilson and Mordell members of each cluster carry the weight it gives them.

**Consequences.**
1. **Corrected deviations.** The standard deviation of the two-prime count is about $\sqrt{D}$ times the Poisson one. Against the truncated model mean, the two-prime counts deviate by $+0.53$ standard deviations at $10^{12}$ and $-0.39$ at $10^{14}$. The figures quoted before, $+0.54$ (from [model_terms.log](model_terms.log), which used a different mean) and $-0.51$, assumed Poisson fluctuations.
2. **Theorem RM is asymptotic.** RANDOM_MODEL.md proves $\operatorname{Var}A_2^\*\le\mathbb EA_2^\*+O(\sqrt x/\log^3x)$. So the ratio of variance to mean tends to 1, but only at the rate $1+O(1/\log x)$. The data and the model agree on how slowly this happens: $(D-1)\log x$ is $24.0$ at $10^{12}$ and $21.8$ at $10^{14}$ (model: $24.2$ and $22.2$). "Poisson-size fluctuations" holds in the limit. At accessible $x$ the variance is 1.7–1.9 times the mean.
3. **Terms with three or more primes.** Their clustering is stronger ($D\approx7$, [PRIOR_WORK.md](PRIOR_WORK.md)), for the same reason.

**Caveats.**
* The model mean in this representation, $29{,}750$ at $10^{12}$, differs by 0.3% from the exact finite model $M(10^{12})=29{,}664$, because prime sums are replaced by integrals. The ratio $D$ is much less sensitive to this.
* Correlations between different witnesses (through the odd orbits $\{n,r-1-n\}$ of a shared prime $r$) are ignored. They are of lower order.
