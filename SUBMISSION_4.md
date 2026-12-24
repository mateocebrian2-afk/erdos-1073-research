**Erdős #1073: update to ffvjqc. A barrier at $Y^{8/5}$ for the size constraints behind Theorem T; factorials modulo almost all primes; a Bernoulli-number criterion for the conditional "no"**

Mateo Cebrián Fraile · 24 December 2026 · repository: https://github.com/mateocebrian2-afk/erdos-1073-research · This adds to ffvjqc (Theorem T), which stands unchanged. It also sharpens the "doubly forced family" of xuwyyx.

We do not settle the question. This update proves three things. First, the exponent $8/5$ in Theorem T's bound $G(Y)\ll Y^{8/5}(\log Y)^{-4/5}$ cannot be improved by any argument that uses only the size constraints listed in §1. These are all the size constraints used in our work. Second, Lemma T gives new statements about $n!\bmod p$ for almost all primes. Third, the single non-standard hypothesis behind our conditional negative answer becomes an explicit congruence for a Bernoulli number modulo 3.

**Notation.** $A(x)$, $N_p=\{n<p: p\mid n!+1\}$, $G(Y)=\sum_{p<Y}|N_p|$ and $F_h(X)=(X+1)\cdots(X+h)-1$ are as in ffvjqc. $R_{h,h'}=\mathrm{Res}(F_h(X),F_{h'}(X+h))$, and $B(h,h')=h(h'\log(2h+h'+2)+1)$ is the bound $\log|R_{h,h'}|\le B(h,h')$ of Lemma T(1).

## 1. Proposition B: $Y^{8/5}$ is the limit of the size constraints behind Theorem T [proved]

Let $S_p=\{n<p: n!\equiv\lambda\}$ for $Q<p\le2Q$. Put $\tau_p(h,h')=\#\{x: x,\,x+h,\,x+h+h'\in S_p\}$ (all triples, consecutive or not) and $\pi_p(d)=\#\{x: x,\,x+d\in S_p\}$. The size constraints used anywhere in this work are the following.
* (T) $\sum_p\tau_p(h,h')\log p\le B(h,h')$ for all $h,h'$. A triple start is a common root of $F_h(X)$ and $F_{h'}(X+h)$ mod $p$.
* (S) $\pi_p(d)\le d$ for all $p,d$, since each such $x$ is a root of $F_d$ (Stewart).
* (A) $\#\{p: x,x+h\in S_p\}\le\log|F_h(x)|/\log Q$ for $x\ge0$, $h\ge1$, $(x,h)\ne(0,1)$, since $p\mid F_h(x)$. This is the input of Lemma A, the averaged form of Stewart's lemma.
* (A′) For $\lambda=-1$: $\#\{p: x\in S_p\}\le\log(x!+1)/\log Q$ ("counting from $n$").
* (W) For $\lambda=-1$: $\#\{p: p-1-j\in S_p\}\le\log|j!-(-1)^j|/\log Q$ (witnesses near $p$, by reflection).

**Claim.** For large $Q$ there are sets $S_p\subseteq[0,p-1]$ satisfying (T), (S), (A), (A′) and (W) with $\sum_p|S_p|\ge(100^{-1/5}+o(1))Q^{8/5}(\log Q)^{-4/5}$.
* So no argument using only these constraints beats Theorem T. That includes non-consecutive triples, Hölder-type combinations, Stewart prime by prime, Lemma A, counting from $n$ and witnesses near $p$. Configurations of $\ge4$ solutions are covered only in a modelling sense, not proved: sizes bound the relevant gcd of resultants only by the smaller resultant.
* Improving $\theta=3/5$, and with it the constant $0.537960$, needs arithmetic information beyond sizes: which primes divide the $R_{h,h'}$, or how the roots of $F_h$ are distributed modulo primes.

*Construction.* Let $H=\lceil(100Q^2/\log Q)^{1/5}\rceil$, $a=|(H/2,H]\cap\mathbb Z|$, $X=\lceil Q^{0.7}\rceil$. For each $p$ independently, $S_p$ is a random offset in $[X,X+H)$ plus the partial sums of $t=\lfloor(Q-X-H)/H\rfloor$ i.i.d. gaps uniform on $(H/2,H]$.

*Proof sketch.*
* *Renewal bounds.* The probability $u(z)$ that $z$ is a partial sum satisfies $u(z)\le1/a$; so $m$ given points lie in $S_p$ with probability $\le a^{-(m-1)}$. Also $\Pr(x\in S_p)\le2/H$.
* *(T).* $\tau_p=0$ unless $h,h'>H/2$. Then $\mathbb E\sum_p\tau_p\log p\le(4+o(1))Q^2/H^3\le B/2$; this needs $H^5\log H\ge(32+o(1))Q^2$, and the choice of $H$ gives $40$. Bernstein's inequality gives failure probability $\exp(-\Omega(Q^{1/5}(\log Q)^{-3/5}))$ per pattern; then take a union bound.
* *(S).* Factorial moments over chains: $\mathbb E\binom{\pi_p(d)}k\le ak(16eQ/H^3)^k$ for $k>H/2$.
* *(A), (A′).* Chernoff bounds. The means $\ll Q^{1/5}$ and $\ll Q^{3/5}$ are far below the budgets $\ge0.3H\asymp Q^{2/5}$ and $\ge0.6Q^{0.7}$; this is why $S_p\subseteq[Q^{0.7},Q)$.
* *(W).* By Hoeffding, $\max S_p\le0.76Q$, so $j\ge0.2Q$ and the budget exceeds $\pi_Q$. ∎

*Numerical check* (every prime of the block):
* $Q=10^5$ and $10^6$ (8392 and 70,435 primes): (T) for all triples with $h,h'\le8H$, resp. $2H$, worst ratio $0.34$; (S) for all $d$, $0.27$; (A) for all $x$ and $h\le4H$, resp. $H$, $0.12$; (A′) $0.06$; (W) $10^{-3}$.
* $Q=10^7$ (606,028 primes): (T) for consecutive triples only ($h,h'\le H$), $0.36$; (S) $0.11$; (A) on the three lowest $x$-blocks, $0.04$; (A′) $0.03$.
* The sets reach $0.37$–$0.39\,Q^{8/5}(\log Q)^{-4/5}$.

*Scope.* The budget is the Lemma T(1) bound; the true $\log|R_{h,h'}|$ is $0.58$–$0.72$ of it for $h,h'\le32$. The claim covers $M\asymp Q$ only, and does not model the reflection $n\mapsto p-1-n$.

## 2. Factorials modulo almost all primes [proved, from Lemma T]

* **Corollary 1.** For all but $O(Q^{1-4\delta})$ primes $p\in(Q,2Q]$: for every interval of length $\le Q^{1/4-\delta}$ and every $\lambda\not\equiv0$, at most two $n$ in it have $n!\equiv\lambda\pmod p$. So an interval of length $N$ contains at least $N/2$ distinct values. *Proof:* $p$ is exceptional only if it divides some $R_{h,h'}$ with $h+h'<Q^{1/4-\delta}$, and together these have at most $Q^{1-4\delta}$ prime factors in $(Q,2Q]$. "Twice" cannot be replaced by "once", since $0!=1!$.
* **Corollary 2.** For all but $O(Q^{1-\varepsilon}\log Q)$ primes $p\in(Q,2Q]$, every interval $I\subseteq[0,p-1]$ of length $N\in[Q^{1/4},2Q]$ has at most $\ll N^{4/5}Q^{-1/5+\varepsilon}$ solutions of $n!\equiv\lambda$ for each $\lambda\not\equiv0$, and at least $\gg(NQ)^{1/5}Q^{-\varepsilon}$ distinct values. This beats Stewart's $N^{2/3}$ for all $N\le p$, and the $\sqrt N$ bound for $N\le Q^{2/3-4\varepsilon}$. *Proof:* Markov's inequality applied to Theorem T, over dyadic $N$.

Klurman–Munsch (JTNB 2017, §3) already average over primes for these polynomials. They count the roots of $t(t+1)\cdots(t+n-1)-1$ via the prime ideal theorem to show that $n!$ misses many residues on average. We know of no earlier almost-all results on multiplicities or on distinct values in short intervals.

## 3. Proposition C: a Bernoulli-number criterion for the cube root [proved]

In xuwyyx, the answer is no if, for $\ge S^c$ odd $s\le S$, both $p=\frac{9s^2+1}2$ and $q=\frac{27s^2+1}4$ are prime and $((q-1)/3)!\equiv1\pmod q$. Then $pq\mid(p-1)!+1$, and $A(x)\ge((x-1)/35)^{c/4}$. The first condition is Bateman–Horn. For the second, let $m=\frac{q-1}3$, $\chi$ a cubic character mod $q$, $\psi=(\frac\cdot3)$ and $T=\sum_{0<a<q/3}\chi(a)\in\mathbb Z[\omega]$. Bernoulli numbers are normalized as in Washington §4.1.
1. $T\equiv-\bar\chi(m!)\pmod 3$. So $m!\equiv1$ iff $T\equiv-1\pmod3$.
2. $T=\frac{\sqrt3}{2\pi}\tau(\chi)L(1,\bar\chi\psi)=-\frac12\bar\chi(3)B_{1,\chi\psi}$, and $B_{2,\chi}\equiv-\chi(3)T\equiv-B_{1,\chi\psi}\pmod 3$. So $((q-1)/3)!\equiv1$ iff $B_{2,\chi}\equiv\chi(3)\pmod3$, a condition on $L(-1,\chi)$ for the real cubic field of conductor $q$.
3. $N(T)=h^-(K)$ for the imaginary sextic field $K$ of conductor $3q$ (unit index 1), and $h^-(K)\equiv1\pmod 3$.

*Proof.*
* (1): By Jacobi's congruence (our third-index lemma), $m!$ is a cube root of unity mod $q$. Since $q\equiv7\pmod{27}$, $m\equiv-1\pmod3$, and $\chi$ is injective on cube roots of unity. Then $\chi(m!)=\omega^{N_1-N_2}$, and counting gives $T\equiv m-(N_1-N_2)(1-\omega)\pmod 3$.
* (2): Pólya's expansion, $\sin(2\pi n/3)=\frac{\sqrt3}2\psi(n)$, Washington Thm 4.9, and the Gauss sum of $\bar\chi\psi$. The congruence for $B_{2,\chi}$ is elementary: $a^2\equiv[3\nmid a]\pmod 3$ and $\sum_{3\mid a<q}\chi(a)=\chi(3)T$. It is Kummer's congruence $L_3(0,\chi)\equiv L_3(-1,\chi)$ in this case.
* (3): Washington Thm 4.17 with $B_{1,\psi}=-\frac13$. The unit index is 1, because $(3)$ is not the square of an ideal of the real cubic field, where 3 is unramified. ∎

*Checks.* Exact computation in $\mathbb Z[\omega]$:
* (1) and (2) hold for all 87 level-0 primes $q\le3\cdot10^6$, both the $B_1$ and the $B_2$ forms.
* The general form $T\equiv\frac{q+2}3-\bar\chi(m!)\pmod3$ holds for all 9049 primes $q\equiv1\pmod 3$ below $2\cdot10^5$.

*What it is not.* (1) only fixes *which associate* $T$ is. The ideal $(T)$ and $h^-(K)=N(T)$ do not see this, so it is not a Mordell-type class-number congruence, and Cohen–Lenstra heuristics do not apply to it. Nor is it a function of the argument of the cubic Gauss sum. Normalize $\chi$ by $J(\chi,\chi)=\frac{1+3s}2+3s\omega$. Over the 397 level-0 primes $q\le10^8$, the joint distribution of $\chi(m!)$ and of the cube root $g(\chi)/(\sqrt q\,e^{i\arg J/3})$ is consistent with independence ($\chi^2=5.3$, 4 d.f.). So the conditional answer now reads: Bateman–Horn for $18t^2+18t+5$, $27t^2+27t+7$, plus $B_{2,\chi}\equiv\chi(3)\pmod 3$ for $\ge S^{-o(1)}$ of the family. We know of no result on the latter.

## Status and what is not ours

* *Status.* The answer is still open. The data agree with our model, which predicts no ($A(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$). The upper bound stays at order $x/\log x$, with constant $0.537960$. By Proposition B, the size constraints (T), (S), (A), (A′), (W) cannot improve the exponent $8/5$ in $G(Y)$, and hence that constant. For the answer no, every route needs, for at least $x^c$ values of $n$, two prime factors of $n!+1$ (counted with multiplicity) whose product is below $x$. The structured route also needs the congruence above.
* *Not ours.* Stewart's lemma; Schur's irreducibility; Klurman–Munsch's averaging of roots of $F_h$; Pólya's expansion; Washington Thm 4.9, 4.17 and Cor. 5.13; Jacobi's congruence and the level-0 Jacobi primes of Cosgrave–Dilcher; Bernstein's inequality.

## Review and how to check

**Review.** A separate Claude instance acted as adversarial referee in several rounds and was not told our verdict. It found no fatal error. [REVIEW.md](https://github.com/mateocebrian2-afk/erdos-1073-research/blob/main/REVIEW.md) lists each objection and its resolution. Among them:
* Proposition B was rebuilt twice: the first construction violated the all-triples budget and Stewart's bound, and the second violated (A) and (A′).
* Proposition C was reframed, because it is not a class-number criterion.
* $Q_K=1$ was added, and the elementary proof of the $B_2$ congruence.
* Klurman–Munsch is now credited.

**How to check.** UPPER_BOUND.md (Proposition B), FACTORIALS_MOD_P.md, JACOBI_FAMILY.md (Proposition C), and paper/erdos1073.pdf (Propositions 3.6 and 5.10). The code is barrier_random.c, bernoulli_mod3.c, gauss_cube.c and cubic_mordell.py, each with its log. RESEARCH.md keeps the state, the failed attempts and the next step.

**Who did what.** Claude (Anthropic; Claude Opus 5.5), in sessions directed by Mateo Cebrián Fraile, did the mathematics, the code, the computations and this text. The only review was by another Claude instance; no human mathematician and no model from another family has reviewed the proofs.

**Who did what (form field).** Claude (Anthropic; Claude Opus 5.5), in sessions directed by Mateo Cebrián Fraile, did the mathematics, the code, the computations and this text. A separate Claude Opus 5.5 instance acted as adversarial referee in three rounds without being told our verdict; every objection and its resolution is in REVIEW.md. No human mathematician and no model from another family has reviewed the proofs.

---
*Sent through erdosproblemaday.com/submit on 24 December 2026 as "a verified partial result", read by email only (publication box unchecked); reference k3zksg. The text above, without the "Who did what" paragraph, is exactly what was sent as the write-up; links: the repository, SUBMISSION_4.md, paper/erdos1073.pdf, REVIEW.md, UPPER_BOUND.md, JACOBI_FAMILY.md.*
