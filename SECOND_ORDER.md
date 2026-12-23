# The second-order term: $A(x)\approx(16+2\sqrt2)\frac{\sqrt x}{\log^2x}\big(1+\frac4{\log x}+\cdots\big)$

**23 December 2026.** A proposition about the random model, and its comparison with the data. Not peer reviewed.

The leading term $(16+2\sqrt2)\sqrt x/L^2$ ($L=\log x$) underestimates the data by 16–29% for $10^9\le x\le10^{14}$. This note computes the model's correction terms in closed form. The correction is large and slowly decaying, and it explains the whole gap.

## The proposition

**Proposition SO.** In the random model of [RANDOM_MODEL.md](RANDOM_MODEL.md),
$$\mathbb E A_2^\*(x)=\frac{\sqrt x}{L^2}\big(F_W(L)+F_M(L)\big)+O\big(\sqrt x\,e^{-c\sqrt L}\big),$$
where, with $\lambda=L/2$,
$$F_W(L)=\tfrac94L^2\int_0^{\lambda-\log2}\log\frac{\lambda+w}{\lambda-w}\,\frac{e^{-w}\,dw}{\lambda-w},$$
$$F_M(L)=\tfrac14L^2\Big[\int_0^{\lambda-\log7}\log\frac{\lambda-w}{\lambda-w-\log2}\,\frac{e^{-w}\,dw}{\lambda-w}+\int_0^{\frac12\log2}\log\frac{\lambda-v}{\lambda+v-\log2}\,\frac{e^{v}\,dv}{\lambda+v}\Big].$$
As $L\to\infty$ they have the asymptotic expansions
$$F_W(L)=18\Big(1+\frac4L+\frac{32}{L^2}+\frac{256}{L^3}+\frac{2944}{L^4}+\cdots\Big),\qquad F_M(L)=(2\sqrt2-2)\Big(1+\frac4L+\frac{24.174\ldots}{L^2}+\cdots\Big).$$
Hence
$$\mathbb EA^\*(x)=(16+2\sqrt2)\,\frac{\sqrt x}{L^2}\Big(1+\frac4L+\frac{31.656\ldots}{L^2}+O(L^{-3})\Big).$$

*Proof.*

**Step 1: the integral form.** Steps 1–2 of the proof of Theorem RM give $\mathbb EA_2^\*=\sum_pe_ph_x(p)+\sum b_{pq}+O((\log L)^2)$. The three-prime part is $O(x^{1/3}L^2)$, which is smaller than every term above.
* *Generic and Wilson part.* We have $e_p=2+\frac12[p\equiv3\ (4)]-\frac2{p-1}$, and $h_x(p)=G(p)+O(e^{-c\sqrt{\log p}})$ with $G(t)=\log\frac{\log(x/t)}{\log t}$. The term $-\frac2{p-1}$ contributes $O(\log L\log\log x)$. The rest is a Stieltjes integral of $G$ against $2\pi(t)+\frac12\pi(t;4,3)$. The prime number theorem in progressions modulo 4, with de la Vallée Poussin's error term, turns it into $\frac94\int_2^{\sqrt x}G(t)\,\frac{dt}{\log t}$, up to an error $O(\sqrt x\,e^{-c\sqrt L})$. The primes $t\le\sqrt x\,e^{-\sqrt L}$ contribute $O(\sqrt x\,e^{-\sqrt L}\log L)$ in either form. The substitution $t=\sqrt x\,e^{-w}$ gives $\frac{\sqrt x}{L^2}F_W(L)$.
* *Mordell part.* $\sum b_{pq}=\frac12\sum_{q\equiv3(4)}\sum_{(q-1)/2<p<\min(q,x/q)}\frac1{p-1}$. The inner sum is $\Gamma(q)+O(1/q)+O(e^{-c\sqrt{\log q}})$, with $\Gamma(q)=\log\frac{\log\min(q,x/q)}{\log(q/2)}$. The same argument, with density $\frac12\,dq/\log q$ for $q\equiv3\pmod4$, gives $\frac14\int\Gamma(q)\,\frac{dq}{\log q}$. The substitutions $q=\sqrt x\,e^{-w}$ (for $q\le\sqrt x$) and $q=\sqrt x\,e^{v}$ (for $\sqrt x<q<\sqrt{2x}$) give $\frac{\sqrt x}{L^2}F_M(L)$.

