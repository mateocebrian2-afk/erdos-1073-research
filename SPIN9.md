# The cube class of ((q−1)/3)! on q ≡ 1 (mod 9): reduction to a short character sum conjecture (24 December 2026)

CUBE_ROOT.md, Corollary A2, shows that the following two statements are equivalent:
* the density of primes $q\equiv1\pmod9$ with $((q-1)/3)!$ a cubic residue is $1/3$;
* $\delta^1_9(E)=1/3$ for $E:y^2=x^3+16$, in the notation of Weston–Zaurova. Their Conjecture 3.1 predicts this, through Prop. 3.3(4).

This case ($m=9$, $K=\mathbb Q(\sqrt{-3})$) lies outside the scope of Koymans–Uttenthal (KU, Math. Proc. Camb. Phil. Soc. 179 (2025)). They prove $m=3$ for $K\ne\mathbb Q(\sqrt{-3})$, and they remark that results for higher $m$ "would be conditional on short character sum conjectures". This file carries their method over to our case and records exactly what is needed.

**Result.**
* The quantity is a spin symbol $[\mathfrak a]$ over $M=\mathbb Q(\zeta_9)$ (Proposition 1).
* The type II (bilinear) estimate holds **unconditionally**, via the abstract large sieve of Koymans–Rome (Proposition 3).
* "Field lowering" reduces the type I (linear) sums to cubic character sums of length $\ll X^{1/6}$ to moduli of size $\ll X$ (Proposition 4). The short character sum Conjecture $C_6$ of Fischer–Uttenthal suffices for these.
* **Theorem B: under $C_6$ the density is $1/3$, with a power saving.** This is conditional on $C_6$ *and* on completing the type I bookkeeping of §5.2, which is given in outline.
* Propositions 1–4 are proved and checked numerically. The analytic step without $C_6$ fails for a structural reason (§6).

## 0. Notation

* $M=\mathbb Q(\zeta_9)$, with $\zeta=\zeta_9$; its class number is 1.
* $K=\mathbb Q(\omega)$, with $\omega=\zeta^3$.
* $\sigma_c:\zeta\mapsto\zeta^c$, and $H=\mathrm{Gal}(M/K)=\{\sigma_1,\sigma_4,\sigma_7\}$.
* $\sigma:=\sigma_8$ is complex conjugation. Its coset is $\sigma H=\{\sigma_2,\sigma_5,\sigma_8\}$, the automorphisms restricting to conjugation on $K$.
* $\lambda=1-\zeta$, and $3=\lambda^6\cdot$unit.
* $(\cdot/\cdot)_9$ is the ninth-power residue symbol of $M$ (value 0 when not coprime), and $(\cdot/\cdot)_3=(\cdot/\cdot)_9^3$.
* Every $\alpha\in\mathcal O_K$ prime to 3 has exactly one primary associate ($\equiv2\bmod3$).
* $c(q)$, $L$, $M$ and $\pi$ are as in CUBE_ROOT.md.

## 1. The spin symbol

**Definition.** For an ideal $\mathfrak a\subseteq\mathcal O_M$ prime to 3, let $\alpha_{\mathfrak a}\in\mathcal O_K$ be the primary generator of $N_{M/K}(\mathfrak a)$, and put
$$[\mathfrak a]:=\big(\sigma(\alpha_{\mathfrak a})/\mathfrak a\big)_9\in\mu_9\cup\{0\}.$$
This is the shape used by KU and by Fischer–Uttenthal (FU, arXiv 2512.14901).

