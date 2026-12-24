# The cube root of ((q−1)/3)! (24 December 2026)

The conditional answer **no** to #1073 runs through the doubly forced family W×T (JACOBI_FAMILY.md, Theorem 2). For it one needs $\big(\tfrac{q-1}3\big)!\equiv1\pmod q$ for the level-0 primes $q=(27s^2+1)/4$ for which $p=(9s^2+1)/2$ is also prime. This file studies the cube class of $((q-1)/3)!$ as a problem in its own right, over all primes $q\equiv1\pmod 3$.

**Summary.**
* The problem splits in two according to $q\bmod 9$.
* **Case (i), $q\equiv1\pmod9$.** Jacobi's congruence gives at once $c(q)=-\log\chi_9(L)$, a ninth-power residue symbol (Theorem A). With two classical cubic-reciprocity lemmas this becomes $c(q)\equiv2M-\log\chi_9(M)$.
  * This is explicit on three thin sets: where $M$, $(L-9M)/2$ or $(L+9M)/2$ is a perfect cube.
  * Through the curve $y^2=x^3+16$, the statement "the density of $c(q)=0$ is $1/3$" is equivalent to a case of the Weston–Zaurova conjecture that is open, as far as we know.
* **Case (ii), $q\equiv4,7\pmod9$,** which contains every level-0 prime. Here (0) leaves $c(q)$ undetermined, and numerically $c$ is not a function of $(L,M)$ modulo 9, 27 or 81. Stickelberger's congruence identifies it with the cube class of the $\mathfrak P$-adic leading coefficient of the cubic Gauss sum. This is a reformulation, not a reduction, and we know of no method for it.
* All computations are consistent with equidistribution of $c(q)=0$ at density $1/3$. They cover all 108,339 primes $q\equiv1\pmod3$ below $3\cdot10^6$, 31.7 million primes $q\equiv1\pmod9$ below $4\cdot10^9$, and all 1,128 level-0 primes below $1.005\cdot10^9$.

## 0. Notation and background

* $q\ge7$ is a prime with $q\equiv1\pmod3$, and $m=\frac{q-1}3$, which is even.
* Write $4q=L^2+27M^2$ with $L\equiv1\pmod3$ and $M>0$. This representation is unique.
* $\omega=\frac{-1+\sqrt{-3}}2$ and $\pi=\frac{L+3M\sqrt{-3}}2=a+b\omega$, where $a=\frac{L+3M}2$ and $b=3M$.
  * $a$ is an integer, since $L\equiv M\pmod 2$.
  * $a\equiv2$ and $b\equiv0\pmod3$, so $\pi$ is primary.
  * $N\pi=a^2-ab+b^2=q$.
* $\chi=\chi_\pi=(\cdot/\pi)_3$, so that $\chi(x)\in\{1,\omega,\omega^2\}$ and $\chi(x)\equiv x^{m}\pmod\pi$. Write $\log\omega^k=k\in\mathbb Z/3$.
* The **cube class** is $c(q)=\log\chi(m!)$.
  * $c(q)=0$ exactly when $m!$ is a cubic residue mod $q$.
  * Replacing $M$ by $-M$ (that is, $\pi$ by $\bar\pi$) changes $c$ into $-c$, so only the event $c=0$ is intrinsic.
  * For level-0 primes ($L=1$) we have $m!^3\equiv1$ and $9\nmid q-1$, so $c(q)=0\iff m!\equiv1$.

**Jacobi's congruence.** Jacobi (1837) proved $\binom{2m}m\equiv-L\pmod q$ (Berndt–Evans–Williams, *Gauss and Jacobi Sums*, Ch. 9). Since $2m+j\equiv-(m+1-j)$, we have $(3m)!\equiv(2m)!\,(-1)^m m!\pmod q$. With Wilson's theorem this gives $(2m)!\equiv-1/m!$, and therefore
$$m!^3\equiv1/L\pmod q.\tag{0}$$
`cuberoot.c` checks (0) for all primes below $3\cdot10^6$.