**Step 2: $F_W$.** Expand
$$\log\frac{\lambda+w}{\lambda-w}\cdot\frac1{\lambda-w}=\frac{2w}{\lambda^2}+\frac{2w^2}{\lambda^3}+\frac{8w^3}{3\lambda^4}+\frac{8w^4}{3\lambda^5}+\frac{46w^5}{15\lambda^6}+\cdots$$
and use $\int_0^\infty w^ke^{-w}dw=k!$ (Watson's lemma; truncating the range at $\lambda-\log2$ costs $O(e^{-\lambda})$). This gives $\frac94L^2\big(\frac2{\lambda^2}+\frac4{\lambda^3}+\frac{16}{\lambda^4}+\cdots\big)$, which is the stated series with $\lambda=L/2$.

**Step 3: $F_M$, first range.** Put $s=\lambda-w$ and $\ell=\log2$. Then $\log\frac{s}{s-\ell}=\sum_m\frac{\ell^m}{ms^m}$ and $\int_0^\infty e^{-w}s^{-m-1}dw=\lambda^{-m-1}\sum_j\frac{(m+j)!}{m!}\lambda^{-j}$. Hence the first integral is
$$\frac\ell{\lambda^2}+\frac{2\ell+\ell^2/2}{\lambda^3}+\frac{6\ell+\frac32\ell^2+\frac13\ell^3}{\lambda^4}+O(\lambda^{-5}).$$

**Step 4: $F_M$, second range.** With $g_1=\ell-2v$, $g_2=\frac12(\ell^2-2\ell v)=\frac\ell2g_1$ and $g_3=-\frac13\big(v^3+(v-\ell)^3\big)$,
$$\log\frac{\lambda-v}{\lambda+v-\ell}=\frac{g_1}\lambda+\frac{g_2}{\lambda^2}+\frac{g_3}{\lambda^3}+\cdots,\qquad \frac1{\lambda+v}=\frac1\lambda\Big(1-\frac v\lambda+\frac{v^2}{\lambda^2}-\cdots\Big).$$
So the second integral is $\frac{I_0}{\lambda^2}+\frac{J_1}{\lambda^3}+\frac{J_2}{\lambda^4}+\cdots$, where
$$I_0=\int_0^{\ell/2}e^vg_1\,dv=2\sqrt2-2-\ell,\qquad J_1=\int_0^{\ell/2}e^v(g_2-vg_1)\,dv=\tfrac12\int_0^{\ell/2}e^vg_1^2\,dv,$$
$$J_2=\int_0^{\ell/2}e^v(g_3-vg_2+v^2g_1)\,dv.$$

**Step 5: the coefficients of $F_M$.** Since $\frac14L^2=\lambda^2$:
* the leading coefficient of $F_M$ is $\ell+I_0=2\sqrt2-2$;
* the $1/\lambda$ coefficient is $2\ell+\frac{\ell^2}2+J_1$. Integration by parts, using $g_1(\ell/2)=0$, $g_1(0)=\ell$ and $g_1'=-2$, gives $\int e^vg_1^2=-\ell^2+4I_0$. So $J_1=-\frac{\ell^2}2+2I_0$, and the coefficient equals $2(\ell+I_0)=2(2\sqrt2-2)$. In terms of $L$ this is exactly $\frac4L$;
* the $1/\lambda^2$ coefficient, evaluated numerically, is $\frac14\cdot24.174159\ldots$ times the leading one.

The total $1/L^2$ coefficient is $(18\cdot32+(2\sqrt2-2)\cdot24.174)/(16+2\sqrt2)=31.656$. ∎

The coefficient of $1/L$ is exactly 4 in both parts, so the relative correction $1+4/L$ does not depend on the split between mechanisms. [second_order.py](second_order.py) checks every coefficient: it computes $J_1$, $J_2$ by quadrature and the $F_W$ series with exact fractions. It also confirms that $(F/C-1-4/L)L^2$ tends to 32 and to 24.2 when the integrals are evaluated directly for $L$ up to 1000.

## Comparison with the data

Two-prime counts from J. Rusakiewicz's list ([PRIOR_WORK.md](PRIOR_WORK.md)), divided by successive predictions ([second_order.log](second_order.log)):

| $x$ | observed | leading | $\times(1+\frac4L)$ | $\times(1+\frac4L+\frac{31.66}{L^2})$ | integral $F_W+F_M$ | finite model (Rusakiewicz's $U_2$) |
|---|---|---|---|---|---|---|
| $10^{9}$ | 1,786 | 1.288 | 1.080 | 1.017 | 0.965 | 1.001 |
| $10^{10}$ | 4,483 | 1.262 | 1.076 | 1.024 | 0.987 | 1.006 |
| $10^{11}$ | 11,469 | 1.236 | 1.067 | 1.024 | 0.998 | 1.007 |
| $10^{12}$ | 29,758 | 1.207 | 1.054 | 1.017 | 0.998 | 1.003 |
| $10^{13}$ | 78,370 | 1.179 | 1.040 | 1.009 | 0.995 | 0.997 |
| $10^{14}$ | 210,892 | 1.164 | 1.036 | 1.008 | 0.998 | 0.999 |

* The leading term alone is 16–29% low. The term $4/L$ removes most of the gap, and $31.66/L^2$ brings it to 1–2%.
* The closed-form integral, which contains no primes at all, is within 0.5% from $10^{11}$ on. The finite model, a sum over the actual primes, is better at small $x$, where the integral is a poor stand-in for the prime sums.
* The series is asymptotic, not convergent. Its coefficients grow like $k!\,2^k$, so at accessible $x$ the integral form should be used.

## Why computation cannot settle the question

The model predicts the effective exponent
$$\frac{\log A(x)}{\log x}=\frac12-\frac{2\log L}L+\frac{\log\big((16+2\sqrt2)(1+4/L+31.66/L^2)\big)}L+\cdots.$$
* Observed: 0.3613 at $10^9$, 0.3728 at $10^{12}$, 0.3803 at $10^{14}$.
* Predicted: 0.3605, 0.3722, 0.3800.
* Further out, the predicted exponent is 0.438 at $x=10^{43}$, 0.45 at $10^{61}$, 0.462 at $10^{87}$ and 0.489 at $10^{434}$.

An exponent that creeps up this slowly cannot be told apart from $x^{o(1)}$, or from $x^{0.4}$, by any feasible computation. This is quantitative confirmation that the question must be settled by proof.
