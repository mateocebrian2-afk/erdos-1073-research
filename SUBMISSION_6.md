**Erdős #1073: update to 3k8yd9. The cube class of ((q−1)/3)! on q ≡ 1 (mod 9) as a spin over Q(ζ₉): unconditional type II, type I reduced to short cubic character sums — density 1/3 conditional on Conjecture C₆**

Mateo Cebrián Fraile · 24 December 2026 · repository: https://github.com/mateocebrian2-afk/erdos-1073-research · This follows 3k8yd9 (CUBE_ROOT.md). It does not change the status of #1073 and does not concern the level-0 primes used by our conditional "no". We tried to prove unconditionally that the density of $q\equiv1\pmod9$ with $((q-1)/3)!$ a cubic residue is $1/3$. That did not land. This note records exactly how far the spin method goes.

**Context.** By 3k8yd9 (Corollary A2), this density is $1/3$ iff $\delta^1_9(E)=1/3$ for $E:y^2=x^3+16$. That is the case $m=9$, $K=\mathbb Q(\sqrt{-3})$ of Weston–Zaurova (Conj. 3.1, Prop. 3.3(4)). It is outside the scope of Koymans–Uttenthal (MPCPS 179 (2025)), who prove $m=3$ for $K\ne\mathbb Q(\sqrt{-3})$ and remark that higher $m$ "would be conditional on short character sum conjectures".

## What is proved

The setting is $M=\mathbb Q(\zeta_9)$ and $K=\mathbb Q(\omega)$. For an ideal $\mathfrak a$ of $M$ prime to 3, put $[\mathfrak a]=(\sigma(\alpha_{\mathfrak a})/\mathfrak a)_9$, where $\alpha_{\mathfrak a}$ is the primary generator of $N_{M/K}\mathfrak a$ and $\sigma$ is complex conjugation.

* **Proposition 1.** On primes of degree 1, $[\mathfrak P]=\omega^{\mp c(q)}$. Moreover $\sum_{N\mathfrak P\le X}[\mathfrak P]=9A(X)-3T(X)$, so the density is $1/3$ iff this sum is $o(X/\log X)$.
* **Proposition 2 (twisted multiplicativity).**
  $$[\mathfrak a\mathfrak b]=[\mathfrak a][\mathfrak b]\Phi,\qquad\Phi(\mu,\nu)=\kappa\cdot\mathbf 1_{(\nu,\sigma_8\mu)=1}\cdot(\sigma_5\mu\,\sigma_2\mu^2/\nu)_3,$$
  with $\kappa$ depending only on classes modulo 81. The $\sigma_8$ part of the twist is only a coprimality condition. The pair $\sigma_2,\sigma_5$ gives an oscillating cubic symbol.
* **Proposition 3 (type II, unconditional).** Koymans–Rome's abstract large sieve (Compositio 160 (2024), Prop. 4.3) applies, with $\ell=3$, $n=6$, bad set the cubes, $C_2=2/3$. It gives a saving $\min(X,Y)^{-1/27}+\max(X,Y)^{-1/36}$.
* **Proposition 4 (type I, field lowering).** For $\gamma=a+\beta$ ($a\in\mathbb Z$):
  * the $\sigma_8$ factor lowers to a coprimality indicator;
  * the $\sigma_2$ and $\sigma_5$ factors merge into the single cubic character $((a+\beta)/\mathfrak c_{\sigma_2}(\beta))_3^2$, where $\mathfrak c_{\sigma_2}$ is the part of $\sigma_2\beta-\beta$ prime to 3.

  So the type I sums become cubic Dirichlet character sums of length $\ll X^{1/6}$ to moduli $\ll X$.

All four propositions are checked numerically, with ninth-power symbols computed at primes of degree 1, 2 and 6.

## What is conditional

**Theorem B.** Assume the cubic short character sum Conjecture $C_6$: a power saving for sums of length $\le Q^{1/6}$ of cubic characters of modulus $\le Q$ (Fischer–Uttenthal, arXiv 2512.14901, Conj. 5.1). Then $\sum[\mathfrak P]\ll X^{1-\eta}$, so the density is $1/3$.

* The type I bookkeeping is given in outline (SPIN9.md §5.2). Apart from $C_6$, every estimate in it is elementary, but it has not been written out line by line.
* So Theorem B is conditional on $C_6$ **and** on completing that outline.

**Why not unconditional.**
* In Koymans–Uttenthal (degree 4), both elements of $\sigma H$ have order 2. The moduli therefore descend to subfields, and lowering gives length $X^{1/4}$ against modulus $X^{1/2}$, within reach of Burgess.
* Here $\sigma_2$ and $\sigma_5$ have order 6, and $\mathfrak c_{\sigma_2}$ is stable under no nontrivial automorphism. The modulus stays $\asymp X$ for length $X^{1/6}$, while Burgess needs length $q^{1/4}$.
* What would suffice is any power saving for cubic character sums of length $q^{1/6}$, even only on average over the family that arises, which has $\beta$-dependent shifts.

**Data** (from 3k8yd9). $P(c=0)=0.33335\pm0.00008$ over 31.7 million primes $q\equiv1\pmod9$ below $4\cdot10^9$.

**What is ours.**
* Not ours: the spin framework (FIMR, Koymans–Milovic, KU, FU), the large sieve (Koymans–Rome), $C_n$ (FIMR, FU), and the Weston–Zaurova conjecture.
* New to our knowledge:
  * the spin formulation of this case over $\mathbb Q(\zeta_9)$;
  * the computation of the twist (Prop. 2);
  * the verification of Koymans–Rome's hypotheses (Prop. 3);
  * the field-lowering identity (Prop. 4) and its consequence that $C_6$ suffices;
  * the explanation of why this case is harder than KU's.

**Review.** Separate Claude instances refereed SPIN9.md adversarially without being told our verdict (REVIEW.md, rounds 6–7).
* The first found that Proposition 2 was false as first stated (the indicator was missing), with an explicit counterexample. It is corrected and checked.
* The other objections (bookkeeping in the outline, real $\beta$, overclaims, citations) are resolved.

**How to check.** SPIN9.md contains the statements and proofs. spin9_check.py and spin9_tests.py (with spin9_z9.py) do the arithmetic in $\mathbb Z[\zeta_9]$ and test Propositions 1–4. REVIEW.md lists the objections and their resolutions.
