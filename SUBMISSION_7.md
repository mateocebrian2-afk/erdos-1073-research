**Erdős #1073: the cube root on level-0 primes. ((q−1)/3)! ≡ θ₀/(1+3η₀) mod 𝔮, and on level-0 primes the factorial is the residue of a unit of a simplest cubic field (a cubic analogue of Chowla's theorem)**

Mateo Cebrián Fraile · 24 December 2026 · repository: https://github.com/mateocebrian2-afk/erdos-1073-research

## Context

Our conditional "no" (JACOBI_FAMILY.md, Theorem 2; CUBE_ROOT.md, sent as 3k8yd9) needs, for at least $S^c$ odd $s\le S$:
* $p=(9s^2+1)/2$ prime;
* $q=(27s^2+1)/4$ prime;
* $((q-1)/3)!\equiv1\pmod q$.

Bateman–Horn would supply the first two. The third, condition **(CR)** on the *level-0 primes* $q$, is the only non-standard input. This note does not prove (CR). It identifies exactly what (CR) is, and it does not change the status of #1073.

## Results (LEVEL0_UNITS.md)

**Notation.**
* $q\equiv1\pmod 3$ is prime, $4q=L^2+27M^2$ with $L\equiv1\pmod 3$, and $m=(q-1)/3$.
* $C_0$ is the set of cubes mod $q$.
* $\eta_0=\sum_{a\in C_0}\zeta_q^a$ is the Gauss period, and $\theta_0=\prod_{a\in C_0}(1-\zeta_q^a)$.
* $K_q$ is the cubic subfield of $\mathbb Q(\zeta_q)$, and $q=\mathfrak q^3$ in $K_q$.

**Theorem 1 (all $q\equiv1\pmod 3$).** $m!\equiv\theta_0/(1+3\eta_0)\pmod{\mathfrak q}$.
* Cubing gives back Jacobi's $m!^3\equiv1/L$. Here $1+3\eta_0$ satisfies Gauss's period equation $z^3-3qz-qL=0$.
* The theorem shows that the cube root is fixed by the alignment of the multiplicative $\theta_0$ with the additive $\eta_0$.
* It is checked exactly for all 271 primes $q\equiv1\pmod3$ below 4000, and independently by the referee up to 2500.

**Corollary 2 (level 0, $L=1$).** For $q=(27s^2+1)/4$:
* $1+3\eta_i$ generates $\mathfrak q$;
* $w_0=(1+3\eta_1)/(1+3\eta_0)$, $w_1=\sigma(w_0)$ and $9\eta_i+4=(1+3\eta_i)^3/q$ are units;
* $u=\theta_0/(1+3\eta_0)$ is a unit, and **$m!\equiv u\pmod{\mathfrak q}$**.

So the factorial is the residue at the ramified prime of a global unit. This is a cubic analogue of Chowla's theorem $((p-1)/2)!\equiv\pm\,\varepsilon_p\pmod{\sqrt p}$.

**The fields.** The fields $K_q$ are Shanks's simplest cubic fields with $m'=(27s-3)/2\equiv12\pmod{27}$ (Lettl 1986; Hoshi–Iida 2026). Moreover $W=\langle-1,w_0,w_1\rangle=\langle-1,\text{roots of }f_{m'}\rangle$ (short proof in the note). These classical units generate $E$ only up to an index $k$; for example $k=13$ at $q=7$.

**Lemma 3.** The index $k=[E:W]$ is never divisible by 3, since the residue map sends $w_0$ to a primitive cube root of unity. So Theorem 4 holds over $\mathbb Z[\omega]_{(1-\omega)}$ with no hypothesis.

**Theorem 4.** The following are equivalent:
1. $((q-1)/3)!\equiv1\pmod q$;
2. $u\equiv\pm1\pmod{\mathfrak q}$;
3. writing $u=\pm w_0^aw_1^b$ (exponents in $\mathbb Z_{(3)}$), $a+b\equiv0\pmod 3$;
4. $\gamma'\equiv-1\pmod 3$, where $\vartheta_1/\vartheta_0=\pm w_0^{\gamma'}$ in Galois-module notation, the $\vartheta_i/\vartheta_0$ are the cyclotomic units, and $N(\gamma')=h_q/k$.

The criterion is an alignment statement and not an intrinsic class-number congruence: $\gamma'$ depends on pairing $\theta_0$ with $1+3\eta_0$, and $\gamma'\equiv-1\pmod{(1-\omega)}$ always holds.

**Data.**
* The criterion holds for all 55 level-0 primes with $s\le401$; this is a consistency check of theory and code.
* $N(\gamma')=1,1,4,4,7,7,28$ for $q=61,331,547,1951,2437,3571,4219$, matching Hoshi–Iida's class numbers, so $k=1$ there. The referee found agreement for eight more fields.
* On the 1128 level-0 primes below $10^9$, $c(q)=0$ shows no dependence on $s\bmod3^k$ ($\chi^2$, $p\ge0.13$).
* Among the 197 pairs with both $p$ and $q$ prime, 55 satisfy (CR).

## What it means for #1073

(CR) is now a mod-3 congruence describing how the cyclotomic units of a simplest cubic field sit relative to its explicit units, on a polynomial family. The quadratic analogue is the sign in Mordell's theorem, i.e. $h(-p)\bmod 4$, and for it we know of no theorem that either value occurs for infinitely many $p$. Theorem 4 does not reduce (CR) to a standard conjecture.

## What is ours

* Classical:
  * Gauss's period equation;
  * simplest cubic fields and their units;
  * index theorems (Hasse, Sinnott);
  * the theorems of Mordell, Chowla and Williams.
* New to our knowledge:
  * Theorem 1 in this form;
  * Lemma 3;
  * the criterion of Theorem 4.

## Review

Two separate Claude instances refereed LEVEL0_UNITS.md adversarially, without being told our verdict (REVIEW.md, rounds 8–9). They found no error in the core mathematics. Round 8 showed that the units are classical; its objections on scope, citations and an unstated hypothesis were resolved, the hypothesis being removed by Lemma 3. Round 9 found no substantive objection; its points on wording, a short proof and citations were resolved. No human mathematician has reviewed it.

## How to check

* LEVEL0_UNITS.md has the statements and proofs.
* `factorial_period_check.py` checks Theorem 1 exactly.
* `level0_units.py` checks the units, the simplest-cubic identification and the criterion.
* `level0_bias.py` runs the $\chi^2$ tests.

---
*Sent on 24 December 2026 through erdosproblemaday.com/submit as "A verified partial result", with the publication box **checked** (public). Reference **c7tc82**; if published, the page will be /submission/c7tc82. Links sent: the repository, LEVEL0_UNITS.md, SUBMISSION_7.md, REVIEW.md, JACOBI_FAMILY.md.*
