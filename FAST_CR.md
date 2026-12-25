# Computing ((q−1)/3)! mod q on level-0 primes in time about √q (24 December 2026)

The conditional "no" for #1073 needs the condition **(CR)**: $((q-1)/3)!\equiv1\pmod q$, often enough, for the level-0 primes $q=(27s^2+1)/4$ (JACOBI_FAMILY.md; LEVEL0_UNITS.md). Before today it had been checked only for $q<1.005\cdot10^9$ ($s<12200$, 1128 primes), each case by computing the factorial in $O(q)$ steps.

This note gives an algorithm that decides (CR) for one $q$ in about $3.6\sqrt q$ steps, and uses it far beyond that range. It produces evidence, not a proof.

**Update, 25 December.** [CR_CERTIFIED.md](CR_CERTIFIED.md) checks the decisions independently with explicit error bounds, gives exact counts at the decimal cutoffs and extends the W×T search. The statistics below retain the original parameter cuts.

## 1. The algorithm

Notation is as in LEVEL0_UNITS.md, with $m=(q-1)/3$.
* $\pi=\frac{1+3s}2+3s\,\omega$ is primary with $N(\pi)=q$.
* $\chi$ is the cubic character mod $q$ attached to $\pi$: $\chi(n)=\omega^i$ iff $n^m\equiv\nu^i\pmod q$, where $\nu\equiv-\frac{1+3s}{2}(3s)^{-1}$ is the image of $\omega$ modulo $\pi$.
* So $J(\chi,\chi)=\pi$ (Ireland–Rosen, Ch. 9) and $G(\chi)^3=q\pi$, where $G(\chi)=\sum\chi(a)\zeta^a$.

By LEVEL0_UNITS.md, Theorem 4, $c(q)=0$ iff the unit $u=\theta_0/(1+3\eta_0)$ satisfies $a+b\equiv0\pmod3$ when written as $u=\pm w_0^aw_1^b$, with $w_0=\varpi_1/\varpi_0$, $w_1=\varpi_2/\varpi_1$, $\varpi_i=1+3\eta_i$.

The steps are as follows.

1. **The character.** Compute $\chi(n)$ for $n\le N:=\sqrt{40q/\pi}\approx3.57\sqrt q$. Use $p^m\bmod q$ for each prime $p\le N$, then complete multiplicativity, through a smallest-prime-factor sieve.
2. **The root number.** For even $\chi$, $\vartheta(x,\chi)=\sum_{n\in\mathbb Z}\chi(n)e^{-\pi n^2x/q}$ satisfies $\vartheta(1/x,\chi)=\varepsilon\sqrt x\,\vartheta(x,\bar\chi)$ with $\varepsilon=G(\chi)/\sqrt q$.
   * At $x=1$, $\varepsilon=\vartheta(1,\chi)/\overline{\vartheta(1,\chi)}$.
   * Only $\pm60^\circ$ accuracy is needed, because $G(\chi)$ is then taken as the cube root of $q\pi$ closest to $\sqrt q\,\varepsilon$. This value is exact to double precision.
   * As a check, the identity at $x=1.25$ must select the same cube root.
3. **The aligned periods.** $\eta_i=\big(-1+2\,\mathrm{Re}(\omega^{-i}G(\chi))\big)/3$ is the Gauss period of $C_i=\chi^{-1}(\omega^i)$.
   * As a check, each $1+3\eta_i$ must satisfy $z^3-3qz-q=0$.
   * This step solves Kummer's problem for this $q$ numerically, by computing the argument of $G(\chi)$.
4. **$L(1,\chi)$**, by the theta-function approximate functional equation ($\chi$ even):
$$L(1,\chi)=\sum_{n\ge1}\chi(n)\frac{\operatorname{erfc}(n\sqrt{\pi/q})}{n}+\frac{\varepsilon}{\sqrt q}\sum_{n\ge1}\bar\chi(n)\,E_1(\pi n^2/q).$$
   Terms beyond $N$ are below $e^{-40}$.