**What is known.**
* Cosgrave and Dilcher (Math. Comp. 86 (2017) 899–933; Cosgrave, Punjab Univ. J. Math. 50 (2018)) study the multiplicative order of $m!$. Their "level-0 Jacobi primes" $q=27X^2+27X+7$ are the primes with $\operatorname{ord}_q(m!)\in\{1,3\}$. They do not decide between 1 and 3.
* Cosgrave's notes for a talk at Trinity College Dublin (9 Feb 2005, johnbcosgrave.com archive) list some primes with $m!\equiv1$ (3571, 4219, 13669, …), in agreement with our data.
* Proposition C of JACOBI_FAMILY.md gives a Bernoulli-number criterion for level-0 primes.
* We found no result on the distribution of $c(q)$.

## 1. Lemmas

Lemmas 1 and 2 are classical; we give the proofs for completeness. Lemma 4 is presumably known, but we found no reference; it came out of the adversarial review.

**Lemma 1.** If $\ell\ne3$ is a prime dividing $M$, then $\chi(\ell)=1$.

This belongs to Jacobi's criteria for the cubic residuacity of divisors of $L$ and $M$; compare Lemmermeyer, *Reciprocity Laws*, Ch. 7.

*Proof.*
* $\pi-\bar\pi=3M\sqrt{-3}\equiv0\pmod\ell$, so $\pi\equiv\bar\pi\pmod\ell$. Also $\ell\nmid\pi$: otherwise $\ell^2\mid N\pi=q$.
* *Case $\ell\equiv2\pmod3$.* This includes $\ell=2$.
  * $\ell$ is a primary prime of $\mathbb Z[\omega]$. By cubic reciprocity $\chi(\ell)=(\pi/\ell)_3$.
  * In $\mathbb Z[\omega]/\ell\cong\mathbb F_{\ell^2}$, conjugation is the Frobenius $x\mapsto x^\ell$, because $\bar\omega=\omega^\ell$.
  * So $\pi^\ell\equiv\bar\pi\equiv\pi$, i.e. $\pi\bmod\ell$ lies in $\mathbb F_\ell^*$.
  * Hence $(\pi/\ell)_3\equiv(\pi^{\ell-1})^{(\ell+1)/3}=1$.
* *Case $\ell\equiv1\pmod3$.*
  * Write $\ell=\lambda\bar\lambda$ with $\lambda$ primary.
  * Then $\chi(\ell)=(\pi/\lambda)_3(\pi/\bar\lambda)_3$, and $(\pi/\bar\lambda)_3=\overline{(\bar\pi/\lambda)_3}=\overline{(\pi/\lambda)_3}$.
  * So the product is 1. ∎

**Lemma 2.** $\chi(3)=\omega^{2M}$. In particular, 3 is a cubic residue iff $3\mid M$.

This is an exercise in Ireland–Rosen, Ch. 9.

*Proof.*
* Write $\pi=(3u-1)+3v\omega$ with $v=M$.
* The supplementary laws give $(\omega/\pi)_3=\omega^{u+v}$ and $((1-\omega)/\pi)_3=\omega^{2u}$.
* Since $3=-\omega^2(1-\omega)^2$, we get $\chi(3)=\omega^{2(u+v)+4u}=\omega^{2v}$. ∎

`cube_checks.py` checks both supplementary laws in this convention for all 8,988 primes $q\equiv1\pmod 3$ below $2\cdot10^5$. `cuberoot.c` checks Lemma 2 for all 108,339 primes below $3\cdot10^6$.

**Corollary 3.** Every prime factor of $M$ is a cubic residue mod $q$, so $M$ is a cube mod $q$. From $\pi\equiv0$ we get
$$L\equiv-3M\sqrt{-3}=M(\sqrt{-3})^3\pmod\pi,$$
so $L$ is a cube. This is consistent with (0). `ell_test.c` checked 1,289,794 pairs $(q,\ell)$ with $\ell\mid M$ and $q<2\cdot10^7$, with no exception.