**Proposition 1.**
* (a) Let $\mathfrak P$ be a prime of degree 1 above $q\equiv1\pmod 9$. If $\mathfrak P\mid\pi$, then $[\mathfrak P]=\omega^{-c(q)}$; if $\mathfrak P\mid\bar\pi$, then $[\mathfrak P]=\omega^{c(q)}$.
* (b) Consequently
$$\sum_{N\mathfrak P\le X,\ \deg\mathfrak P=1}[\mathfrak P]=9A(X)-3T(X),$$
  where $A(X)=\#\{q\le X:q\equiv1\ (9),\ c(q)=0\}$ and $T(X)=\#\{q\le X:q\equiv1\ (9)\}$. Prime ideals of degree $\ge2$ contribute $O(X^{1/2})$.

*Proof.*
* (a) Here $N_{M/K}(\mathfrak P)=(\pi)$, so $\alpha_{\mathfrak P}=\pi$ and $\sigma(\pi)=\bar\pi\equiv L\pmod\pi$.
* So $[\mathfrak P]$ is the ninth root of unity congruent to $L^{(q-1)/9}$ modulo $\mathfrak P$. That is $\chi_9(L)=\omega^{-c(q)}$ by Theorem A of CUBE_ROOT.md.
* For $\mathfrak P\mid\bar\pi$, exchange $\pi$ and $\bar\pi$.
* (b) Above each $q$ lie six primes of degree 1, three over $\pi$ and three over $\bar\pi$. Their spins add up to $6$ if $c=0$ and to $-3$ otherwise. ∎

`spin9_check.py` (A) makes 859 checks of (a), on 331 distinct prime ideals above 70 primes $q$, against $c(q)$ computed from the factorial.

## 2. Twisted multiplicativity

**Proposition 2.** For ideals $\mathfrak a,\mathfrak b$ prime to 3,
$$[\mathfrak a\mathfrak b]=[\mathfrak a]\,[\mathfrak b]\,\Phi(\mathfrak a,\mathfrak b),\qquad\Phi(\mathfrak a,\mathfrak b)=\big(\sigma\alpha_{\mathfrak a}/\mathfrak b\big)_9\big(\sigma\alpha_{\mathfrak b}/\mathfrak a\big)_9.$$
For generators $\mu,\nu$ prime to 3,
$$\Phi(\mu,\nu)=\kappa\cdot\mathbf 1_{(\nu,\sigma_8\mu)=1}\cdot\Big(\frac{\sigma_5(\mu)\,\sigma_2(\mu)^2}{\nu}\Big)_3,$$
where $\kappa\in\mu_9$ depends only on $\mu$ and $\nu$ modulo 81. If $\mu\equiv\nu\equiv1\pmod{27}$, then $\kappa=1$.

*Proof.*
* *The first formula.* $\alpha_{\mathfrak a\mathfrak b}=-\alpha_{\mathfrak a}\alpha_{\mathfrak b}$, and $(-1/\cdot)_9=1$.
* *The norm of a generator.* $\sigma(\alpha_{(\mu)})=\bar u_\mu\prod_{\rho\in\sigma H}\rho(\mu)$ with $u_\mu\in\mu_6$.
* *Reciprocity.* For $x,y$ prime to each other and to 3, ninth-power reciprocity in $M$ (totally complex) gives $(x/y)_9=(y/x)_9$ up to the Hilbert symbol at $\lambda$. That symbol depends only on $x,y$ modulo $\lambda^{16}\supseteq27\mathcal O_M$, since $1+\lambda^{16}\mathcal O_{M_\lambda}\subseteq(M_\lambda^*)^9$ ($16>e\,v_3(9)+e/2=15$).
* *Galois equivariance.* $(\rho x/\rho y)_9=\rho\big((x/y)_9\big)$, and $\sigma_c$ acts on $\mu_9$ by $\zeta\mapsto\zeta^c$.
* *Applying both.* When the relevant pairs are coprime, $(\rho\nu/\mu)_9=(\rho^{-1}\mu/\nu)_9^{c(\rho)}$ up to Hilbert symbols.
* *The product.* $\prod_{\rho}\rho(\mu)\rho^{-1}(\mu)^{c(\rho)}=(\sigma_8\mu)^{9}(\sigma_5\mu)^{3}(\sigma_2\mu)^{6}$, using $\sigma_8^{-1}=\sigma_8$, $\sigma_5^{-1}=\sigma_2$ and $c=8,5,2$.
* *The factor $(\sigma_8\mu)^9$.* Its ninth-power symbol is 1 when $(\nu,\sigma_8\mu)=1$ and 0 otherwise; this gives the indicator.
* *The other common factors.* If $\nu$ shares a prime with $\sigma_5\mu$ or $\sigma_2\mu$, then both sides vanish: on the left through $(\sigma_5\nu/\mu)_9$ or $(\sigma_2\nu/\mu)_9$, on the right through the cubic symbol.
* *The unit factors.* $(\zeta/\mathfrak a)_9=\zeta^{(N\mathfrak a-1)/9}$, a function of $N\mathfrak a\bmod81$. Also $u_\mu$ depends on $N_{M/K}\mu\bmod3$.
* *The case $\mu\equiv\nu\equiv1\pmod{27}$.* Then $u_\mu=u_\nu=-1$ and the Hilbert symbols are trivial. ∎

