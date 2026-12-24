# A structured family of terms: Wilson at $p$, third index at $q$

**Mateo Cebrián Fraile** · 23 December 2026 · Proposition 1 and the classification are proved; Theorem 2 is conditional; the rest is computation. Not peer reviewed.

Every term of A256519 needs one witness $n$ that solves $n!\equiv-1$ modulo two primes at once. In all earlier models (ours, Jain's, Rusakiewicz's) at least one of the two congruences holds "by chance", with probability about $1/q$. This file describes a family where **both congruences are forced by structure**, up to a single cube-root-of-unity condition at one prime. It uses Wilson's theorem at one prime and the third-index lemma of [SPECIAL_INDICES.md](SPECIAL_INDICES.md) at the other.

## 1. The family

**Proposition 1.** Let $s$ be odd, and put
$$p=\frac{9s^2+1}{2},\qquad q=\frac{27s^2+1}{4}\qquad(\text{so } 3p-1=2q,\ \ p-1=\tfrac{2(q-1)}3).$$
Suppose $p$ and $q$ are prime. Then
$$pq\mid(p-1)!+1\iff \Big(\frac{q-1}3\Big)!\equiv1\pmod q .$$
In that case $u=pq\le35s^4$ is counted by $A$, with witness $p-1$.

*Proof.* $p\mid(p-1)!+1$ by Wilson. Since $4q=1^2+27s^2$, the representation $4q=r^2+27s^2$ with $r\equiv1\pmod3$ has $r=1$. By part 3 of the third-index lemma, $\frac{2(q-1)}3\in N_q$ if and only if $m!\equiv1$, where $m=\frac{q-1}3$. Finally $\frac{2(q-1)}3=\frac{9s^2-1}2=p-1$, and $pq=(243s^4+36s^2+1)/8\le35s^4$. ∎