**Lemma 4.** Put $n_\pm=\frac{L\mp9M}2$. Then
$$q=n_+^2+9Mn_++27M^2\qquad\text{and}\qquad\bar\pi+\omega\pi=-\omega^2n_+.$$
For a prime $\ell\mid n_+$, $\chi(\ell)=\omega^{h(\ell)}$. Here $h:(\mathbb Z/9)^*\to\mathbb Z/3$ is the homomorphism with $h(\pm1)=0$ and $h(2)=1$: explicitly $h(\ell)=\frac{\ell+1}3$ for $\ell\equiv2\pmod3$ and $h(\ell)=-\frac{\ell-1}3$ for $\ell\equiv1\pmod 3$. For a prime $\ell\mid n_-$, $\chi(\ell)=\omega^{-h(\ell)}$.

*Proof.*
* The two identities are direct computations.
* If $\ell\mid n_+$, then $\bar\pi\equiv-\omega\pi\pmod\ell$, and $\ell\ne3$ because $3\nmid n_+$.
* *Case $\ell\equiv2\pmod3$.* As in Lemma 1, $\pi^{\ell-1}\equiv-\omega$. So $(\pi/\ell)_3\equiv(-\omega)^{(\ell+1)/3}$. This is congruent to $\omega^{(\ell+1)/3}$: for odd $\ell$, $(\ell+1)/3$ is even, and for $\ell=2$, $-1\equiv1$.
* *Case $\ell\equiv1\pmod3$.* $(\pi/\bar\lambda)_3=\overline{(-\omega\pi/\lambda)_3}$, so $\chi(\ell)=\overline{(\omega/\lambda)_3}=\omega^{-(\ell-1)/3}$.
* *The case $n_-$.* Replacing $M$ by $-M$ exchanges $\pi\leftrightarrow\bar\pi$, $\chi\leftrightarrow\bar\chi$ and $n_+\leftrightarrow n_-$. ∎

## 2. Case (i): $q\equiv1\pmod 9$

For an element $x$ that is a cube mod $q$, put $\chi_9(x)=x^{(q-1)/9}\bmod\pi$. Its cube is $\chi(x)=1$, so $\chi_9(x)\in\{1,\omega,\omega^2\}$. Moreover $\chi_9$ is multiplicative on cubes.

**Theorem A.** Let $q\equiv1\pmod9$. Then $c(q)=-\log\chi_9(L)$. So $((q-1)/3)!$ is a cube mod $q$ iff $L$ is a ninth-power residue mod $q$. Moreover
$$c(q)\equiv2M-r(q)\pmod3,\qquad r(q)=\log\chi_9(M),$$
that is, $\big(\big(\tfrac{q-1}3\big)!\big)^{(q-1)/3}\equiv\omega^{2M}M^{-(q-1)/9}\pmod\pi$.

*Proof.*
* By (0), $m!^{m}=(m!^3)^{(q-1)/9}\equiv L^{-(q-1)/9}$.
* By Corollary 3, $\chi_9(L)=\chi_9(M)\chi(\sqrt{-3})$.
* $\chi(\sqrt{-3})^2=\chi(3)=\omega^{2M}$ by Lemma 2, hence $\chi(\sqrt{-3})=\omega^M$. ∎

The first statement is a one-line consequence of (0). The second trades one ninth-power symbol for another, and is explicit only on the thin sets of Corollary A1. Both forms are checked against $m!$, computed directly, for all 36,135 primes $q\equiv1\pmod9$ below $3\cdot10^6$ (`cuberoot.c`).

**Lemma 5 (identities for $n_\pm$).** For $q\equiv1\pmod 9$, $n_\pm\equiv-1\pmod9$, and
$$r(q)\equiv\log\chi_9(n_+)-\tfrac{n_++1}9\equiv\log\chi_9(n_-)+\tfrac{n_-+1}9\pmod3.$$

