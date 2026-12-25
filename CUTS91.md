# The two 61% tests, doubling units and the choice of representatives

Erdős #1073 · 25 December 2026 · Partial results for review

## 1. What holds for the actual phases

Use the prime-pair parameters of [Endpoint](ENDPOINT.md) in increasing order. Here $s>1$ is odd, $q=(27s^2+1)/4$, $m=(q-1)/3$ and $p=2m+1$. The algebra below only needs $q$ prime. Let $\omega=e^{2\pi i/3}$ and $z_s=\chi_s(m!)=\omega^{Y_s}$ in primary orientation. Write $c_s=1$ for $s=1\bmod4$, $c_s=-1$ for $s=3\bmod4$, so $\chi_s(2)=\omega^{c_s}$.

For $M\ge5$ terms let $W=M-4$. In each window of length five count the ten unordered pairs of positions, retaining repeated incidences. Use $S$ for equal residues of the parameters modulo 4 and $C$ for different residues. Put $D_G=\#\{(i,j)\in G:z_i\ne z_j\}$ for $G=S,C$. With $z_i(n)=z_i\overline{\chi_i(n)}$, [the fixed-multiplier identity](MIXED91.md) gives
$$D_S=U_S(2),\qquad D_C=L_C(2)+L_C(4),$$
where $U$ counts unequal and $L$ equal labels at the indicated multiplier. Thus the two separate targets are $100D_G\ge61|G|$. Together they imply $E/W=25-3(D_S+D_C)/W\le6.7$.

**Finite theorem.** On the [certified list](CR_CERTIFIED.md) with $pq<10^{25}$, both inequalities hold on every consecutive block of at least **227** terms. Among the 7,466 distinct dyadic blocks $(X,2X]$ for $2133/2\le X<757481/2$ they hold on every block of at least **98** terms. Both length cutoffs are sharp on these lists. The $S$ inequality holds on all 7,466 blocks. The $C$ inequality fails on 172 of them. A failure of one sufficient condition need not make the energy reach 7.

**Scope.** We give an exact formula using the same two polynomials at orders $q$ and 3. It reads all parameters, including the four classes hidden in the [previous two-prime test](SYMMETRY91.md). For growing intervals we prove the two inequalities for almost all common shifts of the representatives when the corresponding pair counts tend to infinity. The actual choice is shift zero. We exhibit a special relation there, so the averaging theorem does not prove the two asymptotic inequalities at that choice.

## 2. Two evaluations of the doubling products

Suppress $s$. Write $C_0$ for the nonzero cubes modulo $q$ and $C_j=\chi^{-1}(\omega^j)$. Let $A=6C_0$, $B=12C_0$ as sets modulo $q$. For $a\ne0\bmod q$ take $[a]_t$ to be its unique representative in $(3t,3t+q]$ and define ordinary polynomials
$$P_{D,t}(X)=\prod_{a\in D}(1+X^{[a]_t}),\qquad D=A,B,\quad t\ge0.$$
**Do not reduce the product modulo $X^q-1$ before its order-three evaluation.**

At a primitive $q$-th root $\zeta$, put $\theta(D)=\prod_{a\in D}(1-\zeta^a)$. Multiplication by 2 cycles the three cosets, since $c=\pm1$. The identity $1+x=(1-x^2)/(1-x)$ gives
$$\frac{P_{A,t}(\zeta)}{P_{B,t}(\zeta)}
=\frac{\theta(B)^2}{\theta(A)\theta(2B)}
=\frac{\theta(B)^3}{q}.\tag{1}$$
This is a norm-one cyclotomic unit independent of $t$. Indeed the coset products are conjugate, their product is $q$, and each ratio is a product of cyclotomic units. The same identity survives reduction at 7 and 13.

