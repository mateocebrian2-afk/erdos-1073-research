# Cyclotomic units modulo 27 and a class-number congruence for Erdős #1073

25 December 2026. This note uses [the unit index](UNIT_INDEX.md), [the period and unit identities](LEVEL0_UNITS.md) and [the relative class number identity](JACOBI_FAMILY.md). It gives an arithmetic restriction on the joint distribution and a limitation of a proposed test. The distribution as the cutoff tends to infinity remains open.

## 1. Statement

Let $s>1$ be odd, $q=(27s^2+1)/4$ prime, $m=(q-1)/3$ and $p=2m+1$. Only the application to a prime pair requires $p$ prime. Take a nontrivial cubic character $\chi$ modulo $q$, with values in $R=\mathbb Z[\omega]$, $\omega=e^{2\pi i/3}$. Put $c=\chi(3)$ and

$$T=\sum_{a=1}^m\chi(a),\qquad V=\sum_{a=1}^m(m-a)\chi(a),\qquad W_2=\sum_{a=1}^m a^2\chi(a).$$

Write $F$ for the real cyclic cubic field of conductor $q$, $K=F(\sqrt{-3})$, $h^+=h(F)$, $h^-=h(K)/h(F)$. In the notation below $\gamma$ is the exponent denoted $\gamma'$ in LEVEL0_UNITS.md. Its orientation is fixed by $\chi$. All congruences of Eisenstein integers are modulo the indicated **rational integer** unless otherwise stated.

**Theorem.** With $e=[c=1]$ one has

$$\boxed{\gamma\equiv T-3V+9\big(W_2+(1-c)V+eT\big)\pmod {27R}.} \tag{1}$$

In particular
$$\gamma\equiv T-3V\pmod{9R},\qquad \gamma\equiv T\pmod{3R}.$$

Taking norms, with $\operatorname{Tr}(z)=z+\bar z$ on $R$, gives

$$h^+\equiv h^- -3\operatorname{Tr}(\bar T V)-9e\pmod {27},\qquad
\boxed{h^-\equiv h^++3\pmod 9}. \tag{2}$$

Both class numbers are $1\bmod3$. This part also follows immediately from the earlier norm formulas and their reductions. The shift by 3 modulo 9 uses the next term of (1). The old factorial criterion also already implies $\gamma\equiv T\bmod3$ when the character labels agree.

**Consequence for #1073.** The possibilities for $\gamma\bmod3$ are $-1,-\omega,-\omega^2$. The first is equivalent to $m!\equiv1\bmod q$ and therefore, for prime $p$, to $pq\mid(p-1)!+1$. Even knowing **both** class numbers modulo 27 does not determine the answer.

| $s$ | $p$ | $q$ | $h^+\bmod27$ | $h^-\bmod27$ | $\gamma\bmod27$ | $m!\bmod q$ |
|---:|---:|---:|---:|---:|---|---:|
| 17 | 1301 | 1951 | 4 | 7 | $2\omega$ | 76 |
| 193 | 167621 | 251431 | 4 | 7 | $11+18\omega$ | 1 |

The character sends the smallest positive cubic nonresidue to $\omega$. The last two columns were also checked by direct multiplication (§5). This rules out a decision function of these two residues alone, including any coarser reduction modulo 3 or 9. It leaves open possible statistical dependence, larger moduli and tests using other invariants.

## 2. Units and the character projection

Let $\zeta=e^{2\pi i/q}$, $C_i=\chi^{-1}(\omega^i)$ and
$$\eta_i=\sum_{a\in C_i}\zeta^a,\quad v_i=1+3\eta_i,\quad
\theta_i=\prod_{a\in C_i}(1-\zeta^a),\quad w_i=v_{i+1}/v_i.$$
Choose $\sigma$ carrying each index to the next. The index-one result gives a unique $\gamma=A+B\omega\in R$ with
$$\theta_1/\theta_0=w_0^{2A}w_1^{2B}.$$
Indeed the left side is the square of a real cyclotomic unit in $F$, and $w_0,w_1$ generate the full unit group modulo signs. We use $N(\gamma)=h^+$ from the regulator identity of LEVEL0_UNITS.md, Theorem 4, and $N(T)=h^-$ from JACOBI_FAMILY.md, Proposition C. These identities use the half-coset sine products for the real units and the conductor $3q$ odd character for the relative formula. Using the squared units as generators instead would introduce a factor of four.