*Proof.*
* From $q=n_+^2+9Mn_++27M^2\equiv n_+^2\pmod 9$ we get $n_+\equiv\pm1\pmod 9$. Also $n_+\equiv L/2\equiv2\pmod3$, so $n_+\equiv-1\pmod9$.
* By Lemma 4 and $\pi\equiv0$ (so that $L\equiv-3M\sqrt{-3}$), $n_+\equiv-\omega M(\sqrt{-3})^3\pmod\pi$. Here $\chi(\omega)=\omega^{(q-1)/3}=1$ because $9\mid q-1$, so $n_+$ is a cube mod $q$ and $\chi_9(n_+)$ is defined.
* Hence $\log\chi_9(n_+)=\frac{q-1}9+r+M$. This uses $\chi_9(-1)=1$ (as $\frac{q-1}9$ is even), $\chi_9(\omega)=\omega^{(q-1)/9}$ and $\chi_9((\sqrt{-3})^3)=\chi(\sqrt{-3})=\omega^M$.
* Write $n_+=9j-1$. Then $\frac{q-1}9\equiv j-M\pmod 3$.
* The case of $n_-$ follows by $M\mapsto-M$. ∎

These identities, and the next corollary, were found by the adversarial review (REVIEW.md, round 4). `fast9e.c` checks the identities for all primes $q\equiv1\pmod9$ below $10^9$.

**Corollary A1 (three thin sets with an explicit cube class).**
* $r(q)=\log\chi_9(k)$, where $k$ is the cube-free part of $M$: if $M=n^3k$, then $\chi_9(n^3)=\chi(n)=1$.
* **If $M$, $n_+$ or $n_-$ is a perfect cube, then $r(q)=0$ and $c(q)\equiv2M\pmod3$.** So $((q-1)/3)!$ is a cubic residue iff $3\mid M$.
* *Proof for $n_+=t^3$.*
  * $t\equiv2\pmod 3$.
  * By Lemma 4, $\log\chi_9(t^3)=\log\chi(t)=h(t)$.
  * $(t^3+1)/9\bmod3$ depends only on $t\bmod9$, and equals $h(t)$ on the classes $2,5,8$.
  * So Lemma 5 gives $r=0$. The case $n_-$ is symmetric.
* Examples: $q=19$ and $q=37$ ($M=1$) have $c=2$; $q=4933$ ($L=7$, $M=27$) has $c=0$ (`cube_checks.py`).
* Below $10^9$, the three sets contain 56,896 primes, all with $r=0$ (`fast9e.c`).