The $\sigma_8$ part of the twist reduces to a coprimality condition: an automorphism of order 2 gives no oscillation. The oscillating twist comes from $\{\sigma_2,\sigma_5=\sigma_2^{-1}\}$, because $c(\sigma_2)=2\ne\pm1$.

**Checks.**
* `spin9_check.py` (B): 60 pairs $\mu,\nu\equiv1\pmod{27}$ with coprime norms.
* `spin9_tests.py`, written by the round-6 referee:
  * (T1) the counterexamples to the first version of this proposition, which lacked the indicator;
  * (T2) $\kappa$ constant on general classes modulo 81;
  * (T5) the corrected formula on 80 pairs, 42 with norms sharing a prime and 13 with $(\nu,\sigma_8\mu)\ne1$.

## 3. Type II sums (unconditional)

**Proposition 3.**
* Let $F=81$. Let $\mathcal D$ be the fundamental domain for the free part of $\mathcal O_M^*$ (Koymans–Milovic, Compositio 155 (2019), the negative Pell paper; Koymans–Rome Lemma 4.2), and let $t_1,t_2$ be roots of unity.
* Fix invertible classes $\delta,\varepsilon\bmod F$, and coefficients $|a_\mu|,|b_\nu|\le1$.
* Then for $2\le X\le Y$,
$$\sum_{\substack{\mu\in t_1\mathcal D(X)\\ \mu\equiv\delta\ (F)}}\sum_{\substack{\nu\in t_2\mathcal D(Y)\\ \nu\equiv\varepsilon\ (F)}}a_\mu b_\nu\,[\mu\nu]\ll\big(X^{-1/27}+Y^{-1/36}\big)XY(\log XY)^{C}.$$
* The same bound holds with the roles exchanged for $X>Y$.

*Proof.*
* By Proposition 2, on these classes $[\mu\nu]=\kappa(\delta,\varepsilon)[\mu][\nu]\tilde\gamma(\mu,\nu)$, with
$$\tilde\gamma(\mu,\nu)=\mathbf 1_{(\nu,\sigma_8\mu)=1}\Big(\frac{\nu}{\sigma_5\mu}\Big)_3\Big(\frac{\nu}{\sigma_2\mu}\Big)_3^{2}.$$
  Cubic reciprocity moves $\nu$ up at the cost of a factor constant on the classes. Absorb $[\mu][\nu]$ into the coefficients.