Work first in the 3-adic completion of $\mathbb Z[\zeta]$ and then adjoin $\omega$ in the coefficients. The former ring is unramified at 3. All $v_i$ and $1-\zeta^a$ for $a\ne0\bmod q$ are 3-adic units. On these units use the additive logarithm $\ell$, agreeing with the power series on $1+3\mathcal O$. Equivalently take $\ell(x)=\log(x^d)/d$ for $d=3^{\mathrm{ord}_q(3)}-1$. The logarithm commutes with the Galois action.

Put $S(x)=\sum_{i=0}^2\omega^{-i}\sigma^i x$ for $x$ in the completed cubic field, so $S(\sigma x)=\omega S(x)$. Set $G=S(\eta_0)=\sum_a\bar\chi(a)\zeta^a$, a 3-adic unit since the two conjugate Gauss sums multiply to $q$. Taking logarithms of the unit identity and applying $S$ gives, after cancelling $\omega-1$ **before reduction**,

$$S(\ell(\theta_0))=2\gamma S(\ell(v_0)). \tag{3}$$

For the factor on the right, $v_0^3-3qv_0-q=0$ gives $\eta_0^3=-\eta_0^2+m\eta_0+s^2$. Write $D=S(\eta_0^2)/G$. If $\Phi$ sends $\zeta$ to $\zeta^3$, then $S(\Phi x)=c S(x)$, and $\eta_0^3\equiv\Phi\eta_0\bmod3$. Hence $D\equiv m-c\bmod3$. The expansion $\ell(1+3z)/3\equiv z-3z^2/2+3z^3\bmod27$ gives

$$L:=\frac{S(\ell(v_0))}{3G}
\equiv 1+3m-\tfrac92 D
\equiv 1+3m-\tfrac92(m-c)\pmod{27}. \tag{4}$$

Indeed $3^{j-1}/j$ is divisible by 27 in $\mathbb Z_3$ for all $j\ge4$. Denominators prime to 3 throughout the proof are inverted in the local ring.

## 3. The other factor by finite Fourier sums

For $z=\zeta^a$, $a\ne0$, put $u(z)=(z-z^2)/(1-z^3)$. Since $(1-z)^3/(1-z^3)=1-3u(z)$, writing $U_j=\sum_{a=1}^{q-1}\bar\chi(a)u(\zeta^a)^j$ gives

$$\frac{(3-c)S(\ell(\theta_0))}{3}
\equiv -U_1-\tfrac32 U_2-3U_3\pmod{27}. \tag{5}$$

Here $\Phi$ acts on the cyclotomic arguments before projection. For $z$ as above the geometric series gives $u(z)=-\sum_{i=0}^{m-1}z^{2+3i}$. For any $n$, $\sum_a\bar\chi(a)\zeta^{an}=G\chi(n)$ with $\chi(0)=0$. Thus

$$U_1=2cGT,\qquad U_2=2cGV,\qquad U_3=cG Z,$$
$$Z=qB_2-3W_2-(2q+1)V+3m^2 T,\qquad B_2=q^{-1}\sum_{a=1}^{q-1}a^2\chi(a). \tag{6}$$

Here are details of the convolution.

* The class $a\equiv2\bmod3$ in $[1,q-1]$ contributes $-2cT$, since the class zero contributes $cT$ and reflection takes zero to one with $\chi(-1)=1$.
* The exponent set $2+3i$ is invariant under negation modulo $q$. In the square one can therefore take differences $3k$, with multiplicity $m-|k|$ for $|k|<m$.
* In the cube the exponent is $3k$ with $k=i+j+l+2$. Its multiplicity $P(k)$ for $1\le k\le q-1$ is symmetric under $k\mapsto q-k$. It equals $\binom{k}{2}$ for $k\le m$ and $\binom{k}{2}-3\binom{k-m}{2}=-k^2+qk-3m(m+1)/2$ for $m<k\le2m$, by inclusion-exclusion. The latter polynomial is symmetric too. Summing it over the whole interval gives $-qB_2$, since $\sum\chi(a)=\sum a\chi(a)=0$. Correct both end intervals and take the minus sign from cubing. This gives
$$-\sum_k P(k)\chi(k)=qB_2-3W_2+(2q+1)(mT-V)-3m(m+1)T=Z.$$

To eliminate $B_2$, substitute $3a\bmod q$ in its sum. With $f(a)=\lfloor3a/q\rfloor$, reflection gives $\sum f(a)^2\chi(a)=2T$ and $\sum a f(a)\chi(a)=qT-2(mT-V)$. Expanding $(3a-qf(a))^2$ yields
$$(9-\bar c)B_2=4T+12V.$$
As $q\equiv7\bmod27$ and $m\equiv2\bmod9$, (6) reduces to
$$Z\equiv (3-c)T+3(1-c)V-3W_2\pmod9.$$

## 4. Reduction and norms