5. **The coset products.** By the class number formula, $S:=\sum_a\bar\chi(a)\log|1-\zeta^a|=-qL(1,\chi)/G(\chi)$. Hence
$$\log\theta_i=\tfrac13\big(\log q+2\,\mathrm{Re}(\omega^iS)\big).$$
6. **The decision.** Solve for $(a,b)$ in the logarithmic embedding. The real numbers found must be integers; the distance to the nearest integers, the "residual", is printed. Then $c(q)=0$ iff $a+b\equiv0\pmod 3$.
   * As a by-product, $N(\gamma')=N(\gamma_2)/4$ with $\gamma_2=(1-a-b)+(a-2b)\omega$, which is $h_q/k$ (LEVEL0_UNITS.md, Theorem 4).

**Cost.** One $q$ costs $O(\sqrt q)$ evaluations of exp, erfc and $E_1$, plus $\pi(N)$ modular exponentiations. That is about 0.3 s at $q\approx10^{11}$ and about 1.5 s at $q\approx7\cdot10^{12}$. Computing the factorial directly costs $q/3$ multiplications: about 2 minutes at $q\approx7\cdot10^{10}$.

**Why the answer can be trusted.** Near-integrality can detect some errors, but cannot certify the labelling or the final decision. Integrality to within $10^{-5}$ is a strong internal check. There are also external checks:
* *Agreement with the direct computation.* The algorithm agrees with the factorial for all 1127 level-0 primes $61\le q<1.005\cdot10^9$, where `level0_1e9.txt` has the factorial computed directly.
* *Direct checks beyond $10^9$.* `level0_fast_directcheck.txt` runs `level0_fast ... check`, which also computes the factorial. All 9 computations near $q\approx6.8\cdot10^{10}$ and $q\approx2.7\cdot10^{11}$ agree, 3 of them with $c=0$.

## 2. Results

**What was computed.**
* *Run A:* all level-0 primes with $12201\le s\le300001$, together with the earlier direct factorials for $s<12200$, give 20153 primes through $s=300001$.
* *Run B:* the W×T pairs only (both $p=(9s^2+1)/2$ and $q$ prime) for $300003\le s\le700001$. That is 2283 more pairs, for 4525 pairs in all.
* All 21308 fast computations had integral $(a,b)$ (maximum residual $1.1\cdot10^{-5}$), passed the period-equation check, and gave the same cube root from both theta identities.

**Checks against direct factorials.**
* All 1127 primes in `level0_1e9.txt` agree.
* So do the 9 direct computations at $q\approx6.8\cdot10^{10}$ and $2.7\cdot10^{11}$, 3 of them with $c=0$ (`level0_fast_directcheck.txt`).

**The proportion with $c=0$** (`level0_fast_analysis.log`).

| set | $c=0$ | proportion | 95% CI | $p$ vs $1/3$ |
|---|---|---|---|---|
| all level-0 primes $s\le300001$ | 6599 / 20153 | 0.3274 | 0.3210–0.3340 | 0.077 |
| W×T pairs, $s\le700001$ | 1489 / 4525 | 0.3291 | 0.3154–0.3430 | 0.55 |

* *By range of $s$.* The proportion over all level-0 primes stays between 0.313 and 0.343 in each range of $s$, and the regression on $\log s$ is flat (slope $+0.0017\pm0.0030$).
* *Congruences.* There is no dependence on $s$ modulo 3, 9, 27, 81, 5, 7, 8, 11 or 13: permutation $\chi^2$ tests give $p\ge0.18$.
* *Class numbers.* There is none on $N(\gamma')\bmod 9$ either ($p=0.44$). $N(\gamma')\equiv1\pmod3$ in all 19025 cases, as it must be, being a norm from $\mathbb Z[\omega]$ prime to 3.
* *The deficit.* The overall deficit, $-0.006\pm0.0033$, is not significant at the 5% level. We record it because cubic Gauss sums are known to have a secondary bias (Dunn–Radziwiłł, 2021), and a similar small effect here would not be surprising. With these data we cannot tell.

**The W×T family against Bateman–Horn** (`level0_fast_bh.py`, `.log`). The Bateman–Horn constant for the pair is $C=8.8629$, as in jacobi_bh.py.

| $s\le$ | $pq$ up to | pairs observed | BH | members ($c=0$) | BH/3 |
|---|---|---|---|---|---|
| 12199 | $6.7\cdot10^{17}$ | 197 | 169.7 | 55 | 56.6 |
| 100000 | $3.0\cdot10^{21}$ | 930 | 890.3 | 305 | 296.8 |
| 300000 | $2.5\cdot10^{23}$ | 2242 | 2200.9 | 711 | 733.6 |
| 699997 | $7.3\cdot10^{24}$ | 4525 | 4480.9 | 1489 | 1493.6 |

The conditional prediction, Bateman–Horn times $1/3$, matches the observed number of members to within 0.3% at the end of the range.

**Interpretation of the computation.**
* Each of the 1489 members is an explicit composite $u=pq<7.3\cdot10^{24}$ with $u\mid(p-1)!+1$, by Wilson's theorem and the third-index lemma. They are therefore genuine elements of the set counted by $A(x)$.
* [UNIT_INDEX.md](UNIT_INDEX.md) proves $k=1$ for every level-0 $q>7$. Thus $N(\gamma')=h_q$ there. The numerical estimates of this norm here have not been independently certified by the new computation, which checks (CR) only.

**What this does and does not show.**
* Up to $q\approx3\cdot10^{12}$, (CR) has an observed frequency consistent with $1/3$ on the Bateman–Horn family. This comparison cannot establish independence.
* None of this is a proof. (CR) remains the non-standard input, as described in LEVEL0_UNITS.md.

## Files

| file | content |
|---|---|
| `level0_fast.c` | the algorithm (C; `level0_fast S1 S2 [check|pairs]`) |
| `level0_fast_A1.txt`, `level0_fast_A2.txt` | all level-0 primes with $12201\le s\le300001$ ($q<6.1\cdot10^{11}$) |
| `level0_fast_B1.txt`, `level0_fast_B2.txt` | W×T pairs ($p$ and $q$ prime) with $300003\le s\le700001$ |
| `level0_fast_directcheck.txt` | comparison with the factorial computed directly, near $q\approx7\cdot10^{10}$ and $2.7\cdot10^{11}$ |
| `level0_fast_analysis.py`, `.log` | statistics |
| `level0_fast_bh.py`, `.log` | W×T pairs and members against Bateman–Horn |

Output columns: s, q, c, pflag, a, b, residual, $N(\gamma')$, period-equation check, $|\vartheta(1,\chi)|/q^{1/4}$, theta-agreement flag [, direct].