Now work modulo 91, which combines reduction at 7 and at 13. Set $\lambda=(-2)^4=16$ and take $\xi=\lambda$ or $\lambda^{-1}=74$. Each has order three in both fields and satisfies $1+\xi+\xi^2=0$. All factors $1+\xi^a$ are units. Define $Z_\xi(t)$ in the complex cube roots by
$$\lambda^e=\left(\frac{P_{A,t}(\xi)}{P_{B,t}(\xi)}\right)^{4c}\pmod{91},
\qquad Z_\xi(t)=\omega^e.\tag{2}$$
This is well defined since each factor belongs to $\langle-2\rangle$ up to a common sign that cancels, and $(-2)^{12}=1\bmod91$. More explicitly the three factors at exponents $0,1,2$ are $2,-\xi^2,-\xi$.

**Canonical formula.** For either choice of $\xi$,
$$\boxed{Z_\xi(0)=z_s.}\tag{3}$$
To prove it set $N_j=\#\{1\le a\le m:\chi(a)=\omega^j\}$. In the least positive representatives of $3C_j$, exactly $N_j$ are divisible by 3. Reflection $a\mapsto q-a$ exchanges residues 0 and 1 modulo 3 and preserves the coset. Thus the three counts are $N_j,N_j,m-2N_j$. Multiplying the corresponding factors gives
$$P_{3C_j,0}(\xi)=(-\xi)^m(-2)^{N_j}.$$
Since $A=3C_c$, $B=3C_{2c}$, the ratio is $(-2)^{c(N_1-N_2)}$. Counting character values in $m!$ gives $Y=N_1-N_2\bmod3$. This proves (3). Equivalently $N_c-N_{2c}$ counts representatives in $A$ up to $q/2$ congruent to 1 minus those congruent to 2 modulo 3. Pair $a$ with $q-a$ in $A$ and compare with their doubles in $B$. For the three residues of the lower representative, the changes in the count of multiples of three from $B$ to $A$ are respectively $0,1,-1$.

The original local rule used the nontriviality of $q^{(\ell-1)/3}$ in at least one field. Here the base is $-2$, independent of $q$. This difference is possible because (2) uses the **ordinary polynomial with specified representatives**. There is no map sending a primitive $q$-th root to $\xi$ in these reductions. In fact $\xi^q=\xi\ne1$. Formula (3) is a second evaluation of a representative of (1), and cannot be inferred by substituting into the reduced unit alone.

For a direct pair test write $R_s=(P_{A,0}(\xi)/P_{B,0}(\xi))^4$. On $S$ the test is $R_i\ne R_j$. On $C$ it is $R_iR_j\ne1$. This uses the sign $c_s$ and counts each cross-residue agreement at 2 or 4 exactly once.

## 3. Moving the cut

Write $Z_+(t)$ for the choice 16 and $Z_-(t)$ for 74. Extend $\chi$ by the **value 1** at zero for products in this section and denote that extension by $\chi^*$. Put $h(a)=\chi^*(a/3)$ with division in $\mathbb F_q$. Then
$$\boxed{\begin{aligned}
Z_+(t)/Z_+(t-1)&=h(3t)/h(3t-2),\\
Z_-(t)/Z_-(t-1)&=h(3t-2)/h(3t-1).
\end{aligned}}\tag{4}$$
Indeed at each crossed integer $a$ the corresponding representative increases by $q$. At a multiple of $q$ no factor moves. Otherwise the factor changes by $(1+\xi^{a+1})/(1+\xi^a)$. Expressed as powers of $\lambda$ after raising to the fourth power, its exponents for $a=0,1,2\bmod3$ are $(1,-1,0)$ for 16 and $(0,1,-1)$ for 74. The remaining exponent multiplier is $c([a\in A]-[a\in B])$, exactly the exponent of $h(a)$ modulo 3. This proves (4).

In particular, for $3t<q$,
$$Z_+(t)\overline{Z_-(t)}=\chi((3t)!).\tag{5}$$
The three factors per step have the same exponent in this quotient modulo 3 and the denominator $3^{3t}$ is a cube. At the canonical cut the two readings agree at **every** parameter. This coherence is a constraint missing from estimates for typical cuts.

## 4. Simultaneous bounds at almost all common cuts