With $s=2t+1$ the two primes are $p=18t^2+18t+5$ and $q=27t^2+27t+7$. The primes $q$ of this shape are exactly the level-0 Jacobi primes of Cosgrave and Dilcher ([CD17, Thm 22(a)], via Jacobi's congruence: $(m!)^3\equiv1/r$, part 1 of the lemma). For them, $m!$ is one of the three cube roots of unity mod $q$. The family needs the root $1$.

The first member is $s=23$: $2381\cdot3571=8502551$, with witness $2380$. Below $10^{14}$ there are 8 members, and 92 with $s\le20000$ (§3). They are exactly the terms $pq$ with $2q=3p-1$ in J. Rusakiewicz's complete list.

## 2. Consequence for Erdős's question

**Theorem 2 (conditional).** Suppose that for some $c>0$ and arbitrarily large $S$, at least $S^c$ odd $s\le S$ satisfy: $p$ and $q$ are prime and $((q-1)/3)!\equiv1\pmod q$. Then $A(x)\ge((x-1)/35)^{c/4}$ for arbitrarily large $x$ (take $x=35S^4+1$). So the answer to Erdős's question is **no**.

*Proof.* Distinct $s$ give distinct $u=pq$ (their least prime factors $p$ differ), and each such $u\le35S^4$. Take $x=35S^4+1$. ∎

The hypothesis splits into two parts:
* **(BH)** $18t^2+18t+5$ and $27t^2+27t+7$ are simultaneously prime for $\gg T/\log^2T$ values $t\le T$. This is the Bateman–Horn conjecture for this pair. The pair is admissible: neither polynomial ever vanishes mod 2 or 3, and the two never vanish together mod any prime, because $3g_1-2g_2=1$. The constant is $C=8.863$.
* **(CR)** Among these $t$, the cube root of unity $((q-1)/3)!\bmod q$ equals $1$ for a proportion bounded below, or even for a proportion $\ge T^{-o(1)}$.

Together they give $A(x)\ge x^{1/4-o(1)}$. If the root is equidistributed, they give the family's share $\approx\frac{2C}{3}\big(\frac{8}{243}\big)^{1/4}\frac{x^{1/4}}{\log^2x}\approx2.5\,\frac{x^{1/4}}{\log^2x}$, about 7.7 at $x=10^{14}$, against 8 observed.

**What changes compared with [CONDITIONAL.md](CONDITIONAL.md).** Hypothesis W(K, c) there asks for many coincidences $(p-1)!\equiv-1\pmod q$ between two unrelated primes. Here the two-prime coincidence has disappeared. What remains is (BH), which is a standard conjecture (though even one quadratic polynomial taking infinitely many prime values is open), and (CR), which concerns a single prime. (CR) plays the role, for $\frac{q-1}3$, of the sign in Mordell's theorem; Proposition C below turns it into a congruence for a Bernoulli number modulo 3, but not into a class-number condition. The family gives only $x^{1/4}$, not the predicted $x^{1/2}$, but any power of $x$ settles the question.

## 3. Computation

[jacobi_family.c](jacobi_family.c) computes $m!\bmod q$ for every prime $q=(27s^2+1)/4$, $s\le12000$ odd ($q<10^9$, 1109 primes). [jacobi_bh.py](jacobi_bh.py) compares with Bateman–Horn. Output: [jf_12000.txt](jf_12000.txt), [jacobi_members.txt](jacobi_members.txt).

| $s\le$ | $p,q$ both prime | Bateman–Horn | ratio | members ($m!\equiv1$) | BH/3 |
|---|---|---|---|---|---|
| 1000 | 22 | 29.8 | 0.74 | 5 | 9.9 |
| 2000 | 52 | 46.5 | 1.12 | 13 | 15.5 |
| 4000 | 80 | 74.9 | 1.07 | 21 | 25.0 |
| 8000 | 136 | 123.7 | 1.10 | 35 | 41.2 |
| 12000 | 192 | 167.6 | 1.15 | 53 | 55.9 |
| 20000 | 278 | 247.6 | 1.12 | 92 | 82.5 |

**Which cube root.** Over all 1109 level-0 Jacobi primes with $s\le12000$, $m!\equiv1$ for 356 (32.1%), against $\frac13$. Among the pairs with $p$ prime too it holds for 53 of 192 with $s\le12000$, and for 39 of 86 with $12000<s\le20000$ ([jf_12000_20000_pprime.txt](jf_12000_20000_pprime.txt)). Overall that is 92 of 278 (33.1%), so the root shows no dependence on whether $p$ is prime. We looked for a rule and found none:
* the root is independent of the cubic character of 2 (counts 373, 364, 372 for the three possible offsets);
* it is not a combination of cubic characters of the primes below 200 (the linear system over $\mathbb F_3$ is inconsistent);
* there is a weak dependence on $s\bmod3$ ($\chi^2=10.7$ on 4 degrees of freedom), not significant after the other moduli we tried;
* $s$ itself is always a cube mod $q$, since $27s^2\equiv-1$.
* it is not a combination of cubic characters of expressions in $s$ either: $as+b$ for 20 pairs $(a,b)$ with $|a|\le27$, $|b|\le3$, $(3s\pm1)/2$, $(s\pm1)/2$, $(9s^2+1)/2$, together with the primes up to 13. The system over $\mathbb F_3$ has 724 inconsistent rows out of 1107, against 727 for random labels ([cube_rule_s_test.py](cube_rule_s_test.py), [log](cube_rule_s_test.log)).
* it is not a product of cubic residue symbols $(\beta/\pi)_3$, $\pi=(1+3s\sqrt{-3})/2$, over $\omega$ and the 41 smallest primes $\beta$ of $\mathbb Z[\omega]$ (norm $\le200$). The linear system over $\mathbb F_3$ is inconsistent in 729 of 1107 equations, and no single symbol does better than the maximum expected by chance ([cubic_symbol_test.py](cubic_symbol_test.py)). So the condition is not a Chebotarev condition in any small Kummer extension, and it cannot be absorbed into a Bateman–Horn conjecture with splitting conditions.

**A Bernoulli-number criterion for the cube root (23 December 2026; revised after review).** Notation: $B_{n,\varphi}$ is the generalized Bernoulli number of a primitive character $\varphi$ of conductor $f$, normalized as in Washington, *Introduction to Cyclotomic Fields*, §4.1. So $B_{1,\varphi}=f^{-1}\sum_{a=1}^f\varphi(a)a$ for $\varphi\ne1$, and $B_{2,\chi}=q^{-1}\sum_{a=1}^{q-1}\chi(a)a^2$ for even $\chi$ of conductor $q$.

*Proposition C.* Let $q$ be prime with $4q=1+27s^2$, $m=\frac{q-1}3$, $\chi$ a cubic character mod $q$, $\psi=(\frac{\cdot}{3})$, $\omega=e^{2\pi i/3}$, and $N_j=\#\{0<a<q/3:\ \chi(a)=\omega^j\}$. Put
$$T=\sum_{0<a<q/3}\chi(a)=(N_0-N_2)+(N_1-N_2)\,\omega\ \in\mathbb Z[\omega].$$
1. $T\equiv-\bar\chi(m!)\pmod{3\mathbb Z[\omega]}$. In particular $m!\equiv1\pmod q$ if and only if $T\equiv-1\pmod 3$.
2. $T=\frac{\sqrt3}{2\pi}\,\tau(\chi)\,L(1,\bar\chi\psi)=-\frac12\,\bar\chi(3)\,B_{1,\chi\psi}$. Consequently $B_{1,\chi\psi}\equiv-B_{2,\chi}\equiv-\chi(3)\bar\chi(m!)\pmod3$, so $m!\equiv1\pmod q$ if and only if $B_{2,\chi}\equiv\chi(3)\pmod 3$.
3. $N(T)=h^-(K)$, where $K$ is the imaginary sextic field of conductor $3q$ cut out by $\chi\psi$. Moreover $h^-(K)\equiv1\pmod3$.

*Proof.*
* (1) From $4q\equiv1\pmod{27}$ we get $q\equiv7\pmod{27}$, so $m\equiv2\pmod9$ and $3\nmid m$. Hence $\chi$ is injective on the cube roots of unity mod $q$: for $\zeta=g^m$, $\chi(\zeta)=\chi(g)^m\ne1$. By the third-index lemma, $m!$ is one of these roots. Put $d=N_1-N_2$. Then $\chi(m!)=\prod_{a\le m}\chi(a)=\omega^{N_1+2N_2}=\omega^d$. Since $N_0+N_1+N_2=m\equiv-1\pmod 3$, we get $T\equiv-1-d(1-\omega)\equiv-\omega^{-d}\pmod 3$, using $\omega^{-1}\equiv1+(1-\omega)\pmod3$. The three cube roots of unity are distinct mod 3.
* (2) $\chi$ is even and primitive. Pólya's expansion gives $\sum_{0<a<q/3}\chi(a)=\frac{\tau(\chi)}\pi\sum_{n\ge1}\bar\chi(n)\frac{\sin(2\pi n/3)}n$ (conditionally convergent), and $\sin(2\pi n/3)=\frac{\sqrt3}2\psi(n)$.
  * The character $\varphi=\bar\chi\psi$ is odd and primitive of conductor $3q$, so $L(1,\varphi)=\pi i\,\tau(\varphi)B_{1,\bar\varphi}/(3q)$ (Washington, Thm 4.9). Use $\tau(\varphi)=\bar\chi(3)\psi(q)\tau(\bar\chi)\tau(\psi)$, $\tau(\psi)=i\sqrt3$, $\tau(\chi)\tau(\bar\chi)=q$ and $\psi(q)=1$. With (1), $B_{1,\chi\psi}=-2\chi(3)T\equiv-\chi(3)\bar\chi(m!)$.
  * For $B_{2,\chi}$ the argument is elementary. We have $a^2\equiv[3\nmid a]\pmod3$, $\sum_{a<q}\chi(a)=0$ and $\sum_{3\mid a<q}\chi(a)=\chi(3)T$. So $\sum_{a<q}\chi(a)a^2\equiv-\chi(3)T$, and since $q\equiv1\pmod3$, $B_{2,\chi}\equiv-\chi(3)T\equiv-B_{1,\chi\psi}\pmod 3$. This holds for every prime $q\equiv1\pmod3$. It is the same as Kummer's congruence $L_3(0,\chi)\equiv L_3(-1,\chi)$ for the 3-adic $L$-function, whose Teichmüller character is $\psi$ (Washington, Cor. 5.13). So the reformulation through $L(-1,\chi)$ is equivalent to $T\bmod3$ by elementary means.
* (3) The characters of $K$ are $1,\chi,\bar\chi,\psi,\chi\psi,\bar\chi\psi$. So $K=K^+(\sqrt{-3})$, where $K^+$ is the real cubic field of conductor $q$. Also $w_K=6$: a root of unity of order $n$ in $K$ needs $\varphi(n)\mid6$, and $n=4,7,9$ are excluded because the only quadratic subfield is $\mathbb Q(\sqrt{-3})$ (so $i,\zeta_7\notin K$) and $9\nmid3q$.
  * The unit index is $Q_K=1$. Otherwise there is a unit $\eta$ with $\eta/\bar\eta=-1$, after multiplying by a cube root of unity. Then $K=K^+(\sqrt{-\varepsilon})$ with $\varepsilon=\eta\bar\eta$ totally positive, so $\varepsilon/3$ is a square in $K^+$ and $(3)$ is the square of an ideal of $K^+$. That is impossible, because 3 is unramified in $K^+$.
  * The analytic class number formula $h^-=Q_Kw_K\prod_{\varphi\text{ odd}}(-\frac12B_{1,\varphi})$ (Washington, Thm 4.17), with $B_{1,\psi}=-\frac13$, gives $h^-(K)=|B_{1,\chi\psi}|^2/4=N(T)$.
  * By (1), $T$ is prime to $1-\omega$, so $N(T)\equiv1\pmod 3$. ∎

*Checks:*
* [bernoulli_mod3.c](bernoulli_mod3.c) ([log](bernoulli_mod3.log)) is exact, in $\mathbb Z[\omega]$:
  * parts (1) and (2), both the $B_1$ and the $B_2$ forms, hold for all 87 level-0 primes $q\le3\cdot10^6$; $m!\equiv1$ for 31 of them;
  * the general form of (1), $T\equiv\frac{q+2}3-\bar\chi(m!)\pmod3$, holds for all 8,988 primes $q\equiv1\pmod3$ below $2\cdot10^5$ and for the 61 level-0 primes above $2\cdot10^5$ in [bernoulli_mod3.log](bernoulli_mod3.log) (9,049 in all). It has a three-line proof (CUBE_ROOT.md §3).
* [cubic_mordell.py](cubic_mordell.py) ([log](cubic_mordell.log)): Dirichlet's $L$-value agrees to the accuracy of the truncated series. The norms $N(T)=h^-(K)$ are $1,4,67,52,196,163,271,364$ for $q=7,61,331,547,1951,2437,3571,4219$.

*What the criterion is and is not.* Each residue class prime to 3 in $\mathbb Z[\omega]$ contains exactly one of the six associates $\pm\omega^jT$, so part (1) only says *which* associate $T$ is. The ideal $(T)$ and the class number $h^-(K)=N(T)$ do not see this. In Mordell's theorem the corresponding quantity is a rational integer fixed by its sign, which is why the criterion there becomes $h(-p)\bmod4$. So Proposition C is a Bernoulli-number criterion, not a class-number congruence, and it is not of Cohen–Lenstra type. The ingredients of (2) and (3) are classical (Pólya's expansion, Washington Thm 4.9 and 4.17, Kummer congruences). We have not seen them combined with the third-index lemma.

