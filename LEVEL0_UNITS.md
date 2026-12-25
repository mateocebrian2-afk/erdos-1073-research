# The cube root on level-0 primes as a question about units (24 December 2026)

**Update, 25 December.** [The index proof](UNIT_INDEX.md) settles the qualification on the unit group below for every $q>7$ in the family. [The distribution note](UNIT_DISTRIBUTION.md) lifts Theorem 4 to modulus 27 and studies the two class numbers.

## Background: the condition (CR)

The conditional "no" for #1073 goes through the doubly forced family W×T (JACOBI_FAMILY.md, Theorem 2; CUBE_ROOT.md §5). It needs at least $S^c$ odd $s\le S$ satisfying three conditions:
* $p=(9s^2+1)/2$ is prime;
* $q=(27s^2+1)/4$ is prime;
* $((q-1)/3)!\equiv1\pmod q$.

Bateman–Horn would supply the first two. The third, on the *level-0 primes* $q$, is the condition **(CR)**, and it is the only non-standard input.

## What this note shows

* **Theorem 1**, for every prime $q\equiv1\pmod3$:
$$((q-1)/3)!\equiv\theta_0/(1+3\eta_0)\pmod{\mathfrak q},$$
  where $\theta_0$ is a cyclotomic number and $\eta_0$ a Gauss period.
* **Corollary 2.** On level-0 primes the right side is a global unit of the cyclic cubic field $K_q$ of conductor $q$. So $((q-1)/3)!$ is the residue at the ramified prime of an explicit-ish unit. This is a cubic analogue of Chowla's theorem on $((p-1)/2)!$.
* **The fields.** The fields $K_q$ are Shanks's simplest cubic fields $\mathcal L_{m'}$ with $m'=(27s-3)/2$. The units $-1$ and the roots of $f_{m'}$ are classical. They generate a subgroup $W$ of index $k$ in $E$, and $k=13$ for $q=7$.
* **Lemma 3.** The index $k=[E:W]$ is never divisible by 3.
* **Theorem 4.** (CR) holds at $q$ iff an element $\gamma'\in\mathbb Z[\omega]_{(1-\omega)}$ with $N(\gamma')=h_q/k$ is $\equiv-1\pmod3$. This $\gamma'$ records how the cyclotomic units sit relative to the roots of $f_{m'}$.

**What it does not do.** It does not prove (CR) or any distribution statement for it, and it changes nothing in the status of #1073.

## 0. Notation

* $q\equiv1\pmod3$ is prime, $4q=L^2+27M^2$ with $L\equiv1\pmod 3$, and $m=(q-1)/3$, which is even.
* $g$ is a primitive root mod $q$. $C_0$ is the set of cubes, $C_i=g^iC_0$, and $\nu_i:=g^{im}\bmod q$. So $a^m\equiv\nu_i$ for $a\in C_i$, and $\nu_1$ is a primitive cube root of unity in $\mathbb F_q$. (We write $\nu$ for cube roots of unity in $\mathbb F_q$, and keep $\omega$ for $\mathbb Z[\omega]$.)
* $\zeta=e^{2\pi i/q}$ and $\lambda=1-\zeta$. $K_q$ is the cubic subfield of $\mathbb Q(\zeta)$, and $\sigma:\zeta\mapsto\zeta^g$ generates $\mathrm{Gal}(K_q/\mathbb Q)$.
* $q\mathcal O_{K_q}=\mathfrak q^3$, and $\mathfrak q\mathcal O_{\mathbb Q(\zeta)}=(\lambda)^m$.
* The periods, the coset products and the shifted periods are
$$\eta_i=\sum_{a\in C_i}\zeta^a,\qquad\theta_i=\prod_{a\in C_i}(1-\zeta^a),\qquad\varpi_i=1+3\eta_i .$$
  They lie in $K_q$, and $\sigma$ maps index $i$ to $i+1$.
* $\theta_i$ is totally positive and $\theta_0\theta_1\theta_2=q$.
* $\vartheta_i:=\prod_{a\in C_i,\,0<a<q/2}2\sin(\pi a/q)$, so $\theta_i=\vartheta_i^2$ in the real embedding.
  * No $\vartheta_i$ lies in $K_q$, since $\vartheta_0\vartheta_1\vartheta_2=\sqrt q$.
  * The ratios $\vartheta_i/\vartheta_0=\pm N_{\mathbb Q(\zeta)^+/K_q}(\xi_a)$ do lie in $K_q$. Here $a\in C_i$ and $\xi_a=\sin(\pi a/q)/\sin(\pi/q)$.