* We apply Koymans–Rome (Compositio 160 (2024)), Prop. 4.3, with $\ell=3$, $n=6$ and modulus $F$. Their bound is $(X^{-C_2/(3n)}+Y^{-1/(6n)})XY(\log XY)^C$. We check their conditions.
* *(P1) Bimultiplicativity.* Both the indicator and the symbols are multiplicative in each variable.
* *(P2) Periodicity.* $\tilde\gamma(\mu,\cdot)$ is periodic modulo $\sigma_8\mu\cdot\sigma_5\mu\cdot\sigma_2\mu$. This divides $N(\mu)$, being a product of three distinct conjugates.
* *(P2) Non-principality.* $\xi\mapsto\tilde\gamma(\mu,\xi)$ is the character $(\cdot/\mathfrak c)_3$, $\mathfrak c=\sigma_5(\mu)\sigma_2(\mu)^2$, times a principal character. It is principal iff every exponent of $\mathfrak c$ is divisible by 3.
  * The exponent at $\mathfrak Q$ is $v_{\sigma_2\mathfrak Q}(\mu)+2v_{\sigma_5\mathfrak Q}(\mu)$.
  * So principality means $v_{\mathfrak P}(\mu)\equiv v_{\sigma_7\mathfrak P}(\mu)\pmod 3$ for all $\mathfrak P$, using $\sigma_5\sigma_2^{-1}=\sigma_7$.
  * That is, $(\mu)=\mathfrak b\,\mathfrak d^3$ with $\mathfrak b$ $H$-invariant, hence extended from $K$ (prime to 3, so unramified). Then $N(\mu)$ is a cube.
  * Take $A_{\rm bad}=\{\text{cubes}\}$.
* *(P3) The bad set is sparse.* Cubes up to $X$ number $\le X^{1/3}$, so $C_2=2/3$.
* *The case $X>Y$.* Equivariance and reciprocity give the same form with $\sigma_2$ and $\sigma_5$ exchanged, and the indicator becomes $\mathbf 1_{(\mu,\sigma_8\nu)=1}$. The checks are identical.
* *Weights.* KR assume $|a|,|b|\le1$. The divisor-bounded weights of Vinogradov's sieve cost a factor $X^{\varepsilon}$. ∎

## 4. Type I sums: field lowering

Write $\mathcal O_M=\mathbb Z\oplus\mathbb M$ with $\mathbb M=\bigoplus_{i=1}^5\mathbb Z\zeta^i$, and $\gamma=a+\beta$. For $\rho\in\sigma H$ let $\mathfrak c_\rho(\beta)$ be the part of $(\rho\beta-\beta)$ prime to 3. It is a proper divisor, since $\rho x\equiv x\pmod\lambda$.

**Proposition 4.** Let $\beta\in\mathbb M$ with $\sigma_8\beta\ne\beta$, and let $\gamma=a+\beta$ be prime to 3.
* If $\gamma$ is not prime to $\mathfrak c_{\sigma_5}\mathfrak c_{\sigma_8}$, then $[\gamma]=0$.
* Otherwise
$$[\gamma]=\kappa'\cdot\Big(\frac{a+\beta}{\mathfrak c_{\sigma_2}(\beta)}\Big)_3^{2},$$
  where $\kappa'\in\mu_9$ depends only on $\beta$ and on $\gamma\bmod81$, and $\kappa'=1$ when $\gamma\equiv1\pmod{27}$.
* Coprimality with $\mathfrak c_{\sigma_2}$ needs no separate condition: for $\mathfrak P\mid\mathfrak c_{\sigma_2}$, $\gamma\in\mathfrak P$ iff $\gamma\in\sigma_5\mathfrak P$, and $\sigma_5\mathfrak P\mid\mathfrak c_{\sigma_5}$.
* If $\sigma_8\beta=\beta$ (a rank-2 set of $\beta$), then $[\gamma]=0$ unless $\gamma$ is a unit.

