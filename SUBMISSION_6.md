**Erdős #1073: update to 3k8yd9. The cube class of ((q−1)/3)! on q ≡ 1 (mod 9) as a spin over Q(ζ₉): unconditional type II, and density 1/3 reduced to a type I bound that follows from Conjecture C₆**

Mateo Cebrián Fraile · 24 December 2026 · repository: https://github.com/mateocebrian2-afk/erdos-1073-research

This note follows 3k8yd9 (CUBE_ROOT.md).
* It does not change the status of #1073, and it does not concern the level-0 primes used by our conditional "no".
* We tried to prove unconditionally that the density of $q\equiv1\pmod9$ with $((q-1)/3)!$ a cubic residue is $1/3$. That did not land. This records exactly how far the spin method goes.

**Context.**
* By 3k8yd9 (Corollary A2), this density is $1/3$ iff $\delta^1_9(E)=1/3$ for $E:y^2=x^3+16$.
* That is an instance of Weston–Zaurova's Conjecture 3.1 (via their Prop. 3.3(4)).
* Koymans–Uttenthal (MPCPS 179 (2025)) treat only $m=3$, exclude $\mathbb Q(\sqrt{-3})$ throughout, and remark that higher $m$ "would be conditional on short character sum conjectures".

## Proved

The setting is $\Omega=\mathbb Q(\zeta_9)$ and $K=\mathbb Q(\omega)$. For an ideal $\mathfrak a$ prime to 3, put $[\mathfrak a]=(\sigma(\alpha_{\mathfrak a})/\mathfrak a)_9$, where $\alpha_{\mathfrak a}$ is the primary generator of $N_{\Omega/K}\mathfrak a$ and $\sigma$ is complex conjugation.

* **Proposition 1.** On primes of degree 1, $[\mathfrak P]=\omega^{\mp c(q)}$. So the density is $1/3$ iff $\sum_{N\mathfrak P\le X}[\mathfrak P]=o(X/\log X)$.
* **Proposition 2 (twisted multiplicativity).**
  $$[\mathfrak a\mathfrak b]=[\mathfrak a][\mathfrak b]\Phi,\qquad\Phi(\mu,\nu)=\kappa\cdot\mathbf 1_{(\nu,\sigma_8\mu)=1}\cdot(\sigma_5\mu\,\sigma_2\mu^2/\nu)_3,$$
  with $\kappa$ depending only on classes modulo 81.
* **Proposition 3 (type II, unconditional).** Koymans–Rome's abstract large sieve (Compositio 160 (2024), Prop. 4.3) applies, with $\ell=3$, $n=6$ and the bad set equal to the cubes. The saving is $\min(X,Y)^{-1/27}+\max(X,Y)^{-1/36}$.
* **Proposition 4 (field lowering).** For $\gamma=a+\beta$ with $a\in\mathbb Z$, the $\sigma_8$ factor becomes a coprimality indicator. The $\sigma_2$ and $\sigma_5$ factors merge into the single cubic symbol $((a+\beta)/\mathfrak c_{\sigma_2}(\beta))_3^2$. For generic $\beta$ the type I sums therefore become cubic Dirichlet character sums of length $\ll X^{1/6}$ to moduli $\ll X$.
* **Theorem B (reduction).**
  * Suppose type I sums over generators in boxes, in classes modulo $\mathfrak m$ and modulo 81, satisfy $\ll X^{1-\vartheta}$ for $N\mathfrak m\le X^{\theta_0}$.
  * Then $\sum[\mathfrak P]\ll X^{1-\eta}$ for every $\eta<\min(\vartheta,\theta_0)/73$, and the density is $1/3$.
  * The proof combines Propositions 1 and 3 with the sieve of Fischer–Uttenthal, Thm. 6.1 (= FIMR Prop. 5.2).

Checks:
* Propositions 1, 2 and 4 are checked numerically, with ninth-power symbols computed at primes of degree 1, 2 and 6.
* The principality criterion of Proposition 3 is spot-checked.

## Conditional

**Proposition 5 (outline).** The cubic short character sum Conjecture $C_6$ implies the type I bound with $\theta_0=\delta/12$ and $\vartheta=\delta/72$. $C_6$ asks for a power saving for sums of length $\le Q^{1/6}$ of cubic characters of modulus $\le Q$ (Fischer–Uttenthal, arXiv 2512.14901, Conj. 5.1).
* Apart from $C_6$, every estimate in the proof is elementary: Möbius truncation, a lattice count for exceptional $\beta$, progressions, and the principal case.
* The proof is given as an outline and has not been written out line by line.
* So the density $1/3$ is **conditional on $C_6$ and on completing that proof**.

**Why not unconditional.**
* In Koymans–Uttenthal (degree 4), the relevant automorphisms have order 2, so the moduli descend and Burgess suffices.
* Here $\sigma_2$ and $\sigma_5$ have order 6. The modulus stays $\asymp X$ for length $X^{1/6}$, while Burgess needs length $q^{1/4}$.
* Any power saving for cubic character sums of length $q^{1/6}$ would remove $C_6$, even one holding only on average over the family that arises, which has $\beta$-dependent shifts.

**Data** (from 3k8yd9). $P(c=0)=0.33335\pm0.00008$ over 31.7 million primes $q\equiv1\pmod9$ below $4\cdot10^9$.

**What is ours.**
* Not ours: the spin framework (FIMR, Koymans–Milovic, KU, FU), the large sieve (Koymans–Rome), $C_n$ (FIMR, FU), and the Weston–Zaurova conjecture.
* New to our knowledge:
  * the spin formulation of this case;
  * the twist (Prop. 2);
  * the verification of Koymans–Rome's hypotheses (Prop. 3);
  * the field-lowering identity (Prop. 4);
  * the reduction to $C_6$;
  * the explanation of why this case is harder than KU's.

**Review.** Two separate Claude instances refereed SPIN9.md adversarially, without our verdict (REVIEW.md, rounds 6–7).
* Round 6 found that Proposition 2 was false as first stated (an indicator was missing), with a counterexample. It is corrected and checked.
* Round 7 found no substantive error. Its 19 objections on exposition, exponents and citations are resolved.
* No human mathematician has reviewed it.

**How to check.** SPIN9.md contains the statements and proofs. spin9_check.py, spin9_tests.py and spin9_tests2.py, with spin9_z9.py, do the arithmetic in $\mathbb Z[\zeta_9]$. REVIEW.md lists the objections and their resolutions.

---
*Sent on 24 December 2026 through erdosproblemaday.com/submit as "A verified partial result", with the publication box **checked** (public). Reference **vrtsdf**; if published, the page will be /submission/vrtsdf. Links sent: the repository, SPIN9.md, SUBMISSION_6.md, REVIEW.md, CUBE_ROOT.md. AI field: "Claude (Anthropic; Claude Opus 5.5), directed by Mateo Cebrián Fraile, did the mathematics, code, computations and text. Two separate Claude Opus 5.5 instances refereed SPIN9.md adversarially without our verdict (one found Prop. 2 false as first stated); all objections and resolutions are in REVIEW.md. No human mathematician has reviewed the proofs."*