* $E$ is the unit group of $K_q$, and $h_q$ its class number.
* **Level 0** means $L=1$, i.e. $q=(27s^2+1)/4$ with $M=s$ odd.
* $c(q)=0$ iff $m!$ is a cube mod $q$. On level 0, $m!^3\equiv1$, so $c(q)=0$ iff $m!\equiv1$.

## 1. Gauss's period equation (classical)

**Proposition 1.** For every $i$,
$$\varpi_i^3-3q\varpi_i-qL=0 .$$
Hence $N(\varpi_i)=qL$ (with sign), and $\varpi_i^3=q(9\eta_i+L+3)$.

*Proof.* Substitute $\eta=(\varpi-1)/3$ into the period polynomial $x^3+x^2-mx-((L+3)q-1)/27$.

Alternatively, use the cubic Gauss sum $G=\eta_0+\omega\eta_1+\omega^2\eta_2$:
* $\varpi_0=2\eta_0-\eta_1-\eta_2=G+\bar G$, because $\sum\eta_i=-1$;
* $G\bar G=q$, $G^3=qJ$, and $J+\bar J=L$, since $J\equiv-1\pmod3$ (Ireland–Rosen, Ch. 8–9).
* So $(G+q/G)^3=qJ+q\bar J+3q(G+q/G)$. ∎

## 2. The factorial as a residue (all $q\equiv1\pmod3$)

**Theorem 1.** For every prime $q\equiv1\pmod 3$,
$$\Big(\frac{q-1}{3}\Big)!\equiv\frac{\theta_0}{1+3\eta_0}\pmod{\mathfrak q}.$$
The right side is a $\mathfrak q$-adic unit. The congruence holds in the localization $\mathbb Z[\zeta]_{(\lambda)}$ modulo $\lambda$; for $L\neq1$ the quotient is not integral.

Cubing gives back Jacobi's $m!^3\equiv1/L$:
* $\theta_0^3/q=\theta_0^2/(\theta_1\theta_2)$ is a cyclotomic unit $\equiv1$;
* $\varpi_0^3/q=3\varpi_0+L\equiv L$.

*Proof.* Work modulo $\lambda^{m+1}$, where $\zeta^a=(1-\lambda)^a=\sum_k\binom ak(-\lambda)^k$.
* *Power sums.* $\sum_{a\in C_i}a^j=g^{ij}\sum_{x\in C_0}x^j$. This is $\equiv0\pmod q$ for $0<j<m$, and $\equiv m\,\nu_i$ for $j=m$. The group $C_0$ is cyclic of order $m$.
* *The terms $1\le k<m$.* $\binom xk$ is a polynomial of degree $k$ with no constant term and denominator $k!$, which is prime to $q$. So $\sum_{a\in C_i}\binom ak\equiv0\pmod q$. These terms lie in $q\lambda^k\subseteq\lambda^{q-1+k}$, which is beyond $\lambda^{m+1}$.
* *The term $k=m$.* The leading coefficient of $\binom xm$ is $1/m!$. With $(-1)^m=1$ this gives
$$\eta_i\equiv m+\frac{m\,\nu_i}{m!}\lambda^m\pmod{\lambda^{m+1}}.$$
* *The shifted periods.* $1+3m=q\in\lambda^{q-1}$ and $3m\equiv-1$, so
$$\varpi_i\equiv-\frac{\nu_i}{m!}\lambda^m\pmod{\lambda^{m+1}}.$$
* *The coset products.* $(1-\zeta^a)/\lambda\equiv a$, so $\theta_0\equiv\lambda^m\prod_{a\in C_0}a=-\lambda^m$. The product of the elements of a cyclic group of even order is its element of order 2.
* *Dividing.* $\theta_0/\varpi_0\equiv m!\pmod\lambda$. Finally, $\lambda$ is the only prime of $\mathbb Q(\zeta)$ above $\mathfrak q$, and both residue fields are $\mathbb F_q$. ∎

**Check.** `factorial_period_check.py` verifies Theorem 1 exactly for all 271 primes $q\equiv1\pmod3$ with $7\le q\le4000$. It works in $\mathbb Z[\zeta]/(\lambda^{m+1})\cong\mathbb F_q[t]/(t^{m+1})$. It expands $1+3\eta_0$ by brute force and checks that its coefficients below $t^m$ vanish. For $\theta_0$ it uses only the elementary $\theta_0\equiv\lambda^m\prod_{C_0}a$. A referee also checked the theorem independently, by exact arithmetic in $\mathcal O_{K_q}$, for the 178 such primes up to 2500 (REVIEW.md, round 8).