*The cube root is not the argument of the cubic Gauss sum.* Stickelberger's congruence $g(\chi)\equiv-\lambda^m/m!\pmod{\bar{\mathfrak P}^{m+1}}$ ($\lambda=\zeta_q-1$; $\bar{\mathfrak P}$ is the prime of $\mathbb Q(\omega,\zeta_q)$ above $\bar\pi$, where $\chi$ is the corresponding power of the Teichmüller character; CUBE_ROOT.md §3 states the same congruence at $\mathfrak P$) shows that $m!$ picks out which of the three cube roots of $qJ(\chi,\chi)$ is $g(\chi)$, but in the $\lambda$-adic sense. The archimedean choice is a different invariant. Normalize $\chi$ by $J(\chi,\chi)=\frac{1+3s}2+3s\,\omega$, and write $\chi(m!)=\omega^k$ and $g(\chi)=\sqrt q\,e^{i\operatorname{Arg}J/3}\,\omega^e$. Over the 397 level-0 primes $q\le10^8$, the joint distribution of $(e,k)$ is consistent with independence: the $3\times3$ independence test gives $\chi^2=2.15$ with 4 degrees of freedom, and goodness of fit to the uniform distribution on $(\mathbb Z/3)^2$ gives $\chi^2=5.28$ with 8 degrees of freedom ([gauss_cube.c](gauss_cube.c), [log](gauss_cube.log)). In particular $k$ is not a function of $e$, so the condition of Proposition C is not a disguised statement about the arguments of cubic Gauss sums (Heath-Brown–Patterson).