Let $s_i$ be distinct parameters in $(X,2X]$ with $q_i$ prime, ordered increasingly. They may be restricted to the prime pairs. Let $t$ be uniform on any interval of $H$ consecutive nonnegative integers with $H/X^2\to\infty$. The same $t$ is used for every parameter. Put
$$K=\left\lfloor\min\{\sqrt X,\sqrt{H/X^2}\}\right\rfloor.$$
All estimates are uniform in the starting point.

**Theorem.** For either reading, let $D_G(t)$ count disagreements on $G=S,C$ using $Z_{\pm,i}(t)$. Equivalently, rotate these labels by the original characters at 2 and 4 and use the respective fixed-multiplier tests. For $|G|>0$,
$$\mathbb E_t\left|\frac{D_G(t)}{|G|}-\frac23\right|^2
\ll |G|^{-1}+K^{-1/16}.\tag{6}$$
Thus if both incidence counts tend to infinity, both 61% tests pass for both readings simultaneously outside a fraction tending to zero. Since $|S|\ge4W$, the $S$ count grows whenever $M$ does. The total disagreement estimate holds with $10W$ in place of $|G|$ without separate count assumptions. In particular for $M\to\infty$ the shifted mean energies converge in probability to 5.

**Joint character estimate.** Select $d$ distinct parameters for fixed $d$ and at each an exponent pair $(a_i,b_i)\ne(0,0)$ in $\mathbb F_3^2$. Then
$$\left|\mathbb E_t\prod_i Z_{+,i}(t)^{a_i}Z_{-,i}(t)^{b_i}\right|
\ll_d K^{-1/2^d}.\tag{7}$$
Here and below $d$ is the number of selected parameters. No growth hypothesis on $M$ is needed for (7).

We detail the differencing argument. For any unit-modulus sequence $f$ on the nonnegative integers and positive step $L$, Cauchy–Schwarz applied to the average of $f(t+jL)$ for $0\le j<K$ gives
$$|\mathbb E_t f(t)|^2\ll K^{-1}+KL/H+
\max_{1\le j<K}|\mathbb E_t f(t+jL)\overline{f(t)}|.$$
Translating the interval costs $O(KL/H)$, both for the first average and in moving the correlations back to the original interval. We use $L=1$ first and then $L=q_i$ for $d-1$ different primes. Every boundary cost is $O(1/K)$.

After the first difference of length $j<K$, (4) gives at each prime a product of cubic characters of at most $3j$ affine linear factors in $t$, with the convention at their roots stated above. For each of the $j$ triples the exponents in order are $(-a_i+b_i,-b_i,a_i)$ modulo 3. At least one is nonzero and the roots of all factors in those triples are distinct modulo $q_i$ for large $X$. Represent the exponents by a nonzero function on $\mathbb F_{q_i}$ supported at these roots. Subsequent differencing with step $j' q_l$ removes the component at $q_l$ by periodicity. At each other prime it subtracts the old exponent function from a translate. This difference is nonzero since the shift is nonzero and a function invariant under it on a prime field would be constant. The support at each stage has size at most $3K\,2^{d-1}<q_i$ for sufficiently large $X$, so a nonzero function cannot be constant.