**Corollary A2 (link with the Weston–Zaurova conjecture).**
* Let $E:y^2=x^3+16$ (conductor 27; $E_1^{-3}$ in Weston–Zaurova's notation). For $q\equiv1\pmod3$, $a_q(E)=-L$. This is classical, and checked by point counting for all 207 primes $q<3000$ in `cube_checks.py`.
* $-1$ is a ninth power. So for $q\equiv1\pmod9$, $((q-1)/3)!$ is a cubic residue mod $q$ iff $a_q(E)$ is a ninth-power residue mod $q$.
* Consequently the following two statements are equivalent:
  * the relative density of primes $q\equiv1\pmod9$ with $c(q)=0$ exists and equals $1/3$;
  * $\delta^1_9(E)=1/3$ in the notation of Weston–Zaurova (IJNT 5 (2009) 109–124).
* Their Conjecture 3.1 predicts exactly this, through their Prop. 3.3(4) ($\delta^1_m=3/m$ when $9\mid m$). It uses their Lemma 2.7: $a_q$ is always a cube for $t=1$.
* Proven cases:
  * $m\mid w_K$ (Weston–Zaurova);
  * $m=3$ for $K\ne\mathbb Q(\sqrt{-3})$ (Koymans–Uttenthal, Math. Proc. Camb. Phil. Soc. 179 (2025) 519–539).
* The case $m=9$, $K=\mathbb Q(\sqrt{-3})$ is open to our knowledge; a search in December 2026 found no proof.
* The finer statement $P(c=1)=P(c=2)$ is not part of the Weston–Zaurova conjecture. It depends on the normalisation $M>0$ and is a separate spin statement.

**Remark (spin form).**
* Since $L\equiv\bar\pi\pmod\pi$, Theorem A reads $c(q)=-\log\chi_9(\bar\pi)$. This is an order-9 analogue of the spins of Friedlander–Iwaniec–Mazur–Rubin (Invent. Math. 193 (2013) 697–749) and Koymans–Uttenthal. Those are residue symbols in fields that contain the relevant roots of unity, whereas $\chi_9(\bar\pi)$ exists here only because $\bar\pi$ is a cube mod $\pi$; a genuine spin would live over $\mathbb Q(\zeta_9)$.
* Numerically it is not a function of $(L,M)\bmod 81$ (§4).
* For fixed $M$ it is not a function of $L$ modulo the moduli tested by `fixedM_classes.c` ($|L|<3\cdot10^6$): $27M$ and $27M^2$ for $M=5,7,19$, also $27M^3$ for $M=5$, and $27M^3$, $27M^6$ for $M=2$.
* The natural route to a proof is the Vinogradov-type sieve of Koymans–Uttenthal, transported to $\mathbb Q(\zeta_9)$. They write that results for higher $m$ *would be* conditional on short-character-sum conjectures. This is carried out in [SPIN9.md](SPIN9.md): conditional on $C_6$ and on completing the proof of its Proposition 5 (given in outline).

## 3. Case (ii): $q\equiv4,7\pmod 9$ (contains the level-0 primes)

The three cube roots of $1/L$ differ by powers of $\omega$. Since $\omega$ is a cube in $\mathbb F_q^*$ iff $9\mid q-1$, in case (ii) they lie in three different cube classes, and (0) says nothing about $c(q)$. In case (i) they lie in the same class, which is why Theorem A can express $c(q)$ through $L$.

**Proposition (Stickelberger form).** Let $\mathfrak P$ be the prime of $\mathbb Q(\omega,\zeta_q)$ above $\pi$, $\lambda=\zeta_q-1$, and $g(\chi)=\sum_{x\bmod q}\chi(x)\zeta_q^x$. Then $g(\chi)\equiv-\lambda^{2m}/(2m)!\pmod{\mathfrak P^{2m+1}}$. Hence, in the localisation at $\mathfrak P$,
$$\big(\tfrac{q-1}3\big)!\equiv g(\chi)\,\lambda^{-2m}\pmod{\mathfrak P}.$$

*Proof.* This is Stickelberger's congruence, in a form with the sign fixed.
* $g(\chi)=\sum_x\chi(x)(1+\lambda)^x=\sum_j a_j\lambda^j$ with $a_j=\sum_x\chi(x)\binom xj\in\mathbb Z[\omega]$.
* $\mathfrak P$ is totally ramified over $\pi$, so $v_{\mathfrak P}(\pi)=q-1\ge2m+1$. Hence, to know $g$ modulo $\mathfrak P^{2m+1}$, it is enough to know each $a_j$, $j\le2m$, modulo $\pi$, and $\mathbb Z[\omega]/\pi=\mathbb F_q$.
* Modulo $\pi$, $a_j\equiv\sum_x x^m\binom xj$. Here $\binom xj$ is a polynomial of degree $j$ with leading coefficient $1/j!$, and $\sum_x x^e\equiv0$ unless $(q-1)\mid e$, $e>0$.
* So $a_j\equiv0$ for $j<2m$, and $a_{2m}\equiv(q-1)/(2m)!\equiv-1/(2m)!$.
* Finally $(2m)!\equiv-1/m!$. ∎

`cube_checks.py` checks $a_j\equiv0$ ($j<2m$) and $a_{2m}\equiv m!$ for all 59 primes $q\equiv1\pmod 3$ below 700.

So $c(q)$ is the cube class of the leading $\mathfrak P$-adic coefficient of $g(\chi)$. The cube of that coefficient is fixed by $g(\chi)^3=qJ(\chi,\chi)$, which is (0) again. The class itself records which cube root the Gauss sum picks, in the $\mathfrak P$-adic sense.
* This is a $q$-adic counterpart of Kummer's problem on the complex argument of cubic Gauss sums, which Heath-Brown and Patterson settled with cubic metaplectic forms (J. reine angew. Math. 310 (1979) 111–130).
* The reformulation adds no new handle, since the leading coefficient is $-1/(2m)!\equiv m!$ by construction. We know of no method for it.
* On the 397 level-0 primes below $10^8$, the $q$-adic and complex choices are consistent with independence (`gauss_cube.log`). The $3\times3$ independence test gives $\chi^2=2.15$ with 4 d.f.; goodness of fit to the uniform distribution on 9 cells gives $\chi^2=5.28$ with 8 d.f. (`cube_stats.py`).

**A 3-adic form.** Let $T=\sum_{0<a<q/3}\chi(a)=n_0+n_1\omega+n_2\omega^2$, where $n_j=\#\{a\le m:\chi(a)=\omega^j\}$. Then for every prime $q\equiv1\pmod 3$,
$$T\equiv\tfrac{q+2}3-\bar\chi(m!)\pmod 3.$$

*Proof.*
* Put $\lambda'=1-\omega$, so that $3\mid\lambda'^2$. Modulo 3, $\omega\equiv1-\lambda'$ and $\omega^2\equiv1+\lambda'$, so $T\equiv m-D\lambda'$ with $D=n_1-n_2$.
* $\chi(m!)=\omega^{n_1+2n_2}=\omega^{D}$, so $\bar\chi(m!)=(1-\lambda')^{-D}\equiv1+D\lambda'$.
* Since $\frac{q+2}3=m+1$, the claim follows. ∎

`cube_checks.py` checks this for the 1,124 primes $q\equiv1\pmod3$ below $2\cdot10^4$, and `bernoulli_mod3.log` for 9,049 primes. With Proposition C it ties $c(q)$ to $B_{1,\chi\psi}$ and $B_{2,\chi}$ modulo 3.

## 4. Computations

**All primes $q\equiv1\pmod3$, $7\le q<3\cdot10^6$** (`cuberoot.c`, data `cuberoot_3e6.txt.gz`, analysis `cuberoot_analysis.py` / `.log`). There are 108,339 primes. For each one, $m!$ is computed directly, and (0), Lemma 2 and both forms of Theorem A are checked.

| class | $n$ | $c=0$ | $c=1$ | $c=2$ | $\chi^2$ (2 d.f.) |
|---|---|---|---|---|---|
| all | 108,339 | 0.3317 | 0.3336 | 0.3348 | 1.58 |
| $q\equiv1\ (9)$ | 36,135 | 0.3305 | 0.3344 | 0.3351 | 1.32 |
| $q\equiv4\ (9)$ | 36,078 | 0.3346 | 0.3327 | 0.3327 | 0.25 |
| $q\equiv7\ (9)$ | 36,126 | 0.3299 | 0.3336 | 0.3365 | 2.36 |

* **No congruence determination.** In both cases, every class of $(L\bmod N,M\bmod N)$ with at least 10 primes contains more than one value of $c$, for $N=9$, 27 and 81.
* **Weak dependence.** `cuberoot_analysis.py` permutes the values of $c$ (1000 shuffles, fixed seed) and measures the drop of $H(c\mid L,M\bmod N)$ as a $z$-score.
  * Case (i): $z\approx10$ at $N=9$ (11.5), $z\approx4$ at $N=27$ and $z\approx2$ at $N=81$. The dependence runs through $M\bmod3$: $c\equiv2M-r$, and $r$ is biased towards 0 (see below), with $P(c\equiv2M)=0.3502$ for $q<3\cdot10^6$.
  * Case (ii): $z\approx0.4$, $1$ and $2$ at $N=9,27,81$, which is borderline given the number of tests.
  * (An earlier version of this file gave a wrong bias estimate here.)
* **Cubic characters** ($3\times3$ tables, $\chi^2$ with 4 d.f., 1% point 13.3):
  * $a=2,5,7,6,10,12,18$, $L\pm M$, $2L+M$: all $\le6.5$.
  * $a=3$: $0.53$ and $4.75$ on $q\equiv4,7\pmod9$, but $47.5$ on $q\equiv1\pmod9$. There $\log\chi(3)=2M$ (Lemma 2), so this is the bias of $r$ towards 0 again.
  * $\chi(M)\equiv1$ always (Corollary 3).
* **Level-0 primes** (`level0.c`, `level0_1e9.txt`: all $s<12200$, i.e. $q<1.005\cdot10^9$).
  * There are 1,128 such primes, giving 365/393/370 for $c=0/1/2$ ($\chi^2=1.19$).
  * Of them, 197 also have $p=(9s^2+1)/2$ prime, and 55 of these are members of W×T ($c=0$, i.e. $pq\mid(p-1)!+1$). On these 197 the split is 55/85/57 ($\chi^2=8.57$, 2 d.f., $p=0.014$); on the other 931 level-0 primes it is 310/308/313 (`cube_stats.py`).
  * Three implementations agree on the shared primes: `cuberoot.c` with `level0.c` on 87, and `gauss_cube.c` with `level0.c` on 397.

**Case (i) to $4\cdot10^9$** (`fast9.c`, `fast9_4e9.log`; factorial-free by Theorem A).
* Over the 31,658,740 primes, $P(c=0)=0.33335$; the standard error is 0.00008. The dyadic ranges $[2^{30},2^{31})$ and $[2^{31},4\cdot10^9)$ give 0.3334 and 0.3335.
* `fast9.c` checks $c\equiv\log\chi(3)-r$ for every prime. Given its definitions ($c:=-\log\chi_9(L)$, $\sqrt{-3}:=-L/(3M)$), this check amounts to Corollary 3. The check against $m!$ itself is the one in `cuberoot.c`.
* $P(c=0)$ shows no dependence on $\arg\pi$ (`fast9e_1e9.log`, 20 bins; homogeneity $\chi^2=42.2$ with 38 d.f., computed by `cube_stats.py`).

**The bias of $r$** (`fast9_4e9.log`, `fast9e.c`, `fast9e_1e9.log`). The marginal of $c$ is uniform, but $r=2M-c$ is not: $P(r=0)=0.33562$ overall below $4\cdot10^9$, and 0.3350 in the last range.
* The excess $P(r=0)-\frac13$ decays like $q^{-\alpha}$ with $\alpha=0.325\pm0.019$, from a weighted fit over the dyadic ranges $k=22,\dots,31$ (`cube_stats.py`; fit $\chi^2=9.3$ on 8 d.f.). This matches the thin sets of Corollary A1. Each has $O(X^{2/3})$ members up to $X$, and heuristically $\asymp X^{2/3}/\log X$, so the expected exponent $1/3$ is itself heuristic. The count is 13,947 below $10^8$ (`fast9e_1e8.log`) and 56,896 below $10^9$, a factor of 4.08.
* Earlier we described an excess at $\arg\pi\approx\pi/6$ and $5\pi/6$. These are the rays where $n_+$ or $n_-$ is small, and the excess disappears once the thin sets are removed: the bins then give 0.3314–0.3332.
* Outside the thin sets, $P(r=0)=0.33250$ (standard error 0.00016, 8,417,670 primes below $10^9$). This small deficit shrinks with $q$: 0.3216 in $[2^{21},2^{22})$, 0.3330 in $[2^{29},10^9)$. We have no explanation for it.

**Prime factors of $M$** (`ell_test.c`, $q<2\cdot10^7$).
* For every class $\ell\bmod9$, $\chi_9(\ell)$ is uniform on $\mu_3$. Example for $\ell\equiv2\pmod 9$: 39,127 / 38,864 / 39,448.
* For fixed $M$ ($1\le M\le12$, $|L|<4\cdot10^5$; `fixedM.c`), $r$ is uniform unless $M$ is a cube, in which case $r=0$.

## 5. What this means for #1073

The level-0 primes satisfy $q\equiv7\pmod{27}$, so they fall in case (ii). The hypothesis of JACOBI_FAMILY.md, Theorem 2 (at least $S^c$ members of W×T up to $S$, for arbitrarily large $S$) follows from two inputs:
1. Bateman–Horn for the pair $\frac{9s^2+1}2,\frac{27s^2+1}4$;
2. condition (CR): $c(q)=0$ for a proportion $\ge S^{-o(1)}$ of the pairs in which **both** numbers are prime.

These pairs have (conjecturally) density 0 among the level-0 primes, so a result for all level-0 primes would not suffice. In any case none is available: case (ii) is the reformulated problem of §3. Theorem A concerns case (i) only.

The share of $c=0$ on the pairs is consistent with (CR) at proportion $1/3$: 92 of the 278 pairs with $s\le20000$ ($z=-0.08$; JACOBI_FAMILY.md), of which the 197 with $s<12200$ give 55 ($z=-1.6$). These are not independent samples. The split of the other two values is less even: 55/85/57 on the 197 pairs ($p=0.014$) and 92/107/79 on the 278 ($p=0.12$), against 310/308/313 on the level-0 primes with $p$ not prime (`cube_stats.py`). We record this, and do not read much into it given the number of comparisons.

## 6. A failed attempt

We first guessed that a prime $\ell\mid M$ with $\ell\not\equiv\pm1\pmod9$ is automatically a ninth-power residue mod $q$. The guess came from applying "Eisenstein reciprocity" to $\chi_9(\ell)$ and then using $\pi\equiv L/2\pmod\ell$. The data refute it (§4). The error is that ninth-power reciprocity relates $\chi_9(\ell)$ to a prime $P$ of $\mathbb Z[\zeta_9]$ above $\pi$ modulo $\ell$. The value of $\pi\bmod\ell$ does not determine $P\bmod\ell$.

## 7. Next steps

1. (Done conditionally in [SPIN9.md](SPIN9.md): density $1/3$ conditional on the cubic Conjecture $C_6$ and on completing the proof of its Proposition 5, given in outline.) Transport the Koymans–Uttenthal spin sieve to $\chi_9(\bar\pi)$ over $\mathbb Q(\zeta_9)$. This would give the density $1/3$ of $c(q)=0$ on $q\equiv1\pmod9$ (Weston–Zaurova, $m=9$). By their remark it would presumably be conditional on a short-character-sum hypothesis.
2. Explain the residual deficit of $r$ outside the three thin sets.
3. Case (ii): no approach is in sight.

## Files

| file | content |
|---|---|
| `cuberoot.c` | $c(q)$ from $m!$ for all primes $q\equiv1\pmod 3$ in a range; checks (0), Lemma 2 and both forms of Theorem A |
| `cuberoot_3e6.txt.gz` | output for $q<3\cdot10^6$ (columns $q,L,M,c,t$) |
| `cuberoot_analysis.py`, `.log` | the tables of §4 and the permutation test |
| `cube_checks.py`, `.log` | $a_q(E)=-L$; the supplementary laws; the examples of A1; the 3-adic form and the Stickelberger form of §3 |
| `fast9.c`, `fast9_4e9.log` | case (i) to $4\cdot10^9$ by Theorem A, with totals |
| `fast9e.c`, `fast9e_1e9.log`, `fast9e_1e8.log` | case (i) to $10^9$ (and $10^8$): Lemma 5, the thin sets, and tables by cube-free part, size of $M$ and $\arg\pi$ |
| `cube_stats.py`, `.log` | statistics recomputed from the logs: decay fit, homogeneity in $\arg\pi$, the Gauss-sum $\chi^2$, the level-0 splits |
| `gauss_cube.c`, `.log`; `bernoulli_mod3.c`, `.log` | earlier code (JACOBI_FAMILY.md): complex argument of $g(\chi)$ on level-0 primes; the congruences of Proposition C |
| `ell_test.c`, `ell_test.log` | Lemma 1 and the ninth-power characters of the prime factors of $M$ |
| `fixedM.c`, `fixedM.log`, `fixedM_classes.c`, `.log` | families with $M$ fixed |
| `level0.c`, `level0_1e9.txt` | level-0 primes $q<1.005\cdot10^9$ (columns $s,q,c$, and whether $p$ is prime) |