*Proof.*
1. *The norm modulo $\gamma$.* $\sigma(\alpha_\gamma)=\bar u\prod_{\rho\in\sigma H}(a+\rho\beta)\equiv\bar u\prod_\rho(\rho\beta-\beta)\pmod\gamma$. This gives the vanishing statements, including the case $\sigma_8\beta=\beta$, where the product is 0.
   * For $\mathfrak P\mid\mathfrak c_{\sigma_2}$ we have $\sigma_2\gamma\equiv\gamma\pmod{\mathfrak P}$. So $\gamma\in\mathfrak P$ iff $\gamma\in\sigma_2^{-1}\mathfrak P=\sigma_5\mathfrak P$.
2. *Reciprocity.* This leaves $\prod_\rho(\gamma/\mathfrak c_\rho)_9$, times symbols of $\lambda$-powers, units and Hilbert symbols that depend only on $\gamma\bmod81$ for fixed $\beta$. These are trivial for $\gamma\equiv1\pmod{27}$, which also covers the $\lambda$-power, a ninth power locally.
3. *Lowering at $\sigma_8$.* $(\gamma/\mathfrak c_{\sigma_8})_9=1$. Here $\sigma_8\gamma\equiv\gamma\pmod{\mathfrak c_{\sigma_8}}$ and $\sigma_8\mathfrak c_{\sigma_8}=\mathfrak c_{\sigma_8}$.
   * If $\mathfrak P\ne\sigma_8\mathfrak P$, the pair contributes $(\gamma/\mathfrak P)_9\overline{(\sigma_8\gamma/\mathfrak P)_9}=1$.
   * If $\mathfrak P=\sigma_8\mathfrak P$, then $\sigma_8$ induces $y\mapsto y^{s}$ on $\mathcal O_M/\mathfrak P$ with $s^2=N\mathfrak P$ and $s\equiv-1\pmod 9$. Then $\gamma^s=\gamma$ gives $(\gamma/\mathfrak P)_9=(\gamma^{s-1})^{(s+1)/9}=1$.
4. *Pairing $\sigma_2$ with $\sigma_5$.* $\mathfrak c_{\sigma_5}=\sigma_5(\mathfrak c_{\sigma_2})$, because $\sigma_5\beta-\beta=-\sigma_5(\sigma_2\beta-\beta)$. Hence $(\gamma/\mathfrak c_{\sigma_5})_9=(\sigma_2\gamma/\mathfrak c_{\sigma_2})_9^{5}=(\gamma/\mathfrak c_{\sigma_2})_9^{5}$, and with the $\sigma_2$ factor the product is $(\gamma/\mathfrak c_{\sigma_2})_9^{6}=(\gamma/\mathfrak c_{\sigma_2})_3^{2}$. ∎

**Checks.**
* `spin9_check.py` (C): 827 pairs with $\beta\equiv0$, $a\equiv1\pmod{27}$, all with $\kappa'=1$.
* `spin9_tests.py` (T3, T4): general $\beta$ and classes mod 81, with primes of degree 1, 2 and 6 in $\mathfrak c_{\sigma_2}$ and $\mathfrak c_{\sigma_8}$, including $\mathfrak P=\sigma_8\mathfrak P$. There are no violations of either statement.

**What remains.** For a prime $\mathfrak P$ of degree 1 above $p$, $a\mapsto((a+\beta)/\mathfrak P)_3$ is a cubic Dirichlet character modulo $p$, evaluated at $a+b_{\mathfrak P}$. So for generic $\beta$ the inner type I sum becomes
$$T(\beta)=\sum_{a\in I(\beta)}\psi_\beta(a+b_\beta),\qquad|I(\beta)|\ll X^{1/6},\quad\text{modulus}\le N(\sigma_2\beta-\beta)\ll X,$$
restricted to progressions and coprimality conditions. A power saving in such sums follows from the cubic Conjecture $C_6$. $C_6$ is sufficient, not necessary.

## 5. The conditional theorem