After all $d$ differences one prime remains. Up to a constant factor and $O_d(K)$ exceptional inputs per period at roots, its function is a cubic character of a polynomial having $O_d(K)$ distinct roots and some multiplicity not divisible by three. We used here that $\chi^*(x/3)$ equals a fixed scalar times $\chi(x)$ off zero. The [multiplicative Weil bound, Theorem 5](https://page.mi.fu-berlin.de/szabo/PDF/SubgraphsPNG.pdf) bounds the normalized complete sum by $O_d(K/\sqrt{q_i})$. An incomplete tail costs $O(q_i/H)$. Together these are $O_d(1/K)$ since $q_i\asymp X^2$ and $K^2\le X$. Taking the square root at each step proves (7).

To obtain (6), expand $[u\ne v]-2/3=-(u\bar v+\bar u v)/3$ for cube roots. In the squared sum only pairs of incidences on the same unordered edge can give a constant Fourier term. Each edge occurs at most four times. These terms cost $O(|G|)$ before normalization. Every other term uses at most four parameters and satisfies (7) after omitting zero exponents. The same proof applies to the full multiset. The threshold lies strictly below $2/3$, so the probability statement follows from the second moment and a union bound.

**Why zero is still exceptional for this argument.** The fraction of positions where the two readings agree has mean $1/3+O(K^{-1/2})$ and mean squared deviation from $1/3$ bounded by $O(1/M+K^{-1/4})$, by (7) with one and two parameters. Thus the fraction of cuts where they agree everywhere is $O(1/M+K^{-1/4})$. Cut zero always belongs to that set. All these cuts preserve (1) exactly. This demonstrates why the shifted result alone leaves open the two bounds for the original factorials.

## 5. Certificates and reproduction

[The script](cuts91.py) checks (2)–(4) directly on all 30 prime conductors in this family with $7<q<260000$, allowing composite $p$. It uses ten cuts per conductor, including cuts across a multiple of $q$, and both roots. All 600 evaluations pass, including 80 on classes hidden by the earlier rule.

For the 4,835 prime pairs the large scan uses the [certified phases](CR_CERTIFIED.md) in primary orientation. It counts the two tests with the original end weights. On the full list the counts are $16379/24188$ for $S$ and $(7955+8212)/24122$ for $C$. Here are the finite length statements for the original, unshifted phases.

| Test | Minimum on dyadic blocks with $M\ge98$ | Largest failing dyadic block | Largest failing consecutive block |
|---|---:|---|---|
| $S$ | $181/286$ | None | 197 terms, $281803\ldots313323$, $605/992$ |
| $C$ | $11/18$ | 97 terms, $6823\ldots13583$, $269/444$ | 226 terms, $1067\ldots16865$, $660/1082$ |

The endpoint pairs in the table are first and last parameters. The $S$ minimum is attained at $20575\ldots41025$ and the $C$ minimum at $8375\ldots16553$. Since at least four of the ten pairs per window are in $S$, the two minima imply
$$E/W\le25-3(4\cdot181/286+6\cdot11/18)=916/143<6.406$$
on the indicated dyadic blocks. The last failing value of $\lfloor 2X\rfloor$ is 13702. The smaller block $1067\ldots2133$ gives $62/112=31/56$ on $C$, yet its total mean energy is $179/26<7$ by [Endpoint](ENDPOINT.md).

**Robustness check.** Erase the 431 labels with $s=9,30,61,82\bmod91$, as would be necessary with the earlier visibility rule alone. Minimize each count separately over all consistent completions. The full-list minima are $15170/24188$ and $14912/24122$. Both exceed 61%. These two minima need not occur at the same completion. Under this stronger requirement the sharp sufficient lengths for both tests become 895 for the dyadic list and 2431 for arbitrary consecutive blocks. These failures under erasure are hypothetical.

For each category the dynamic program keeps the minimum cost for each suffix of at most four labels. Appending a label adds precisely the new window cost, if present. To scan every block $[i,j)$, precompute the minimum on every prefix. Run a fresh program from $i$ until reaching a unique suffix of length four. At that endpoint the fresh and full programs have the same unique suffix, hence their costs differ by a fixed offset for every later endpoint. If no such suffix occurs before the list ends, use the direct cost there. On this list a uniform cutoff of 22 terms suffices. For each start compare all longer lengths by integer prefix differences. The largest failures found exceed that cutoff. For the actual labels prefix subtraction works from length five. The dyadic enumeration uses $t=\lfloor2X\rfloor$ and the half-open parameter condition $\lfloor t/2\rfloor<s\le t$.

**Shift diagnostics.** On the full sample both readings pass both tests for every $1\le t\le1024$ using (4). The readings coincide in 1,651,671 out of 4,951,040 position-cut pairs. These diagnostics use the original phases as starting values. They are separate from the asymptotic argument and do not supply a proof at the canonical cut.

Run from the repository root with Python 3.10+ and NumPy, with assertions enabled. [Recorded output](cuts91.log).

~~~bash
python3 cuts91.py > check_cuts91.log
diff -u cuts91.log check_cuts91.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No claim of priority.