*What this changes.* Condition (CR) of Theorem 2 is the congruence $B_{2,\chi}\equiv\chi(3)\pmod 3$, a condition on $L(-1,\chi)=-B_{2,\chi}/2$ for the real cubic field of conductor $q$, which must hold for a proportion $\ge S^{-o(1)}$ of the $s$ in the Bateman–Horn family. We know of no result on it, even without the restriction to a thin family.

Up to sign, $m!$ is the reduction mod $q$ of $\Gamma_q(1/3)^{-1}$, where $\Gamma_q$ is Morita's $q$-adic gamma function; by Gross–Koblitz, $\Gamma_q(1/3)^3$ is the cubic Jacobi sum. No closed formula for which cube root it is seems to be known. The slides [Di18] state Theorem 22(a) and do not discuss order 1 against order 3.

**Check against the complete lists.** All 8 members below $10^{14}$ ($s=23,115,193,623,873,1005,1057,1327$) are in Rusakiewicz's list with witness $p-1$, and the three below $10^{12}$ are in ours. A scan of all two-prime terms below $10^{14}$ for witnesses at a fraction $j(r-1)/M$ of one of the primes $r$, $M\le24$ ([structured_scan.py](structured_scan.py)), finds only:
* the known families: $n=p-1$ (89,305), $n=(p-1)/2$ (22,455) and $n=(q-1)/2$ (9,154);
* the third index $\frac23$: 12 times at the larger prime (the 8 members above, plus 4 where the other prime is a chance factor) and 11 times at the smaller prime;
* the sixth indices $\frac16,\frac56$: 8 times, all at level-0 Jacobi primes $\equiv3\pmod4$, as the criterion S of §4 requires; one of them is the M×S member of §4;
* scattered small-prime coincidences, such as the cluster of $n=18$.

