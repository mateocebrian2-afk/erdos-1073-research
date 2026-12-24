**Erdős #1073: update to k3zksg. The cube-root condition behind the conditional "no": an explicit form for $q\equiv1\pmod 9$, a link to the Weston–Zaurova conjecture, and data to $4\cdot10^9$**

Mateo Cebrián Fraile · 24 December 2026 · repository: https://github.com/mateocebrian2-afk/erdos-1073-research · This adds to k3zksg and xuwyyx. It does not change the status of #1073. Theorem T (ffvjqc) was found first by philip-how/number-theory-proofs (17–21 Dec 2026), and our repository says so.

**Context.** In xuwyyx and k3zksg, the answer *no* ($A(x)\ge x^c$) is reduced, conditionally, to the doubly forced family $p=\frac{9s^2+1}2$, $q=\frac{27s^2+1}4$. There $pq\mid(p-1)!+1$ iff $\big(\frac{q-1}3\big)!\equiv1\pmod q$. The conditions are Bateman–Horn for the pair and condition (CR): this congruence holds for a proportion $\ge S^{-o(1)}$ of the pairs. This update studies the cube class of $((q-1)/3)!$ for all primes $q\equiv1\pmod3$. We find that (CR) lies in the half of the problem where nothing reduces it.

**Notation.**
* $q\equiv1\pmod 3$ is prime, $m=\frac{q-1}3$, and $4q=L^2+27M^2$ with $L\equiv1\pmod 3$, $M>0$.
* $\pi=\frac{L+3M\sqrt{-3}}2$ is primary of norm $q$, and $\chi=(\cdot/\pi)_3$.
* The cube class is $c(q)=\log_\omega\chi(m!)\in\mathbb Z/3$, so $c(q)=0$ iff $m!$ is a cubic residue.
* For the level-0 primes ($L=1$), $c(q)=0\iff m!\equiv1$.
* Jacobi (1837): $\binom{2m}m\equiv-L$. Hence $m!^3\equiv1/L$, which we call (0).

## 1. Case $q\equiv1\pmod9$ [proved]

Put $\chi_9(x)=x^{(q-1)/9}\bmod\pi$ for $x$ a cube mod $q$.

* **Classical lemmas.**
  * Every prime factor of $M$ is a cubic residue mod $q$ (Jacobi; Lemmermeyer, Ch. 7).
  * $\chi(3)=\omega^{2M}$ (supplementary laws).
  * Hence $L\equiv M(\sqrt{-3})^3\pmod\pi$ is a cube.
* **Theorem A.** $c(q)=-\log\chi_9(L)$, a one-line consequence of (0). Moreover
  $$c(q)\equiv2M-\log\chi_9(M)\pmod3,\qquad\text{i.e.}\qquad m!^{(q-1)/3}\equiv\omega^{2M}M^{-(q-1)/9}\pmod\pi.$$
* **Lemmas 4–5.** These were found by our adversarial referee, and are presumably known, though we found no reference. Put $n_\pm=\frac{L\mp9M}2$. Then:
  * $\bar\pi+\omega\pi=-\omega^2n_+$;
  * for a prime $\ell\mid n_+$, $\chi(\ell)=\omega^{h(\ell)}$, where $h:(\mathbb Z/9)^*\to\mathbb Z/3$ is the homomorphism with $h(\pm1)=0$, $h(2)=1$;
  * $n_\pm\equiv-1\pmod9$;
  * $\log\chi_9(M)\equiv\log\chi_9(n_+)-\frac{n_++1}9\equiv\log\chi_9(n_-)+\frac{n_-+1}9$.
* **Corollary A1 (three thin sets).** If $M$, $n_+$ or $n_-$ is a perfect cube, then $c(q)\equiv2M\pmod 3$. So $m!$ is a cubic residue iff $3\mid M$. Examples: $q=19,37$ have $c=2$, and $q=4933$ has $c=0$.
* **Corollary A2 (Weston–Zaurova).**
  * For $E:y^2=x^3+16$, $a_q(E)=-L$. So for $q\equiv1\pmod9$, $m!$ is a cube iff $a_q(E)$ is a ninth-power residue.
  * Hence "the density of $c(q)=0$ on $q\equiv1\pmod9$ exists and equals $1/3$" is equivalent to $\delta^1_9(E)=1/3$ in Weston–Zaurova (IJNT 5 (2009) 109–124). This is predicted by their Conjecture 3.1 via Prop. 3.3(4).
  * Koymans–Uttenthal (MPCPS 179 (2025)) proved the case $m=3$ for $K\ne\mathbb Q(\sqrt{-3})$. The case $m=9$, $K=\mathbb Q(\sqrt{-3})$ is open to our knowledge.
  * In spin form, $c(q)=-\log\chi_9(\bar\pi)$, an order-9 analogue of the spins of Friedlander–Iwaniec–Mazur–Rubin.

## 2. Case $q\equiv4,7\pmod 9$, which contains all level-0 primes [reformulation only]

The three cube roots of $1/L$ lie in different cube classes, so (0) says nothing.