**Conjecture $C_n$** (FU, Conj. 5.1; after FIMR, Conj. $C_n$). There is $\delta=\delta(n)>0$ such that for $Q\ge3$, $N\le Q^{1/n}$, every non-principal cubic Dirichlet character $\chi$ of modulus $q\le Q$ (not necessarily primitive), and every $\varepsilon>0$,
$$\Big|\sum_{M<a\le M+N}\chi(a)\Big|\ll_\varepsilon Q^{(1-\delta)/n+\varepsilon}\qquad\text{uniformly in }M.$$
Burgess's bound gives $C_3$ for cube-free moduli. $C_n$ is not known to follow from GRH.

**Theorem B (conditional on $C_6$ and on completing §5.2).** Assume $C_6$, and the type I bound of §5.2, which is given in outline. Then for some $\eta>0$,
$$\sum_{N\mathfrak P\le X}[\mathfrak P]\ll X^{1-\eta}.$$
Consequently the density of primes $q\equiv1\pmod9$ with $((q-1)/3)!$ a cubic residue mod $q$ is $1/3$, with a power saving. Equivalently, $\delta^1_9(E)=1/3$ for $E:y^2=x^3+16$.

### 5.1 Structure

* Vinogradov's sieve for number fields combines a type I bound with the type II bound of Proposition 3. We cite it in the form of FU, Thm. 6.1; see also FIMR Prop. 5.2 and Koymans–Milovic (Duke Math. J. 170 (2021)).
* The bound over primes is then the analogue of KU Thm. 3.8.
* The class number is 1 and the spin depends only on the ideal, so it suffices to split generators into classes modulo $F$.

### 5.2 The type I bound from $C_6$: outline

**Goal.** For $N\mathfrak m\le X^{\theta}$,
$$\sum_{\gamma\in t\mathcal D(X),\ \gamma\equiv0\ (\mathfrak m),\ \gamma\equiv\rho\ (F)}[\gamma]\ll X^{1-\delta_1}.$$
Larger $\mathfrak m$ are covered by the trivial bound $X/N\mathfrak m+X^{5/6}$.

**Setup.**
* Write $\gamma=a+\beta$ and $B=X^{1/6}$; then $|a|,|\beta_i|\ll B$.
* For fixed $\beta$, the admissible $a$ form $O(1)$ intervals (KU Lemma 3.5(2); Koymans–Milovic 2019).
* The condition $\gamma\in\mathfrak m$ restricts $a$ to one class modulo $m_0=\mathfrak m\cap\mathbb Z$, which divides $N\mathfrak m\le X^\theta$, or empties it.
* $\beta$ with $\sigma_8\beta=\beta$ contribute $\ll B^2$ (Proposition 4).

**Steps.**
1. *Coprimality.* Coprimality with $\mathfrak c_{\sigma_5}\mathfrak c_{\sigma_8}$ (which covers $\mathfrak c_{\sigma_2}$) is detected by Möbius over divisors $\mathfrak d$ of the radical. Group the divisors by $d_{\mathfrak d}:=\mathfrak d\cap\mathbb Z$; the condition $\mathfrak d\mid a+\beta$ is one class modulo $d_{\mathfrak d}$.
   * Divisors with $d_{\mathfrak d}\le D:=X^{\delta/12}$ are kept.
   * The others contribute $\ll\tau(\mathfrak c)(B/D+1)$.