## 4. Classification of doubly forced witnesses

Call a witness $n$ *forced* at a prime $r>n$ when $n\in N_r$ follows from one of the structural mechanisms:
* **W:** $n=r-1$ (Wilson).
* **M:** $n=\frac{r-1}2$, $r\equiv3\pmod4$, $h(-r)\equiv1\pmod4$ (Mordell).
* **T:** $n=\frac{2(r-1)}3$, $r$ a level-0 Jacobi prime with $m!\equiv1$ (third-index lemma).
* **S:** $n=\frac{r-1}6$ or $\frac{5(r-1)}6$ (equivalent by the reflection). For level-0 $r$ this holds exactly when $r\equiv3\pmod4$, $((r-1)/2)!\equiv1$ and $m!^2\equiv2^{(r-1)/3}$.

The criterion for S follows from the duplication identity of SPECIAL_INDICES.md: for $k=\frac{r-1}6$ odd, $k!\equiv-(m!)^2/(2^{(r-1)/3}\,h)$. It was checked on all 41 level-0 primes $r\equiv3\pmod4$ below $3\cdot10^6$. The non-level-0 case needs $r^2-27s^2=-2$ (a Pell equation, with exponentially sparse solutions).

**Proposition 3.** If the same $n$ is forced at two distinct primes, the pair of mechanisms is one of:
* W×T: the family of §1;
* W×S: $q=6p-5$, $q=(27s^2+1)/4$, $s\equiv\pm1\pmod 8$;
* M×S: $p=(45s^2-1)/4$, $q=(27s^2+1)/4$, $s\equiv\pm1\pmod8$.