Substitute (3) and (4) into (5) and divide by $-2cG$. This gives
$$(1-3\bar c)L\,\gamma\equiv T+\tfrac32(V+Z)\pmod{27}.$$
The prefactor is a unit. For clarity the coefficients after division, computed using $\omega^2=-1-\omega$, are

| $c$ | $T$ | $V$ | $W_2$ |
|---|---:|---:|---:|
| $1$ | $10$ | $-3$ | $9$ |
| $\omega$ | $1$ | $6-9\omega$ | $9$ |
| $\omega^2$ | $1$ | $6-9\omega^2$ | $9$ |

This is (1). The congruence descends to $R/27R$ since adjoining the prime-to-3 roots of unity is unramified at 3.

For the norm calculation reduce first modulo $\lambda=1-\omega$. Then $c=1$, $T=m=-1$, $V=m(m-1)/2=1$ and $W_2=\sum_{a\le m}a^2=2$ in $\mathbb F_3$, using $m\equiv2\bmod9$. For $z\in R$, $\operatorname{Tr}(z)\bmod3$ equals twice its reduction modulo $\lambda$. With $J_0=W_2+(1-c)V+eT$, this gives
$$N(V)+\operatorname{Tr}(\bar T J_0)\equiv -e\pmod3,\qquad
\operatorname{Tr}(\bar T V)\equiv1\pmod3.$$
Expand $N(T-3V+9J_0)$ to obtain (2). The three possibilities modulo $3R$ are exactly the lifts of $-1\bmod\lambda$ to $R/3R$. Membership in the first class is precisely LEVEL0_UNITS.md, Theorem 4.

## 5. Distribution and independent checks

Use [the certified table](cr_certified.tsv) with the orientation defined in [CR_CERTIFIED.md](CR_CERTIFIED.md). The columns use $T\bmod3$ and the rows use $N(T)-3\bmod9$ by (2). The exceptional $q=7$ is excluded throughout because the index there is 13. It was an unsuccessful pair in the earlier enumeration.

**All 20,195 level-zero primes $7<q<610000000000$.**

| $h^+\bmod9$ | $-1$ | $-\omega$ | $-\omega^2$ |
|---|---:|---:|---:|
| 1 | 2179 | 2311 | 2271 |
| 4 | 2197 | 2268 | 2212 |
| 7 | 2231 | 2257 | 2269 |
| Total | 6607 | 6836 | 6752 |

**All 4,835 prime pairs with $q>7$ and $pq<10^{25}$.**

| $h^+\bmod9$ | $-1$ | $-\omega$ | $-\omega^2$ |
|---|---:|---:|---:|
| 1 | 512 | 521 | 544 |
| 4 | 544 | 523 | 570 |
| 7 | 541 | 531 | 549 |
| Total | 1597 | 1575 | 1663 |

All nine cells occur in both tables. Choosing the conjugate character swaps the last two columns for that prime. The first column is intrinsic. These samples overlap and the counts alone do not prove independence or any limiting proportion.

**Checks.** All 21,308 previously estimated unit coordinates agree with (1) modulo 3 and (2) modulo 9 after accounting for character orientation. Those numerical estimates are not used to compute the tables. The direct calculation below checks (1) modulo 27 for all 14 eligible $q<30000$ and for $q=251431$.

In the ring modulo 81, form $\theta_0$ by multiplying every factor $1-Z^a$ in the cyclic polynomial ring $Z^q=1$, then use $1=-\sum\eta_i$. Period multiplication is determined by counting sums of two coset elements. The periods form a basis locally at 3 since the determinant of their conjugate matrix has absolute value $q$ by the Gauss sums. Reduction of $F$ at 3 has residue degrees 1 or 3. Raising any local unit to 26 gives 1 modulo 3 and a further power of 27 gives 1 modulo 81. We check the identity
$$(\theta_1/\theta_0)^{26}=(w_0^{52})^A(w_1^{52})^B\bmod81$$
for the predicted exponent and verify all $27^2$ right sides are distinct in each field. This check bypasses both the logarithmic expansion and the numerical unit estimates. For the two displayed pairs the factorial was separately computed as an integer.

Run from the repository root with Python 3.10+, NumPy and C++17, with assertions enabled.

```bash
g++ -std=c++17 -O3 -march=native unit_product.cpp -o unit_product
python3 unit_distribution.py > results.log
diff -u unit_distribution.log results.log
```

The previous inputs and proofs are linked above. Classical background includes the regulator formula for circular units and the relative class number formula (Washington, *Introduction to Cyclotomic Fields*, Chapter 4 for the latter). No priority claim is made. The derivation and checks were produced with OpenAI GPT-6 (Codex) and have not received independent human review.