2. *Exceptional $\beta$.* Put $x=\sigma_2\beta-\beta$. Then $\beta\mapsto x$ is injective on $\mathbb M$, and its image $\Lambda$ has index 3 in the trace-zero lattice $\mathcal O_M^0$ (Smith form computed by the referee). So $\Lambda\otimes\mathbb Z_p=\mathcal O_M^0\otimes\mathbb Z_p$ for $p\ne3$.
   * Let $s(\beta)$ be the product of the primes $p\ne3$ whose part of $(x)$ is not a power of a single degree-1 prime ideal. Then $x$ lies in an ideal $\mathfrak a$ of norm $\ge p^2$: either $\mathfrak P\mathfrak P'$ with $\mathfrak P\ne\mathfrak P'$, or a prime of degree $\ge2$.
   * *The index.* The index of $\Lambda\cap\mathfrak a$ in $\Lambda$ is $\ge p^2$. If $\mathfrak a\supsetneq p\mathcal O_M$, the trace imposes no condition modulo $\mathfrak a$. If $\mathfrak a=p\mathcal O_M$ ($p$ inert), the index is $p^5$.
   * *The minima.* Nonzero $y\in\mathfrak a$ have $N(y)\ge p^2$, hence Minkowski length $\ge\sqrt6\,p^{1/3}$ by AM–GM. So all successive minima of $\Lambda\cap\mathfrak a$ are $\gg p^{1/3}$.
   * *Counting.* The lattice-point bound $\#(\Gamma\cap B(R))\ll\sum_{j=0}^{5}R^j/(\lambda_1\cdots\lambda_j)$ (Davenport's lemma; the standard bound through successive minima) gives
     $$\#\{\beta:x\in\mathfrak a\}\ll B^5p^{-2}+B^4p^{-4/3}+B^3p^{-1}+B^2p^{-2/3}+Bp^{-1/3}+1.$$
   * *Large primes.* Summing over $P<p\ll B^3$, with $O(1)$ ideals for each $p$, gives $\ll B^5/P+B^4/P^{1/3}+B^3\log B$.
   * *Many small primes.* If all prime factors of $s(\beta)$ are $\le P$ but $s(\beta)>P^6$, choose $t\mid s(\beta)$ with $P^6<t\le P^7$. The same count with norm $\ge t^2$ gives $\ll B^5P^{-6}+B^4P^{-2}+B^3P^{8}$.
   * With $P=B^{\delta_0}$ ($\delta_0<1/4$), the $\beta$ with $s(\beta)>P^6=X^{\delta_0}$ number $\ll B^{5-\delta_0}=X^{5/6-\delta_0/6}$.
3. *Generic $\beta$* ($s(\beta)\le X^{\delta_0}$).
   * Split $a$ into classes modulo $s(\beta)$; on each class the $s$-part of the symbol is constant.
   * The rest is $\psi'_\beta(a+b)$, with $\psi'_\beta$ a cubic Dirichlet character of modulus $\ll X$.
   * For each kept divisor $\mathfrak d$, $a$ runs over one class modulo $\mathrm{lcm}(d_{\mathfrak d},m_0,F)$, split into $s(\beta)$ classes modulo $s(\beta)$. So there are $\le\tau(\mathfrak c)\,s(\beta)\le X^{\delta_0+\varepsilon}$ progressions in all, of moduli $R\le D\,m_0\,s\,F$.
   * Moving the part of the modulus not prime to $R$ into the class leaves a character of modulus prime to $R$.
   * If that character is principal or has modulus $\le R$, then $N(x)$ is a cube times a number $\le R\,X^{\delta_0}$ times a power of 3. Elements of $\mathcal O_M$ in the box with norm $n$ number $\le\tau_6(n)(\log B)^2$, so such $\beta$ number $\ll X^{1/3+\theta+\delta+\varepsilon}$, which is negligible.
   * Otherwise $C_6$ with $Q\asymp X$ gives $\ll X^{(1-\delta)/6+\varepsilon}$ for each progression, after the substitution $a=a_1+Rk$; the bound holds for any length $\le Q^{1/6}$.
   * So $T(\beta)\ll X^{\delta_0+\varepsilon}X^{(1-\delta)/6}+X^{\varepsilon}B/D\ll X^{1/6-\delta/12+\varepsilon}$, provided $\delta_0\le\delta/12$.
4. *Summing over $\beta$.* There are $\ll X^{5/6}$ values. The total is $\ll X^{1-\delta_1}$ with
   $$\delta_1=\min(\theta,\ \delta/12,\ \delta_0/6)-\varepsilon,$$
   for example with $\theta=\delta_0=\delta/12$.