*Proof.* Equate the two indices and use $4r=1+27s^2$ for level-0 primes.
* W×M: $q=2p-1\equiv1\pmod4$, which is not allowed.
* M×T: $3p+1=4q$ forces $p\equiv1\pmod4$, which is not allowed.
* W with the index $\frac56$: $p=3(15s^2+1)/8$ is divisible by 3.
* M with the index $\frac16$: $p=3(3s^2+1)/4$ is divisible by 3.
* T×S, both orders: reduce to $3b^2=12a^2-1$ or $36a^2+1=45b^2$, which are impossible mod 3.
* S×S: $9a^2=45b^2-4$, impossible mod 3.
* Equal mechanisms force $p=q$.
* The remaining combinations are the three listed. ∎

W×S needs a Mordell-sign condition and a cube-root condition, and has no member below $10^{14}$. M×S needs two Mordell signs and a cube root, and has one member below $10^{14}$: $s=985$, $u=6549019\cdot10915031=71482745404589$, witness $5457515=\frac{10915031-1}2=\frac{5(6549019-1)}6$. Its conditions have joint probability about $\frac1{12}$ instead of $\frac13$, on half of the $s$, so about one member is expected below $10^{14}$. The eighth indices of [SPECIAL_INDICES.md](SPECIAL_INDICES.md) add further sparse mechanisms, but their primes form a coincidence set rather than a polynomial family, so Bateman–Horn does not apply to them. A scan of all fractions with denominator $\le60$ finds no other mechanism. So **W×T is the only doubly forced family whose sole non-standard input is one cube-root condition**, and it supplies 8 of the 9 doubly forced terms below $10^{14}$.

**Effect on the asymptotics.** The family has about $x^{1/4}/\log^2x$ members, so it does not change the predicted $A(x)\sim(16+2\sqrt2)\sqrt x/\log^2x$. Its interest is logical: it reduces a negative answer to Bateman–Horn plus a one-prime statement.

## References

* [CD17] J. B. Cosgrave, K. Dilcher, *A role for generalized Fermat numbers*, Math. Comp. 86 (2017), 899–933.
* [Di18] K. Dilcher, *Gauss factorials, Jacobi primes, and generalized Fermat numbers*, seminar slides, Dalhousie, 28 Sep 2018 (mathstat.dal.ca/~ljiu/slides/20180928.pdf).
* Jacobi's congruence (1837) $\binom{2m}{m}\equiv-r\pmod p$; see [BEW] B. C. Berndt, R. J. Evans, K. S. Williams, *Gauss and Jacobi Sums*, Wiley 1998.
* P. T. Bateman, R. A. Horn, *A heuristic asymptotic formula concerning the distribution of prime numbers*, Math. Comp. 16 (1962), 363–367.