**Remark: the other residues.** The same expansion gives
* $\varpi_j/\varpi_0\equiv\nu_j$,
* $\theta_1/\theta_0\equiv\nu_1$,
* $\theta_0/\varpi_j\equiv m!\,\nu_j^{-1}$.

For $q\not\equiv1\pmod 9$, which includes every level-0 prime, $\nu_1$ is not a cube. Replacing $\varpi_0$ by $\varpi_j$ then changes the cube class. The theorem rests on the *alignment* of the multiplicative $\theta_0$ with the additive $\eta_0$, both attached to the cubes $C_0$. This is the "$q$-adic Kummer problem" of CUBE_ROOT.md in explicit form.

## 3. Level 0: the factorial is the residue of a unit

From now on $L=1$, $q=(27s^2+1)/4$.

**Corollary 2.**
* (a) $(\varpi_i)=\mathfrak q$ for each $i$. So $w_0:=\varpi_1/\varpi_0$ and $w_1:=\varpi_2/\varpi_1=\sigma(w_0)$ are units.
* (b) $\varepsilon_i:=9\eta_i+4=\varpi_i^3/q$ is a unit, and $\varepsilon_0=w_0^{-2}w_1^{-1}$.
* (c) $u:=\theta_0/(1+3\eta_0)$ is a unit, and $((q-1)/3)!\equiv u\pmod{\mathfrak q}$.

*Proof.*
* (a) $N(\varpi_i)=q$, and $\mathfrak q$ is the only ideal of norm $q$.
* (b) $\varpi_0^3=q(3\varpi_0+1)$ and $\varpi_0\varpi_1\varpi_2=q$.
* (c) This follows from (a) and Theorem 1. ∎

**Simplest cubic fields.** Put $m'=(27s-3)/2\equiv12\pmod{27}$. Then $m'^2+3m'+9=27q$, and $K_q$ is Shanks's simplest cubic field $\mathcal L_{m'}$, defined by $f_{m'}(X)=X^3-m'X^2-(m'+3)X-1$.

*Proof.*
* *Setup.* The $\varpi_i$ are the roots of $X^3-3qX-q$. Put $\rho_i=\varpi_{i+2}/\varpi_i$, so $\prod\rho_i=1$. Put $A=\sum_i\varpi_{i+1}\varpi_{i+2}^2$ and $B=\sum_i\varpi_{i+1}^2\varpi_{i+2}$.
* *The symmetric functions.* $\sum\rho_i=A/q$, and $\sum\rho_i\rho_{i+1}=\sum1/\rho_i=B/q$.
* *Computing $A$ and $B$.* $A+B=e_1e_2-3e_3=-3q$. Also $A-B=\pm\prod(\varpi_i-\varpi_j)=\pm\sqrt{27q^2(4q-1)}=\pm27qs$.
* *Conclusion.* $(\sum\rho,\sum\rho\rho')$ is $(m',-(m'+3))$ or $(-(m'+3),m')$. So $\rho_0$ or $\rho_0^{-1}$ is a root of $f_{m'}$.
* *The unit groups.* $\rho_0=w_0w_1$ and $\sigma(\rho_0)=w_0^{-1}$. ∎

For a prime conductor, $m'\equiv12\pmod{27}$ is the case in which $[\mathcal O:\mathbb Z[\alpha]]=27$. Hoshi–Iida (arXiv 2603.18802, 2026) give the conductor formula and tables; this family with prime conductor $(1+27b^2)/4$ is also treated by Lettl (Math. Comp. 46, 1986).