**Status.**
* Propositions 1–4 are proved and checked as described.
* Proposition 3 rests on Koymans–Rome Prop. 4.3, whose hypotheses we verified.
* The sieve is cited.
* §5.2 is an outline: every estimate in it is elementary apart from $C_6$, but it has not been written out line by line, and the exponents are indicative.
* Theorem B is therefore **conditional on $C_6$ and on completing §5.2**.
* The lattice argument in step 2 is simpler than the corresponding part of FU (§§7–9). This is because here $\Lambda$ is a full sublattice of the trace-zero part of a Galois field, of index 3, whereas FU's lattice sits inside a non-Galois degree-8 field. It is not a simplification of their argument.

## 6. Why the method needs $C_6$ here

* *Why KU need no conjecture.* In KU ($[M:\mathbb Q]=4$), both elements of $\sigma H$ have order 2. So each $\mathfrak c_\rho$ is $\rho$-stable and descends to the fixed field of $\rho$. That is the field lowering: one factor becomes an indicator, the other a cubic symbol over $\mathbb Z[\zeta_3]$ of norm $\asymp X^{1/2}$, summed over a length $X^{1/4}$. Burgess handles that.
* *Why we do.* Here $\sigma_2$ and $\sigma_5$ have order 6, and $\mathfrak c_{\sigma_2}$ is stable under no nontrivial automorphism. Pairing $\sigma_2$ with $\sigma_5$ merges the two symbols but does not lower the conductor, which stays $\asymp X$ for length $X^{1/6}$. Burgess needs length $\ge q^{1/4}$.
* *Choosing another variable does not help.* It must be fixed by $\sigma_2$, so it must be rational. With $a\in\mathcal O_K$ the reduction depends on $\mathrm{Im}\,a$; with $a\in\mathcal O_{M^+}$ it depends on $\sigma_2a-a$.
* *Averaging over $\beta$.* A second moment over the family $\{\psi_\beta\}$ with the cubic large sieve only recovers the trivial bound. Higher moments (Heath-Brown, Israel J. Math. 120 (2000); Baier–Young) would beat it, but only for a common shift. The obstruction is the $\beta$-dependent shifts $b_\beta$, together with the progressions. This is a statement about this method, not a proof of impossibility.
* *What would suffice.* A power saving for cubic character sums of length $q^{1/6}$, even only on average over $\{\psi_\beta\}$ with their shifts, would remove $C_6$ from Theorem B.

## 7. Scope

* *Consequence.* Under $C_6$, and once §5.2 is completed, Theorem B settles the case $q\equiv1\pmod 9$ of the cube-class problem of CUBE_ROOT.md, and the case $m=9$, $E:y^2=x^3+16$ of Weston–Zaurova (their Conj. 3.1 with Prop. 3.3(4)). This case is outside KU's scope: their Conjecture 1.1 assumes $m$ coprime to $w_K$, and they exclude $\mathbb Q(\sqrt{-3})$ only for $m=3$.
* *Scope for #1073.* It does not touch the level-0 primes ($q\equiv7\pmod{27}$, case (ii) of CUBE_ROOT.md), so it changes nothing for #1073.
* *Data.* For the record, the data fit $P(c=0)=1/3$ to $0.33335\pm0.00008$ over 31.7 million primes below $4\cdot10^9$.

## Files

| file | content |
|---|---|
| `spin9_check.py`, `.log` | arithmetic in $\mathbb Z[\zeta_9]$, ninth-power symbols at degree-1 primes; checks (A) Prop. 1(a), (B) Prop. 2, (C) Prop. 4 |
| `spin9_z9.py`, `spin9_tests.py`, `.log` | symbols at primes of any degree (by the round-6 referee); T1 counterexamples to the first version of Prop. 2, T2 $\kappa$ mod 81, T3–T4 Prop. 4 for general $\beta$, T5 the corrected Prop. 2 |