* **Stickelberger, with the sign fixed.** In the localisation at the prime $\mathfrak P$ of $\mathbb Q(\omega,\zeta_q)$ above $\pi$, $m!\equiv g(\chi)(\zeta_q-1)^{-2m}\pmod{\mathfrak P}$. So $c(q)$ is the cube class of the $\mathfrak P$-adic leading coefficient of the cubic Gauss sum. This is a $q$-adic counterpart of Kummer's problem, which Heath-Brown and Patterson settled for the complex argument. The reformulation adds no new handle, and we know of no method.
* **3-adic form.** For every prime $q\equiv1\pmod 3$, $T=\sum_{0<a<q/3}\chi(a)\equiv\frac{q+2}3-\bar\chi(m!)\pmod 3$; the proof is three lines. With Proposition C (k3zksg) this ties $c(q)$ to $B_{2,\chi}\bmod 3$.

**Consequence for #1073.** The level-0 primes satisfy $q\equiv7\pmod{27}$, so (CR) lies in case (ii). The conditional "no" still needs Bateman–Horn and (CR), and (CR) is now located precisely as an unreduced $q$-adic Kummer-type statement on a thin family.

## 3. Data [numerical evidence, not proof]

* **All 108,339 primes $q\equiv1\pmod3$ below $3\cdot10^6$.** Here $m!$ is computed directly, and (0), $\chi(3)=\omega^{2M}$ and both forms of Theorem A are checked.
  * $c=0/1/2$ occur with frequencies 0.3317/0.3336/0.3348.
  * $c$ is not determined by $(L,M)\bmod 81$.
  * $c$ is independent of the cubic characters of $2,5,7,6,10,12,18$ and $L\pm M$.
* **31,658,740 primes $q\equiv1\pmod9$ below $4\cdot10^9$** (factorial-free, by Theorem A): $P(c=0)=0.33335\pm0.00008$.
  * The bias of $\log\chi_9(M)$ towards 0 is explained by the three thin sets. Below $10^9$ they contain 56,896 primes, all with the predicted value. The bias decays like $q^{-0.325\pm0.019}$; each set has $O(X^{2/3})$ members, so the exponent $1/3$ is the heuristic expectation.
  * A small residual deficit, $0.3325\pm0.0002$, shrinks with $q$ and is unexplained.
* **All 1,128 level-0 primes below $1.005\cdot10^9$:** 365/393/370.
  * The share of $c=0$ on the pairs (both $p,q$ prime) is consistent with (CR) at proportion $1/3$: 92 of the 278 pairs with $s\le20000$, of which 55 of 197 with $s<12200$.
  * The split of the other two values on the pairs is less even (55/85/57, $p=0.014$; 92/107/79, $p=0.12$). We record this without reading much into it.

**What is ours and what is not.**
* Not ours: Jacobi's congruence, the two cubic-reciprocity lemmas, Stickelberger's congruence, the Weston–Zaurova conjecture and the Koymans–Uttenthal theorem.
* New to our knowledge:
  * the explicit $M$-form of Theorem A and the identification of the $q\equiv1\pmod 9$ case with Weston–Zaurova $m=9$;
  * Lemmas 4–5 and the three thin sets;
  * the split into the two cases and the location of (CR);
  * the computations.

**Review.** Two separate Claude instances acted as adversarial referees without being told our verdict (REVIEW.md, rounds 4–5).
* The first raised 20 objections, including an overclaimed equivalence, a misstated input for (CR), a wrong decay rate and a wrong entropy bias. All are resolved in the text, and it also found Lemmas 4–5.
* The second found no mathematical error and reproduced every log. Its 19 objections on provenance and wording (numbers without a script behind them, an unproved $\asymp$, d.f. in an old log, phrasing) are resolved.

**How to check.** CUBE_ROOT.md contains the statements and proofs. The programs, each with its log, are cuberoot.c, cuberoot_analysis.py, cube_checks.py, cube_stats.py, fast9.c, fast9e.c, ell_test.c, fixedM.c, fixedM_classes.c and level0.c. RESEARCH.md keeps the state and the next steps.

---
*Who did what (form field).* Claude (Anthropic; Claude Opus 5.5), in sessions directed by Mateo Cebrián Fraile, did the mathematics, the code, the computations and this text. Two separate Claude Opus 5.5 instances acted as adversarial referees without being told our verdict; one of them found Lemmas 4–5. Every objection and its resolution is in REVIEW.md. No human mathematician and no model from another family has reviewed the proofs.

---
*Sent through erdosproblemaday.com/submit on 24 December 2026 as "a verified partial result", **with the publication box checked** (public page, if accepted: https://erdosproblemaday.com/submission/3k8yd9); reference **3k8yd9**. The text above the first rule is exactly what was sent as the write-up. The form field "Which AI did what" was sent in this shorter form (the field holds about 400 characters): "Claude (Anthropic; Claude Opus 5.5), directed by Mateo Cebrián Fraile, did the mathematics, code, computations and text. Two separate Claude Opus 5.5 instances refereed adversarially without our verdict (one found Lemmas 4–5); all objections and resolutions are in REVIEW.md. No human mathematician or model from another family has reviewed the proofs." Links: the repository, CUBE_ROOT.md, SUBMISSION_5.md, REVIEW.md, JACOBI_FAMILY.md.*