`level0_units.py` also asserts this numerically for all 55 level-0 primes with $s\le401$. Since $w_0w_1=\varpi_2/\varpi_0=\rho_0$ and $\sigma(\rho_0)=w_0^{-1}$,
$$W:=\langle-1,w_0,w_1\rangle=\langle-1,\text{roots of }f_{m'}\rangle .$$
That roots of such cubics are units and can be written through Gaussian periods is classical: see E. Lehmer, "Connection between Gaussian periods and cyclic units", Math. Comp. 50 (1988) 535–541, on "$4p=1+27M^2$, a cubic whose roots are units". These units need not generate $E$. Hoshi–Iida state that the roots generate $E$ only when $[\mathcal O:\mathbb Z[\alpha]]=1$, and here the index is 27. For $q=7$, $E=\langle-1,\eta_0,\eta_1\rangle$ (the units of $\mathbb Q(\zeta_7)^+$). With $g=3$, $w_0=\eta_0^{-3}\eta_1$ and $w_1=\eta_0^{-1}\eta_1^{-4}$, so $k=|{-3}\cdot{-4}-1\cdot{-1}|=13$. The new content below is therefore not the units themselves but what they say about $m!$.

**The residue map.** $\mathfrak q$ is totally ramified, so $\sigma$ acts trivially on $\mathcal O_{K_q}/\mathfrak q=\mathbb F_q$. For $x\in E$ put $r(x)=x\bmod\mathfrak q$. Then $r(x)^3=N(x)=\pm1$, so $r:E\to\mu_6$ is a homomorphism with $r\circ\sigma=r$.
* $r(w_0)=r(w_1)=\nu_1$, by the remark in §2.
* $r(\varepsilon_i)=1$.

Since $1+\sigma+\sigma^2$ kills $E/\{\pm1\}$, that quotient is a $\mathbb Z[\omega]$-module via $\sigma\mapsto\omega$. Write $x^{a+b\omega}:=x^a\sigma(x)^b$.

**Lemma 3.** $E/\{\pm1\}$ is free of rank 1 over $\mathbb Z[\omega]$, and $k:=[E:W]$ is a norm from $\mathbb Z[\omega]$ that is **not divisible by 3**.

*Proof.*
* *Freeness.* $E/\{\pm1\}$ is torsion-free of $\mathbb Z$-rank 2, so it is isomorphic to a nonzero ideal of $\mathbb Z[\omega]$, which is principal. Write $E/\{\pm1\}=e^{\mathbb Z[\omega]}$ and $w_0=\pm e^{\kappa}$. Then $k=N(\kappa)$.
* *The kernel.* Since $r\circ\sigma=r$, we have $r(x^{1-\omega})=1$. So $r$ kills $e^{(1-\omega)\mathbb Z[\omega]}$.
* *Conclusion.* If $(1-\omega)\mid\kappa$, then $r(w_0)\in\{\pm1\}$, contradicting $r(w_0)=\nu_1$. So $(1-\omega)\nmid\kappa$, and $3\nmid N(\kappa)$. ∎

So $u\in E\otimes\mathbb Z_{(3)}=W\otimes\mathbb Z_{(3)}$. Write $u=\pm w_0^{\beta}$ with $\beta=a+b\omega\in\mathbb Z[\omega]_{(1-\omega)}$; then $a,b$ are integers whenever $u\in W$.

**Theorem 4 (level 0).** Let $q=(27s^2+1)/4$ be prime. The following are equivalent:
1. $((q-1)/3)!\equiv1\pmod q$;
2. $u=\theta_0/(1+3\eta_0)$ satisfies $r(u)=1$;
3. $\beta\equiv0\pmod{(1-\omega)}$. When $u\in W$ this reads $a+b\equiv0\pmod 3$, i.e. $u\in\langle-1,\varepsilon_0,\varepsilon_1\rangle$.
4. $\gamma'\equiv-1\pmod 3$, where $\gamma'\in\mathbb Z[\omega]_{(1-\omega)}$ is defined by $\vartheta_1/\vartheta_0=\pm w_0^{\gamma'}$.

The element $\gamma'$ satisfies $2\gamma'=1-(1-\omega)\beta$, and $N(\gamma')=h_q/k$.

*Proof.*
* (1)⇔(2). This is Corollary 2(c), and $m!\in\mu_3$.
* (2)⇔(3). $u^k\in W$, say $u^k=\pm w_0^{k\beta}$ with $k\beta\in\mathbb Z[\omega]$. Using $r(x^{1-\omega})=1$, $r(u)^k=\pm\nu_1^{k\beta\bmod(1-\omega)}$. Since $3\nmid k$, $r(u)\in\mu_3$ and $\mu_3\cap\{\pm1\}=1$, we get $r(u)=1$ iff $\beta\equiv0\pmod{(1-\omega)}$. For the last form, note that in $E/\{\pm1\}$, $\varepsilon_0=w_0^{-(2+\omega)}$ and $2+\omega=-\omega^2(1-\omega)$. So $\langle\varepsilon_0,\varepsilon_1\rangle=w_0^{(1-\omega)\mathbb Z[\omega]}$ there.
* (3)⇔(4). First, $\theta_1/\theta_0=(\sigma(u)\varpi_1)/(u\varpi_0)=w_0u^{\sigma-1}=\pm w_0^{\gamma_2}$ with
$$\gamma_2=1-(1-\omega)\beta\equiv\omega^{\beta\bmod(1-\omega)}\pmod 3 .$$
  Next, $\theta_1/\theta_0=(\vartheta_1/\vartheta_0)^2$ and 2 is invertible in $\mathbb Z[\omega]_{(1-\omega)}$, so $\gamma'=\gamma_2/2\equiv-\gamma_2\pmod3$.
* *The norm.* $\langle-1,\vartheta_1/\vartheta_0,\vartheta_2/\vartheta_0\rangle$ has index $h_q$ in $E$. This follows from the analytic class number formula: $h_qR_E=\prod_{\chi\ne1}\tfrac12\big|\sum_a\chi(a)\log|1-\zeta^a|\big|=\big|\sum_i\omega^i\log\vartheta_i\big|^2$, which is the regulator of $\langle\vartheta_1/\vartheta_0,\vartheta_2/\vartheta_0\rangle$. A referee checked both sides numerically to 12 digits for $q=7,61,547,2437$. For Sinnott's version, see Sinnott, Invent. Math. 62 (1980), Thm. 4.1 and Prop. 5.1; it is restated in Kim–Ryu, Korean J. Math. 18 (2010), Thm. 1.1. Equivalently, Sinnott's circular units $\langle-1,\theta_i/\theta_j\rangle$ have index $2^{[K:\mathbb Q]-1}h_q=4h_q$. Hence $N(\gamma')=h_q/k$. ∎

**How to read Theorem 4.**
* $\gamma'\equiv-1\pmod{(1-\omega)}$ always holds. So the criterion only decides which of three classes modulo 3 occurs.
* $\gamma'$ depends on pairing the $\theta$-family with the $\varpi$-family. Pairing $\theta_0$ with $\varpi_1$ multiplies $\gamma'$ by a power of $\omega$.
* The pairing used here is canonical, because both families are indexed by the cubes. But the criterion is a statement about this alignment, not an intrinsic class-number congruence like $h(-p)\bmod4$.

**The quadratic analogues.**

| | statement | reference |
|---|---|---|
| $p\equiv3\ (4)$, $p>3$ | $((p-1)/2)!\equiv(-1)^{(h(-p)+1)/2}$ | Mordell, Amer. Math. Monthly 68 (1961) |
| $p\equiv1\ (4)$ | $((p-1)/2)!\equiv(-1)^{(h(p)+1)/2}\,t/2$, with $\varepsilon_p=(t+u\sqrt p)/2$ the fundamental unit | S. Chowla (1961); see Kimura, Tokyo J. Math. 2 (1979) |
| $p\equiv3\ (4)$, $p>3$ | $h(-p)\equiv h(p)+U+1\pmod 4$, with $\varepsilon_p=T+U\sqrt p$ | Williams, Pacific J. Math. 83 (1979) |
| $q=(27s^2+1)/4$ | $((q-1)/3)!\equiv u\bmod\mathfrak q$, a unit; $\equiv1$ iff $\gamma'\equiv-1\ (3)$, with $N(\gamma')=h_q/k$ | Theorem 4 |

Chowla's theorem says the factorial is the residue at the ramified prime of a unit. In the quadratic case the needed square root is fixed by Gauss's determination of the sign of $\sqrt p$. In the cubic case the analogue is the alignment of $\theta_0$ with $\eta_0$. On level 0, Corollary 2 and Theorem 4 turn that alignment into the position of the cyclotomic units relative to the roots of $f_{m'}$.

## 4. Numerical evidence

**The unit computation.** `level0_units.py` (log in `level0_units.log`) covers all 55 level-0 primes with $s\le401$ ($q\le1.09\cdot10^6$). Working in the three real embeddings, it computes the periods, $\log\theta_i$, $\varpi_i$, and $u$ in the basis $w_0,w_1$. It asserts:
* $\sum\eta=-1$, $N(\theta)=q$, $N(\varpi)=q$;
* $N(\varepsilon)=1$ (to 1%; precision is lost in the embedding where $\varepsilon\approx-1/(27q)$ is small, by cancellation in $9\eta+4$);
* that $\varpi_2/\varpi_0$ or its inverse has the characteristic polynomial of $f_{m'}$.

**Results of the unit computation.**
* For all 54 primes other than $q=7$, $u\in W$ with integral exponents, and $c(q)=0\iff a+b\equiv0\pmod 3$. For $q=7$ the exponents are $10/13$ and $9/13$, and $k=13$, prime to 3 as Lemma 3 requires.
* This agreement follows from Theorem 1 and the residue computation. So it is a consistency check of the theory and the code, not independent evidence.
* $c(q)=0$ for 21 of the 55 level-0 primes.

**Class numbers.** For $q=61,331,547,1951,2437,3571,4219$ the log gives $N(\gamma')=N(\gamma_2)/4=1,1,4,4,7,7,28$. These are exactly the class numbers listed in Hoshi–Iida, "Simplest cubic fields with small class number" (arXiv 2603.18802), for $m'=39,93,120,228,255,309,336$; the value for $m'=336$ is in their §3 PARI listing, not in Tables 1–7. So $k=1$ for these seven fields.

The round-9 referee extended the comparison to eight more fields ($m'=444,\dots,822$; $s=33,\dots,61$) and found agreement. That referee also argued from Cusick's lower bound for regulators, $R\ge\frac1{16}\log^2(D/4)$, together with Lemma 3, that $k=1$ for every level-0 $q>7$. A proof is now given in [UNIT_INDEX.md](UNIT_INDEX.md).

**No congruence subfamily.** `level0_bias.py` (log in `level0_bias.log`) uses `level0_1e9.txt`, which holds all 1128 level-0 primes with odd $s<12200$, $q<1.005\cdot10^9$. It tests $[c=0]$ against $s\bmod 3,9,27,81$: $\chi^2$ gives $p=0.13,\ 0.27,\ 0.59,\ 0.27$. Modulo 81 the expected counts in the $c=0$ cells are about 4.5, so the approximation is marginal there. There is no sign that (CR) is forced by a congruence on $s$ at these moduli.

## 5. What this means for #1073

* The hypothesis of JACOBI_FAMILY Theorem 2 is: at least $S^c$ odd $s\le S$ with $p$ and $q$ prime and $c(q)=0$.
* Splitting it as Bateman–Horn (for the pair) plus (CR), it suffices that (CR) holds for a proportion $\ge S^{c-1}\log^2S$ of the pairs. A proportion $\ge S^{-o(1)}$ gives $A(x)\ge x^{1/4-o(1)}$.
* By Theorem 4, (CR) at $q$ is the congruence $\gamma'(q)\equiv-1\pmod3$.
* Among pairs with both numbers prime, $c(q)=0$ in 55 of 197 cases ($s<12200$) and 92 of 278 ($s\le20000$), consistent with $1/3$.
* Theorem 4 does not reduce (CR) to anything standard. It identifies the input as the alignment of cyclotomic units with the explicit units of a simplest cubic field, read modulo 3, on a polynomial family.
* For the quadratic analogue, the sign in Mordell's theorem, i.e. $h(-p)\bmod 4$, we know of no theorem that either value occurs for infinitely many $p$.

## Status and novelty

* **Classical.** Proposition 1 (Gauss's period equation); the simplest cubic fields and the units given by the roots of $f_{m'}$ (which generate $E$ only up to the index $k$); and the $\mathbb Z[\omega]$-module description of units with index equal to the class number (Hasse; M.-N. Gras; Sinnott). Our proof of the identification with $\mathcal L_{m'}$ is a short computation, given in §3.
* **Theorem 1.** An elementary consequence of the leading terms of the $\lambda$-adic expansions. We have not found it stated in this form. Congruences of Ankeny–Artin–Chowla type for cyclic fields of prime conductor (Feng 1982; Jakubec; Marko) use similar expansions, and we have not checked them exhaustively.
* **Lemma 3 and Theorem 4.** The mod-3 criterion of Theorem 4 is new to our knowledge, but we have not searched the literature on simplest cubic fields thoroughly.

## Files

| file | content |
|---|---|
| `factorial_period_check.py`, `.log` | exact check of Theorem 1 and floating-point check of Gauss's period equation, all primes $q\equiv1\ (3)$ up to 4000 |
| `level0_units.py`, `level0_units.log` | units $w_0,w_1,\varepsilon_i$; the simplest-cubic check; $u$ in the basis $w$; the criterion; $N(\gamma_2)=4N(\gamma')$; all level-0 primes with $s\le401$ |
| `level0_bias.py`, `.log` | $\chi^2$ tests of $c(q)=0$ against $s\bmod3^k$ |
