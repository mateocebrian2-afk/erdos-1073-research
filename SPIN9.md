# The cube class of ((q−1)/3)! on q ≡ 1 (mod 9): reduction to a short character sum conjecture (24 December 2026)

CUBE_ROOT.md, Corollary A2, shows that two statements are equivalent:
* the density of primes $q\equiv1\pmod9$ with $((q-1)/3)!$ a cubic residue is $1/3$;
* $\delta^1_9(E)=1/3$ for $E:y^2=x^3+16$ (Weston–Zaurova's notation, with the full set of primes).

Weston–Zaurova's Conjecture 3.1 predicts this, through their Prop. 3.3(4). The case lies outside the scope of Koymans–Uttenthal (KU, Math. Proc. Camb. Phil. Soc. 179 (2025)):
* KU treat only $m=3$, and they exclude $\mathbb Q(\sqrt{-3})$ throughout.
* KU remark that results for higher $m$ "would be conditional on short character sum conjectures".

This file carries KU's method over to our case and records exactly what is needed.

**Result.**
* The quantity is a spin symbol $[\mathfrak a]$ over $\Omega=\mathbb Q(\zeta_9)$ (Proposition 1).
* The type II (bilinear) estimate holds **unconditionally**, via the abstract large sieve of Koymans–Rome (Proposition 3).
* "Field lowering" (Proposition 4), applied to generic $\beta$ as in §5.2, reduces the type I (linear) sums to cubic Dirichlet character sums of length $\ll X^{1/6}$ to moduli $\ll X$.
* **Theorem B (unconditional reduction).** A type I bound of the shape stated in §5.1 implies that the density is $1/3$, with a power saving.
* **Proposition 5 (outline).** The short character sum Conjecture $C_6$ of Fischer–Uttenthal implies that type I bound. The proof is an outline whose only non-elementary input is $C_6$.
* **So the density $1/3$ is conditional on $C_6$ and on completing the proof of Proposition 5.**
* This method needs $C_6$ here, for a structural reason (§6). That is not an impossibility result.

## 0. Notation

* $\Omega=\mathbb Q(\zeta)$, with $\zeta=\zeta_9$; its class number is 1, and its roots of unity are $\mu_{18}$.
* $K=\mathbb Q(\omega)$, with $\omega=\zeta^3$.
* $\sigma_c:\zeta\mapsto\zeta^c$, and $H=\mathrm{Gal}(\Omega/K)=\{\sigma_1,\sigma_4,\sigma_7\}$.
* $\sigma:=\sigma_8$ is complex conjugation. Its coset is $\sigma H=\{\sigma_2,\sigma_5,\sigma_8\}$, the automorphisms restricting to conjugation on $K$.
* $\lambda=1-\zeta$, and $3=\lambda^6\cdot$unit.
* $(\cdot/\cdot)_9$ is the ninth-power residue symbol of $\Omega$ (value 0 when not coprime), and $(\cdot/\cdot)_3=(\cdot/\cdot)_9^3$.
* Every $\alpha\in\mathcal O_K$ prime to 3 has exactly one primary associate ($\equiv2\bmod3$).
* $c(q)$, the integers $L$ and $M$ with $4q=L^2+27M^2$, and $\pi$ are as in CUBE_ROOT.md.
* $F=81$.

## 1. The spin symbol

**Definition.** For an ideal $\mathfrak a\subseteq\mathcal O_\Omega$ prime to 3, let $\alpha_{\mathfrak a}\in\mathcal O_K$ be the primary generator of $N_{\Omega/K}(\mathfrak a)$, and put
$$[\mathfrak a]:=\big(\sigma(\alpha_{\mathfrak a})/\mathfrak a\big)_9\in\mu_9\cup\{0\}.$$
This is the shape used by KU and by Fischer–Uttenthal (FU, arXiv 2512.14901).

**Proposition 1.**
* (a) Let $\mathfrak P$ be a prime of degree 1 above $q\equiv1\pmod 9$. If $\mathfrak P\mid\pi$, then $[\mathfrak P]=\omega^{-c(q)}$; if $\mathfrak P\mid\bar\pi$, then $[\mathfrak P]=\omega^{c(q)}$.
* (b) Consequently
$$\sum_{N\mathfrak P\le X,\ \deg\mathfrak P=1}[\mathfrak P]=9A(X)-3T(X),$$
  where $A(X)=\#\{q\le X:q\equiv1\ (9),\ c(q)=0\}$ and $T(X)=\#\{q\le X:q\equiv1\ (9)\}$. Prime ideals of degree $\ge2$ contribute $O(X^{1/2})$.

*Proof.*
* (a) Here $N_{\Omega/K}(\mathfrak P)=(\pi)$, so $\alpha_{\mathfrak P}=\pi$ and $\sigma(\pi)=\bar\pi\equiv L\pmod\pi$.
* So $[\mathfrak P]$ is the ninth root of unity congruent to $L^{(q-1)/9}$ modulo $\mathfrak P$. That is $\chi_9(L)=\omega^{-c(q)}$ by Theorem A of CUBE_ROOT.md.
* For $\mathfrak P\mid\bar\pi$, exchange $\pi$ and $\bar\pi$.
* (b) Above each $q$ lie six primes of degree 1, three over $\pi$ and three over $\bar\pi$. Their spins add up to $6$ if $c=0$ and to $-3$ otherwise. ∎

*Check.* `spin9_check.py` (A): 859 checks of (a) on 331 distinct prime ideals above 70 primes $q$, against $c(q)$ computed from the factorial.

## 2. Twisted multiplicativity

**Proposition 2.** For ideals $\mathfrak a,\mathfrak b$ prime to 3,
$$[\mathfrak a\mathfrak b]=[\mathfrak a]\,[\mathfrak b]\,\Phi(\mathfrak a,\mathfrak b),\qquad\Phi(\mathfrak a,\mathfrak b)=\big(\sigma\alpha_{\mathfrak a}/\mathfrak b\big)_9\big(\sigma\alpha_{\mathfrak b}/\mathfrak a\big)_9.$$
For generators $\mu,\nu$ prime to 3,
$$\Phi(\mu,\nu)=\kappa\cdot\mathbf 1_{(\nu,\sigma_8\mu)=1}\cdot\Big(\frac{\sigma_5(\mu)\,\sigma_2(\mu)^2}{\nu}\Big)_3,$$
where $\kappa\in\mu_9$ depends only on $\mu$ and $\nu$ modulo 81. If $\mu\equiv\nu\equiv1\pmod{27}$, then $\kappa=1$.

*Proof.*
* *The first formula.* $\alpha_{\mathfrak a\mathfrak b}=-\alpha_{\mathfrak a}\alpha_{\mathfrak b}$, and $(-1/\cdot)_9=1$.
* *The norm of a generator.* $\sigma(\alpha_{(\mu)})=\bar u_\mu\prod_{\rho\in\sigma H}\rho(\mu)$ with $u_\mu\in\mu_6$.
* *Reciprocity.* For $x,y$ prime to each other and to 3, ninth-power reciprocity in $\Omega$ (totally complex) gives $(x/y)_9=(y/x)_9$ up to the Hilbert symbol at $\lambda$. That symbol depends only on $x,y$ modulo $\lambda^{16}\supseteq27\mathcal O_\Omega$, since $1+\lambda^{16}\mathcal O_{\Omega_\lambda}\subseteq(\Omega_\lambda^*)^9$ ($16>e\,v_3(9)+e/2=15$).
* *Galois equivariance.* $(\rho x/\rho y)_9=\rho\big((x/y)_9\big)$, and $\sigma_c$ acts on $\mu_9$ by $\zeta\mapsto\zeta^c$.
* *Applying both.* When the relevant pairs are coprime, $(\rho\nu/\mu)_9=(\rho^{-1}\mu/\nu)_9^{c(\rho)}$ up to Hilbert symbols.
* *The product.* $\prod_{\rho}\rho(\mu)\rho^{-1}(\mu)^{c(\rho)}=(\sigma_8\mu)^{9}(\sigma_5\mu)^{3}(\sigma_2\mu)^{6}$, using $\sigma_8^{-1}=\sigma_8$, $\sigma_5^{-1}=\sigma_2$ and $c=8,5,2$.
* *The factor $(\sigma_8\mu)^9$.* Its ninth-power symbol is 1 when $(\nu,\sigma_8\mu)=1$ and 0 otherwise; this gives the indicator.
* *The other common factors.* If $\nu$ shares a prime with $\sigma_5\mu$ or $\sigma_2\mu$, then both sides vanish: on the left through $(\sigma_5\nu/\mu)_9$ or $(\sigma_2\nu/\mu)_9$, on the right through the cubic symbol.
* *The unit factors.* $(\zeta/\mathfrak a)_9=\zeta^{(N\mathfrak a-1)/9}$, a function of $N\mathfrak a\bmod81$. Also $u_\mu$ depends on $N_{\Omega/K}\mu\bmod3$.
* *The case $\mu\equiv\nu\equiv1\pmod{27}$.* Then $u_\mu=u_\nu=-1$ and the Hilbert symbols are trivial. ∎

The $\sigma_8$ part of the twist reduces to a coprimality condition: an automorphism of order 2 gives no oscillation. The oscillating twist comes from $\{\sigma_2,\sigma_5=\sigma_2^{-1}\}$, because $c(\sigma_2)=2\ne\pm1$. Note also $\Phi(\mu,\nu)=\Phi(\nu,\mu)$.

**Checks.**
* `spin9_check.py` (B): 60 pairs $\mu,\nu\equiv1\pmod{27}$ with coprime norms.
* `spin9_tests.py`, written by the round-6 referee:
  * (T1) counterexamples to the first version of this proposition, which lacked the indicator;
  * (T2) $\kappa$ constant on general classes modulo 81;
  * (T5) the corrected formula on 80 pairs, 42 with norms sharing a prime and 13 with $(\nu,\sigma_8\mu)\ne1$.
* `spin9_tests2.py` (P2c), written by the round-7 referee: 60 pairs sharing a prime ideal.

## 3. Type II sums (unconditional)

**Proposition 3.**
* Let $\mathcal D$ be a fundamental domain for the free part of $\mathcal O_\Omega^*$, as in Koymans–Rome. Let $\mathcal D(X)$ be its elements of norm $\le X$, and let $t_1,t_2\in\mu_{18}$.
* Fix invertible classes $\delta,\varepsilon\bmod F$, and coefficients $|a_\mu|,|b_\nu|\le1$.
* Then for $2\le X\le Y$,
$$\sum_{\substack{\mu\in t_1\mathcal D(X)\\ \mu\equiv\delta\ (F)}}\sum_{\substack{\nu\in t_2\mathcal D(Y)\\ \nu\equiv\varepsilon\ (F)}}a_\mu b_\nu\,[\mu\nu]\ll\big(X^{-1/27}+Y^{-1/36}\big)XY(\log XY)^{C}.$$
* The same bound holds with the roles of $X$ and $Y$ exchanged.

*Proof.*
* By Proposition 2, on these classes $[\mu\nu]=\kappa(\delta,\varepsilon)[\mu][\nu]\tilde\gamma(\mu,\nu)$, with
$$\tilde\gamma(\mu,\nu)=\mathbf 1_{(\nu,\sigma_8\mu)=1}\Big(\frac{\nu}{\sigma_5\mu}\Big)_3\Big(\frac{\nu}{\sigma_2\mu}\Big)_3^{2}.$$
  Cubic reciprocity moves $\nu$ up at the cost of a factor constant on the classes. Absorb $[\mu][\nu]$ into the coefficients.
* We apply Koymans–Rome (Compositio 160 (2024)), Prop. 4.3, with $\ell=3$, $n=6$ and modulus $F$. Their bound is $(X^{-C_2/(3n)}+Y^{-1/(6n)})XY(\log XY)^C$. We check their conditions.
* *(P1) Multiplicativity.* The kernel is multiplicative in each variable.
* *(P2) Periodicity.* $\tilde\gamma(\mu,\cdot)$ is periodic modulo $\sigma_8\mu\cdot\sigma_5\mu\cdot\sigma_2\mu$, which divides $N(\mu)$.
* *(P2) Non-principality.* $\xi\mapsto\tilde\gamma(\mu,\xi)$ is the character $(\cdot/\mathfrak c)_3$, $\mathfrak c=\sigma_5(\mu)\sigma_2(\mu)^2$, times a principal character. It is principal iff every exponent of $\mathfrak c$ is divisible by 3.
  * The exponent at $\mathfrak Q$ is $v_{\sigma_2\mathfrak Q}(\mu)+2v_{\sigma_5\mathfrak Q}(\mu)$.
  * So principality means $v_{\mathfrak P}(\mu)\equiv v_{\sigma_7\mathfrak P}(\mu)\pmod 3$ for all $\mathfrak P$, using $\sigma_5\sigma_2^{-1}=\sigma_7$.
  * That is, $(\mu)=\mathfrak b\,\mathfrak d^3$ with $\mathfrak b$ $H$-invariant, hence extended from $K$ (prime to 3, so unramified). Then $N(\mu)$ is a cube.
  * Otherwise the sum of $\tilde\gamma(\mu,\xi)$ over a full period with $(\xi,F)=1$ vanishes. Take $A_{\rm bad}=\{\text{cubes}\}$.
* *(P3) The bad set is sparse.* Cubes up to $X$ number $\le X^{1/3}$, so $C_2=2/3$.
* *The case $X>Y$.* Since $\Phi(\mu,\nu)=\Phi(\nu,\mu)$, the kernel as a function of $\mu$ for fixed $\nu$ has the same form with $\mu$ and $\nu$ swapped: $\mathbf 1_{(\mu,\sigma_8\nu)=1}(\mu/\sigma_5\nu)_3(\mu/\sigma_2\nu)_3^2$. The checks are identical. ∎

*Checks.* `spin9_tests2.py` (P3), by the round-7 referee:
* for five $\mu=b\,d^3$ with $b\in\mathbb Z[\omega]$, the kernel is trivial;
* for five random $\mu$ whose norm is not a cube, it takes all three values.

KR's theorem itself is not checked numerically.

## 4. Type I sums: field lowering

Write $\mathcal O_\Omega=\mathbb Z\oplus\mathbb M$ with $\mathbb M=\bigoplus_{i=1}^5\mathbb Z\zeta^i$, and $\gamma=a+\beta$. For $\rho\in\sigma H$ let $\mathfrak c_\rho(\beta)$ be the part of $(\rho\beta-\beta)$ prime to 3. It is a proper divisor, since $\rho x\equiv x\pmod\lambda$.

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
2. *Reciprocity.* This leaves $\prod_\rho(\gamma/\mathfrak c_\rho)_9$, times a power of $(\lambda/\gamma)_9$, unit symbols and Hilbert symbols. For fixed $\beta$ these depend only on $\gamma\bmod81$.
   * When $\gamma\equiv1\pmod{27}$, $\gamma$ is a ninth power in $\Omega_\lambda$. So the Hilbert symbols with $\gamma$ are trivial, and with them $(\lambda/\gamma)_9$.
3. *Lowering at $\sigma_8$.* $(\gamma/\mathfrak c_{\sigma_8})_9=1$. Here $\sigma_8\gamma\equiv\gamma\pmod{\mathfrak c_{\sigma_8}}$ and $\sigma_8\mathfrak c_{\sigma_8}=\mathfrak c_{\sigma_8}$.
   * If $\mathfrak P\ne\sigma_8\mathfrak P$, the pair contributes $(\gamma/\mathfrak P)_9\overline{(\sigma_8\gamma/\mathfrak P)_9}=1$.
   * If $\mathfrak P=\sigma_8\mathfrak P$ (degree 2 or 6), then $\sigma_8$ induces $y\mapsto y^{s}$ on $\mathcal O_\Omega/\mathfrak P$ with $s^2=N\mathfrak P$ and $s\equiv-1\pmod 9$. Then $\gamma^s=\gamma$ gives $(\gamma/\mathfrak P)_9=(\gamma^{s-1})^{(s+1)/9}=1$.
4. *Pairing $\sigma_2$ with $\sigma_5$.* $\mathfrak c_{\sigma_5}=\sigma_5(\mathfrak c_{\sigma_2})$, because $\sigma_5\beta-\beta=-\sigma_5(\sigma_2\beta-\beta)$. Hence $(\gamma/\mathfrak c_{\sigma_5})_9=(\sigma_2\gamma/\mathfrak c_{\sigma_2})_9^{5}=(\gamma/\mathfrak c_{\sigma_2})_9^{5}$, and with the $\sigma_2$ factor the product is $(\gamma/\mathfrak c_{\sigma_2})_9^{6}=(\gamma/\mathfrak c_{\sigma_2})_3^{2}$. ∎

**Checks.**
* `spin9_check.py` (C): 827 pairs with $\beta\equiv0$, $a\equiv1\pmod{27}$, all with $\kappa'=1$.
* `spin9_tests.py` (T3, T4): general $\beta$ and classes mod 81. In these tests $\mathfrak c_{\sigma_2}$ and $\mathfrak c_{\sigma_8}$ contain primes of degree 1 and 6, and $\mathfrak c_{\sigma_8}$ also contains primes of degree 2 (so $\mathfrak P=\sigma_8\mathfrak P$ occurs); no primes of degree 3 occur. There are no violations.
* `spin9_tests2.py` (P4r): real $\beta$, 792 non-unit $\gamma$, all with $[\gamma]=0$.

**What remains.** For a prime $\mathfrak P$ of degree 1 above $p$, $a\mapsto((a+\beta)/\mathfrak P)_3$ is a cubic Dirichlet character modulo $p$, evaluated at $a+b_{\mathfrak P}$. Primes of higher degree, or several primes above one $p$, do not give a Dirichlet character in $a$; §5.2 step 2 shows that such $\beta$ are rare. So for generic $\beta$ the inner type I sum becomes
$$T(\beta)=\sum_{a\in I(\beta)}\psi_\beta(a+b_\beta),\qquad|I(\beta)|\ll X^{1/6},\quad\text{modulus}\le N(\sigma_2\beta-\beta)\ll X,$$
restricted to progressions and coprimality conditions. $C_6$ is sufficient for a power saving in such sums, but not necessary.

## 5. The conditional theorem

**Conjecture $C_n$** (FU, Conj. 5.1; after FIMR, Conj. $C_n$). There is $\delta=\delta(n)>0$ such that for $Q\ge3$, $N\le Q^{1/n}$, every non-principal cubic Dirichlet character $\chi$ of modulus $q\le Q$ (not necessarily primitive), and every $\varepsilon>0$,
$$\Big|\sum_{u<a\le u+N}\chi(a)\Big|\ll_\varepsilon Q^{(1-\delta)/n+\varepsilon}\qquad\text{uniformly in }u.$$
Burgess's bound gives $C_3$ for cube-free moduli. $C_n$ is not known to follow from GRH.

### 5.1 The sieve

We use the sieve in the form of FU, Thm. 6.1, which is FIMR Prop. 5.2. For coefficients $a_{\mathfrak a}$ of absolute value $\le1$ on the ideals of $\Omega$:
* **(Type I)** suppose $A_{\mathfrak m}(X):=\sum_{N\mathfrak a\le X,\ \mathfrak m\mid\mathfrak a}a_{\mathfrak a}\ll X^{1-\vartheta+\varepsilon}$ uniformly in all ideals $\mathfrak m$;
* **(Type II)** suppose $B(M,N):=\sum_{N\mathfrak a\le M}\sum_{N\mathfrak b\le N}v_{\mathfrak a}w_{\mathfrak b}a_{\mathfrak a\mathfrak b}\ll(M+N)^{\theta}(MN)^{1-\theta+\varepsilon}$ for all $|v|,|w|\le1$.

Then $\sum_{N\mathfrak p\le X}a_{\mathfrak p}\ll X^{1-\vartheta\theta/(2+\theta)+\varepsilon}$.

**Theorem B (reduction).** Suppose that for some $\theta_0,\vartheta>0$ and every $\varepsilon>0$:
* for $N\mathfrak m\le X^{\theta_0}$, all $t\in\mu_{18}$ and all invertible $\rho\bmod F$,
$$\sum_{\gamma\in t\mathcal D(X),\ \gamma\equiv0\ (\mathfrak m),\ \gamma\equiv\rho\ (F)}[\gamma]\ll X^{1-\vartheta+\varepsilon}.\tag{I}$$

Then $\sum_{N\mathfrak P\le X}[\mathfrak P]\ll X^{1-\eta}$ for every $\eta<\min(\vartheta,\theta_0)/73$. Consequently the density of primes $q\equiv1\pmod9$ with $((q-1)/3)!$ a cubic residue is $1/3$, with a power saving.

*Proof.*
* Take $a_{\mathfrak a}=[\mathfrak a]$.
* Each ideal prime to 3 has exactly 18 generators in $\bigcup_t t\mathcal D$. Splitting these generators into classes modulo $F$ turns (I) into the type I hypothesis for $N\mathfrak m\le X^{\theta_0}$.
* For larger $\mathfrak m$, the trivial bound $\#\{\mathfrak a:\mathfrak m\mid\mathfrak a,\ N\mathfrak a\le X\}\ll X/N\mathfrak m\le X^{1-\theta_0}$ suffices. So the type I hypothesis holds with exponent $\min(\vartheta,\theta_0)$.
* Proposition 3, summed over the $O(1)$ pairs of classes and roots of unity, gives $B(M,N)\ll MN\min(M,N)^{-1/36}(\log)^C$. Since $\min(M,N)^{-1/36}MN\le(M+N)^{1/36}(MN)^{35/36}$, this is the type II hypothesis with $\theta=1/36$.
* The sieve gives the exponent $1-\vartheta'\cdot\frac{1/36}{2+1/36}=1-\vartheta'/73$, where $\vartheta'=\min(\vartheta,\theta_0)$.
* Proposition 1(b) converts the result into the density. ∎

**Proposition 5 (outline; conditional on $C_6$).** $C_6$ implies (I) with $\theta_0=\delta/12$ and $\vartheta=\delta/72$, where $\delta=\delta(6)$.

**Corollary.** Assume $C_6$ and the completed proof of Proposition 5. Then the density is $1/3$, and $\sum[\mathfrak P]\ll X^{1-\delta/5256+\varepsilon}$ (since $72\cdot73=5256$).

### 5.2 Outline of the proof of Proposition 5

**Setup.**
* Write $\gamma=a+\beta$ and $B=X^{1/6}$; then $|a|,|\beta_i|\ll B$.
* For fixed $\beta$, the set of $a\in\mathbb R$ with $a+\beta\in t\mathcal D(X)$ is a union of $O(1)$ intervals.
  * Membership in $\mathcal D$ is given by finitely many linear inequalities in the $\log|a+\beta^{(j)}|^2$ ($j=1,2,3$, one embedding from each conjugate pair).
  * The derivative of each such linear combination is a rational function of $a$ of bounded degree, so it has $O(1)$ monotone pieces.
  * The norm condition is a polynomial inequality of degree 6 in $a$.
  * This is the analogue for $\Omega$ of KU Lemma 3.5(2).
* The condition $\gamma\in\mathfrak m$ restricts $a$ to one class modulo $m_0=\mathfrak m\cap\mathbb Z$, which divides $N\mathfrak m\le X^{\theta_0}$, or empties it.
* $\beta$ with $\sigma_8\beta=\beta$ contribute only units $\gamma$, so $O((\log X)^2)$ (Proposition 4).

**Steps.**
1. *Coprimality.* Coprimality with $\mathfrak c_{\sigma_5}\mathfrak c_{\sigma_8}$ (which covers $\mathfrak c_{\sigma_2}$) is detected by Möbius over divisors $\mathfrak d$ of the radical. Group the divisors by $d_{\mathfrak d}:=\mathfrak d\cap\mathbb Z$; the condition $\mathfrak d\mid a+\beta$ is one class modulo $d_{\mathfrak d}$.
   * Divisors with $d_{\mathfrak d}\le\Delta:=X^{\delta/12}$ are kept.
   * The others contribute $\ll\tau(\mathfrak c)(B/\Delta+1)$ for each $\beta$, so $\ll X^{1-\delta/12+\varepsilon}$ in total.
2. *Exceptional $\beta$.* Put $x=\sigma_2\beta-\beta$. Then $\beta\mapsto x$ is injective on $\mathbb M$, and its image $\Lambda$ has index 3 in the trace-zero lattice $\mathcal O_\Omega^0$ (Smith form $1,1,1,1,3$). So $\Lambda\otimes\mathbb Z_p=\mathcal O_\Omega^0\otimes\mathbb Z_p$ for $p\ne3$.
   * Let $s(\beta)$ be the product of the primes $p\ne3$ whose part of $(x)$ is not a power of a single degree-1 prime ideal. Then $x$ lies in an ideal $\mathfrak a$ of norm $\ge p^2$: either $\mathfrak P\mathfrak P'$ with $\mathfrak P\ne\mathfrak P'$, or a prime of degree $\ge2$.
   * *The index.* The index of $\Lambda\cap\mathfrak a$ in $\Lambda$ is $\ge p^2$. If $\mathfrak a\supsetneq p\mathcal O_\Omega$, the trace imposes no condition modulo $\mathfrak a$. If $\mathfrak a=p\mathcal O_\Omega$ ($p$ inert), the index is $p^5$.
   * *The minima.* Nonzero $y\in\mathfrak a$ have $N(y)\ge p^2$, hence Minkowski length $\ge\sqrt6\,p^{1/3}$ by AM–GM. So all successive minima of $\Lambda\cap\mathfrak a$ are $\gg p^{1/3}$.
   * *Counting.* The standard bound $\#(\Gamma\cap B(R))\ll\sum_{j=0}^{5}R^j/(\lambda_1\cdots\lambda_j)$ (it follows, e.g., from Henk, Rend. Circ. Mat. Palermo (2) Suppl. 70 (2002)) gives
     $$\#\{\beta:x\in\mathfrak a\}\ll B^5p^{-2}+B^4p^{-4/3}+B^3p^{-1}+B^2p^{-2/3}+Bp^{-1/3}+1.$$
   * *Large primes.* Summing over $P<p\ll B^3$, with $O(1)$ ideals for each $p$, gives $\ll B^5/P+B^4/P^{1/3}+B^3\log B$.
   * *Many small primes.* If all prime factors of $s(\beta)$ are $\le P$ but $s(\beta)>P^6$, choose $t\mid s(\beta)$ with $P^6<t\le P^7$. The same count with norm $\ge t^2$, summed over $t$ and over the $\ll t^{\varepsilon}$ ideals for each $t$, gives
     $$\ll\big(B^5P^{-6}+B^4P^{-2}+B^3\log P+B^2P^{7/3}+BP^{14/3}+P^7\big)P^{\varepsilon}.$$
   * With $P=B^{\delta_0}$ and $0<\delta_0<1/4$, the $\beta$ with $s(\beta)>P^6=X^{\delta_0}$ number $\ll B^{5-\delta_0+\varepsilon}$. They contribute $\ll X^{1-\delta_0/6+\varepsilon}$.
3. *Generic $\beta$* ($s(\beta)\le X^{\delta_0}$).
   * *Progressions.* For each kept divisor $\mathfrak d$, $a$ runs over one class modulo $\mathrm{lcm}(d_{\mathfrak d},m_0,F)$, split into $s(\beta)$ classes modulo $s(\beta)$. Each $p\mid s(\beta)$ gives a symbol depending only on $a\bmod p$, since $(\cdot/\mathfrak P^k)_3=(\cdot/\mathfrak P)_3^k$. So the $s$-part is constant on each class.
   * There are $\le\tau(\mathfrak c)\,s(\beta)\le X^{\delta_0+\varepsilon}$ progressions, of moduli $R\le\Delta\,m_0\,s(\beta)\,F$.
   * *The remaining character.* On each progression the rest is $\psi'_\beta(a+b)$, with $\psi'_\beta$ a cubic Dirichlet character of modulus $\ll X$. Moving the part of its modulus that is not prime to $R$ into the class leaves a character $\psi''$ of modulus $q''$ prime to $R$.
   * *Non-principal $\psi''$.* Substitute $a=a_1+Rk$. Then $C_6$ with $Q\asymp X$ gives $\ll X^{(1-\delta)/6+\varepsilon}$ for each progression; it applies to any length $\le Q^{1/6}$.
   * *Principal $\psi''$.* Then every prime $p\nmid3R$ appears in $(x)$ with exponent divisible by 3. Primes dividing $R$ contribute at most $p^2$ to the cube-free part. So the cube-free part of $N(x)/3^{k}$ is at most $R^2\le X^{2(\delta/12+\theta_0+\delta_0)+\varepsilon}$, uniformly in $\beta$.
     * Elements of $\mathcal O_\Omega$ in the box with norm $n$ number $\le\tau_6(n)(\log B)^2$. So such $\beta$ number $\ll X^{1/3+(4/3)(\delta/12+\theta_0+\delta_0)+\varepsilon}$.
     * Each contributes $\le B$, which is negligible.
     * Fischer–Uttenthal (their Remark 9.9) point out that in earlier works the modulus absorbed in this count can depend on $\beta$; we have not examined their remark in detail. Here the truncation at $\Delta$ makes the bound uniform.
   * *Result.* $T(\beta)\ll X^{\delta_0+\varepsilon}X^{(1-\delta)/6}+X^{\varepsilon}B/\Delta\ll X^{1/6-\delta/12+\varepsilon}$, provided $\delta_0\le\delta/12$.
4. *Summing over $\beta$.* There are $\ll X^{5/6}$ values of $\beta$. With $\theta_0=\delta_0=\delta/12$, the total is
   $$\ll X^{1-\delta/12+\varepsilon}+X^{1-\delta_0/6+\varepsilon}+X^{1/2+\delta/3+\varepsilon}\ll X^{1-\delta/72+\varepsilon}.$$

**Status.**
* Propositions 1–4 and Theorem B are proved. Proposition 3 and Theorem B rest on Koymans–Rome Prop. 4.3 and FU Thm. 6.1, whose hypotheses we checked.
* Propositions 1, 2 and 4 are checked numerically, and the principality criterion in Proposition 3 is spot-checked.
* Proposition 5 is an outline. Every estimate in it is elementary apart from $C_6$, but it has not been written out line by line.
* The lattice argument in step 2 is simpler than the corresponding part of FU (§§7–9). This is because here $\Lambda$ is a full sublattice, of index 3, of the trace-zero part of $\mathcal O_\Omega$. In FU the corresponding lattices (their Lemma 9.5) are far from full rank in the fields that contain them. This is a structural difference, not a simplification of their argument.

## 6. Why this method needs $C_6$ here

* *Why KU need no conjecture.* In KU ($[\Omega:\mathbb Q]=4$ there), both elements of $\sigma H$ have order 2. So each $\mathfrak c_\rho$ is $\rho$-stable and descends to the fixed field of $\rho$. That is the field lowering: one factor becomes an indicator, the other a cubic symbol over $\mathbb Z[\zeta_3]$ of norm $\asymp X^{1/2}$, summed over a length $X^{1/4}$. Burgess handles that.
* *Why we do.* Here $\sigma_2$ and $\sigma_5$ have order 6, and for generic $\beta$ the ideal $\mathfrak c_{\sigma_2}$ is stable under no nontrivial automorphism. Pairing $\sigma_2$ with $\sigma_5$ merges the two symbols but does not lower the conductor, which stays $\asymp X$ for length $X^{1/6}$. Burgess needs length $\ge q^{1/4}$.
* *Another variable.* Within this one-variable field-lowering reduction, choosing another variable does not help. It must be fixed by $\sigma_2$, so it must be rational. With $a\in\mathcal O_K$ the reduction depends on $\mathrm{Im}\,a$; with $a\in\mathcal O_{\Omega^+}$ it depends on $\sigma_2a-a$. Sums in several variables, such as character sums of binary forms, were not examined.
* *Averaging over $\beta$.* The $\beta$-dependent shifts $b_\beta$, together with the progressions, prevent even a direct application of the cubic large sieve (a second moment) to the family $\{\psi_\beta\}$. With a common shift, higher moments would beat the trivial bound. The relevant references are Heath-Brown, "Kummer's conjecture for cubic Gauss sums", Israel J. Math. 120 (2000) 97–124, and Baier–Young, "Mean values with cubic characters", J. Number Theory 130 (2010) 879–903.
* *What would suffice.* A power saving for cubic character sums of length $q^{1/6}$, even only on average over $\{\psi_\beta\}$ with their shifts, would remove $C_6$.

## 7. Scope

* *Consequence.* Under $C_6$, and once the proof of Proposition 5 is completed, this settles the case $q\equiv1\pmod 9$ of the cube-class problem of CUBE_ROOT.md, which is the instance $\delta^1_9(E)=1/3$ of Weston–Zaurova's Conjecture 3.1 for $E:y^2=x^3+16$.
* *The general conjecture.* WZ state Conjecture 3.1 more generally, for Chebotarev subsets; those would need Chebotarev weights, as in KU Thm. 3.8.
* *Why this case is not covered by KU.* KU's Conjecture 1.1 restricts WZ to $\gcd(m,w_K)=1$. WZ's own Conjecture 3.1 has no such restriction, which is why their Prop. 3.3(4) covers $m=9$.
* *Scope for #1073.* It does not touch the level-0 primes ($q\equiv7\pmod{27}$, case (ii) of CUBE_ROOT.md), so it changes nothing for #1073.
* *Data.* For the record, the data fit $P(c=0)=1/3$ to $0.33335\pm0.00008$ over 31.7 million primes below $4\cdot10^9$.

## References

* KU: P. Koymans, P. V. Uttenthal, Math. Proc. Cambridge Philos. Soc. 179 (2025) 519–539 (arXiv 2407.15644).
* FU: M. Fischer, P. V. Uttenthal, *The spin of prime ideals and level-raising of even Galois representations*, arXiv 2512.14901.
* KR: P. Koymans, N. Rome, Compositio Math. 160 (2024) (arXiv 2211.05911).
* FIMR: J. Friedlander, H. Iwaniec, B. Mazur, K. Rubin, *The spin of prime ideals*, Invent. Math. 193 (2013) (arXiv 1110.6331).
* Koymans–Milovic: *Spins of prime ideals and the negative Pell equation $x^2-2py^2=-1$*, Compositio Math. 155 (2019); *Joint distribution of spins*, Duke Math. J. 170 (2021).
* Weston–Zaurova: on the residuosity of $a_p$ of CM elliptic curves (see CUBE_ROOT.md for the full reference).
* Heath-Brown (2000) and Baier–Young (2010), as in §6; Henk (2002), as in §5.2.

## Files

| file | content |
|---|---|
| `spin9_check.py`, `.log` | arithmetic in $\mathbb Z[\zeta_9]$, ninth-power symbols at degree-1 primes; checks (A) Prop. 1(a), (B) Prop. 2, (C) Prop. 4 |
| `spin9_z9.py`, `spin9_tests.py`, `.log` | symbols at primes of any degree (by the round-6 referee); T1 counterexamples to the first version of Prop. 2, T2 $\kappa$ mod 81, T3–T4 Prop. 4 for general $\beta$, T5 the corrected Prop. 2 |
| `spin9_tests2.py`, `.log` | by the round-7 referee: Prop. 2 with a shared prime ideal, the principality criterion of Prop. 3, Prop. 4 for real $\beta$ |
