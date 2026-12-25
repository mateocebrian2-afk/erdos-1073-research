# Signed remainders for Wilson gaps

Erdős #1073 · 25 December 2026 · Research note for review

For the actual residue 1 we give a finite uniform cancellation bound, an exact square-root identity and a cancellation estimate in the sparse regime. For a common variable residue we prove a mean-square theorem. Its exceptional set may contain 1 at every scale. The polynomial lower bound for #1073 is open.

## 1. Keeping the signs

Use the Wilson gaps from [SCALAR.md, §2](SCALAR.md). Throughout, $Y/2<q\le Y$ is prime, $q\equiv4,7\pmod9$, $d$ is even and positive, $3d+1<q\le d^2$, $u=q-d\equiv3\pmod4$. Thus $Y/3<u<Y$. Keep $\mu(u)=-1$ and $d!\equiv a\pmod q$, with multiplicity over pairs. Call the resulting multiset $B_a$, of size $T_a$, with $P_a$ prime entries. At $a=1$ the primality of $q$ is automatic, and Wilson gives $pq\mid(p-1)!+1$ for every prime entry $p=u$. Distinct pairs give distinct products. Only $a=1$ is used for this implication.

For odd squarefree $t$, write
$$
g(t)=\prod_{l\mid t,\ l\text{ prime}}(l+1)^{-1},\quad
r_t(a)=\sum_{u\in B_a}([t\mid u]-g(t)).
$$
Put $D=Y^{11/20}$, $z=Y^{11/80}$, $y=Y^{99/200}$. Here is one explicit choice of Rosser weights for the previous Richert inequality. Put $c_1=1$. For $t=p_1\cdots p_j$ with decreasing prime factors require

* $p_1<y$ and $p_2<z$ if there is a second prime,
* $p_1\cdots p_{i-1}p_i^3<D$ at every even position $i$.

Set $c_t=0$ on failure. Otherwise put
$$
c_t=\mu(t)\begin{cases}
1 & p_1<z,\\
(99-200\log p_1/\log Y)/97 & p_1\ge z.
\end{cases}
$$
In particular $|c_t|\le1$ and $t<D$, using the last even test if $j\ge2$. Define
$$
M_a=T_a\sum c_tg(t),\quad E_a=\sum c_t r_t(a),\quad L_a=\sum |c_t r_t(a)|.
$$
Then
$$
P_a\ \ge\ M_a+E_a. \tag{1}
$$

Indeed, expand the small-prime exclusion by decreasing primes. Dropping every subtree at its first failed even test gives a lower bound. Each removed subtree sums at a given $u$ to the positive prefix sign times the indicator that the prefix divides $u$ and no smaller prime divides $u$. In the subtraction for a fixed $p_1\ge z$, the same even tests are odd tests on the tail, giving an upper bound before subtraction. This is the prefix construction in [Iwaniec, Rosser's sieve, §3](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf). The resulting divisor sum is at most the weight in [SCALAR.md, (2)](SCALAR.md). For a surviving composite the sum of the subtracted penalties is at least $(3\cdot99-200\log u/\log Y)/97\ge1$ since $u$ has at least three distinct prime factors. A prime has weight one for large $Y$ and throughout our scan. This proves (1) without an asymptotic sieve error term.

### Finite theorem for the original target

For every real $2^{19}\le Y\le 2^{23}$ the enumeration gives
$$
\boxed{|E_1|<0.177 M_1,\qquad |E_1|<0.235 L_1.} \tag{2}
$$
Both constants were rounded up after the sweep. The comparator $L_1$ uses the **same coefficients** as $E_1$. It is smaller than the unrestricted $R$ in the earlier sufficient condition. The last column counts prime entries with the square-root gap cut, so it can be smaller than the unrestricted W count.

| $Y$ | $T_1$ | $M_1$ | $E_1$ | $L_1$ | $\lceil M_1+E_1\rceil$ | $P_1$ |
|---:|---:|---:|---:|---:|---:|---:|
|524288|236|66.723|−6.828|53.544|60|84|
|1048576|441|118.328|11.654|96.492|130|173|
|2097152|793|189.556|−6.334|155.185|184|267|
|4194304|1596|362.342|−10.132|198.715|353|515|
|8388608|3116|687.525|−5.874|311.393|682|984|

At $2^{20}$ the direct pre-expansion weight still gives 160. The purpose of (1) is to see the cancellation among divisor remainders, at the cost of truncating inclusion-exclusion.

**Continuous sweep.** The data change at $Y=q,2q$. For coefficients write $x=Y^{99}$. The first active threshold for $t>1$ is the maximum of $p_1^{200}$, $p_2^{720}$ when present and $(p_1\cdots p_{i-1}p_i^3)^{180}$ over even positions. The weight switches at $x=p_1^{720}$. These integer comparisons also order all events exactly. No data event coincides with a weight event here, since an odd prime or twice an odd prime cannot equal these threshold powers. At equality the strict weight tests take their left value, and the data take their right value. Between consecutive events $M,E,L$ are affine in $1/\log Y$ since the coefficient signs are fixed. It is enough to check both limits of the linear inequalities $\pm E<cM,\ \pm E<c'L$. The [sweep](signed_gap.py) tests 9,199 knots including the powers of two. Both ratios peak near $Y=1466653$, at about 0.176902 and 0.234201 or less.

All logarithms in the checker use 55-digit Decimal arithmetic with correctly rounded natural logs. A conservative absolute allowance of $10^{-20}$ suffices for the two ratios. Indeed there are fewer than 500 terms, counts below 16000, log inputs after taking logs below 2000, log denominators above 10 and computed $M,L>1$. Even $10^{-42}$ per elementary operation before propagation and a factor $10^{15}$ for accumulation and the final divisions would suffice. The enumeration relies on the complete scan. A second program checks every listed row directly, and the prime subset agrees with the separate two-index scan. Rechecking positive rows alone would not prove completeness.

## 2. A complementary-divisor identity at level one half

Here the argument applies to **any** multiset $B$ of odd integers in $(Y/3,Y]$ with $\mu(u)=-1$, including $B_1$. Put $T=|B|$ and define
$$
R_t^*=\sum_{u\in B}([t\mid u]-g(t))\log^+(u/t^2),
\quad E^*=\sum_{t\le\sqrt Y}\mu(t) R_t^*,\quad L^*=\sum_{t\le\sqrt Y}|R_t^*|,
$$
where $\log^+ x=\max(0,\log x)$, with the same odd squarefree convention. Then
$$
\sum_{p\in B,\ p\text{ prime}}\log p
= (\pi^2/2+o(1))T+E^*. \tag{3}
$$
The exact reference term is $\sum_{u\in B}2\sum_{t\le\sqrt u}\mu(t)g(t)\log(\sqrt u/t)$. These are **log-weighted** remainders. Using the original unweighted $r_t$ at a fixed cutoff instead would change the identity.

For the proof pair $t$ with $u/t$. Their Möbius values are opposite. Thus
$$
\sum_{t\mid u}\mu(t)\log^+(u/t^2)=-\sum_{t\mid u}\mu(t)\log t=\Lambda(u).
$$
Squarefreeness excludes higher prime powers. For the reference term the Dirichlet series of $\mu(t)g(t)$ on odd squarefree integers is $H(s)/\zeta(1+s)$ where
$$
H(s)=(1-2^{-1-s})^{-1}\prod_{l>2\ \mathrm{prime}}
\frac{1-l^{-s}/(l+1)}{1-l^{-1-s}}.
$$
Its coefficients are absolutely summable at zero since the odd local increments are $O(l^{-2})$, and $H(0)=2\prod_{l>2}(1-l^{-2})^{-1}=\pi^2/4$. The classical Möbius estimate $\sum_{n\le x}\mu(n)\ll_A x/(\log x)^A$ for every fixed $A$ implies $\sum_{n\le x}\mu(n)\log(x/n)/n=1+o(1)$ by partial summation and the value and derivative of $1/\zeta(1+s)$ at zero. Convolution and dominated convergence prove (3) uniformly. See [Davenport's estimate, Green–Tao, Example 3](https://numdam.org/item/10.5802/aif.2401.pdf).

**Sparse case.** Fix $0<\eta<1/2$. If $1\le T\le Y^{1/2-\eta}$ then unconditionally
$$
L^*\gg_\eta T\log^2 Y,\quad
|E^*|/L^*\ll_\eta 1/\log Y,\qquad
\max(0,-E^*)/L^*\ll_\eta 1/\log^2 Y. \tag{4}
$$
Indeed restrict to $Y^{1/2-3\eta/4}<t\le Y^{1/2-\eta/2}$. Every log weight is at least $\eta\log Y-\log3$. The reference for one modulus is at most $T\log Y/t=o(1)$, so even one divisible entry gives absolute error at least that reference. With zero entries there is equality. Also $\sum_{t\le x}g(t)\sim C\log x$ for some $C>0$. To see this convolve $1/n$ with the coefficients of $(1-2^{-1-s})\prod_{l>2}(1-l^{-1-s})(1+l^{-s}/(l+1))$, whose absolute sum at zero converges and whose value there is positive. This gives the first bound. The other two follow from (3) and the trivial interval $[0,T\log Y]$ for its left side.

This cancellation can occur even if all entries are composite. A sufficient signed condition for the original problem would be $T_1\ge Y^\delta$ and $E^*\ge-(\pi^2/2-\epsilon)T_1$ for fixed positive $\delta,\epsilon$ along an unbounded sequence. By (3) that condition is essentially a reformulation of the missing prime count given $T_1$. Equation (4) alone does not give the needed strict margin.

## 3. Cancellation for almost all common targets, uniformly in two intervals

The following average uses a **single integer** $a$ for all prime moduli. No independence of target residues is assumed. The interval of averaging may start anywhere. In this section one can restrict $q$ and $u$ further to any two intervals $J,I$ respectively, keeping the scale $Y$ fixed. Use $(J,I)$ on counts and errors to indicate this restriction.

**Theorem.** Fix $\epsilon>0$, $A>0$ and a deterministic array $|b_t|\le 1$ on odd squarefree $t\le Y^{11/20}$, possibly depending on $Y$. In any interval of $H\ge Y^{3/2+\epsilon}$ consecutive integers, outside $o(H)$ values of $a$,
$$
\sup_{J,I}\left|\sum_t b_t r_t(a;J,I)\right|
\ll_A Y/(\log Y)^A. \tag{5}
$$
This includes the coefficients $c_t$ in (1). The array must be chosen before $a,J,I$. With the same exception allowance the full ranges satisfy
$$
T_a\sim\frac{Y}{18\pi^2\log Y},\qquad
P_a\sim\frac{Y}{36\log^2 Y}. \tag{6}
$$
Thus the average result gives $E_a=o(T_a/\log Y)$ for typical targets. The prime count in (6) is obtained directly by the same variance method. For $a\ne1$, a pair counted by $P_a$ gives $q\mid a(p-1)!+1$, which need not give a witness for #1073.

**Dispersion bound.** Remove the factorial and Möbius tests temporarily. On the remaining pairs put arbitrary deterministic weights $w(q,u)$ bounded by $Y^{o(1)}$, including zeros. Write
$$
F_a(J,I)=\sum_{q\in J, u\in I} w(q,u)
\left([d!\equiv a\pmod q]-1/q\right).
$$
For any interval $\mathcal H$ of $H$ integers,
$$
\sum_{a\in\mathcal H}\sup_{J,I}|F_a(J,I)|^2
\ \ll\ (H+Y^2)Y^{3/2+o(1)}. \tag{7}
$$

For fixed $q$ the number of ordered collisions $d!\equiv e!\pmod q$ in $1\le d,e<q$ is $O(q^{3/2})$, the first case of [Garaev–Luca–Shparlinski, Theorem 1](https://arxiv.org/abs/math/0403424). For completeness split the indices into $O(\sqrt q)$ blocks of length at most $\lceil\sqrt q\rceil$. At distance $h>0$ a collision solves $\prod_{i=1}^h(d+i)-1=0$ in the field, giving at most $h$ choices over all blocks. Thus the sum of within-block collision counts including the diagonal is $O(q)$. Cauchy–Schwarz across blocks for each residue proves the bound.

For a fixed rectangle, Fourier expansion in $a$ gives frequencies $h/q$, $1\le h<q$, with coefficients
$$
q^{-1}\sum_{u\in I}w(q,u)e(-hd!/q),\qquad e(x)=\exp(2\pi i x).
$$
By orthogonality the sum of their squared moduli is at most the absolute-weighted collision count divided by $q$, summed over $q\in J$. The same bound with **all** collisions controls the sum of these energies over any partition into rectangles, since a collision can be internal to at most one cell. This totals $O(Y^{3/2+o(1)})$.

Distinct frequencies are separated modulo one by at least $Y^{-2}$ since the denominators are prime. The dual large sieve costs $O(H+Y^2\log Y)$ here. Indeed expand the square, bound each off-diagonal geometric sum by the reciprocal circular distance, and sum in shells of width $Y^{-2}$ using $2|bc|\le |b|^2+|c|^2$. For the supremum pad the integer coordinates to a power of two. Each interval splits into at most two dyadic intervals per length. By Cauchy–Schwarz the squared supremum is bounded by $O(\log^2 Y)$ times the sum of squared sums over all dyadic rectangles. For each of $O(\log^2 Y)$ length pairs use the partition estimate above. This proves (7).

**The zero frequency.** Take
$$
w(q,u)=[\mu(u)=-1]\sum_t b_t([t\mid u]-g(t)).
$$
The divisor bound and $\sum_{t\le D}g(t)\ll\log Y$ give the required size. For an interval $K\subset(Y/3,Y]$ and odd squarefree $t\le D$, uniformly,
$$
\#\{u\in K:u\equiv3\pmod4,\ t\mid u,\ \mu(u)=-1\}
=\frac{|K|}{\pi^2}g(t)+O_B\left(\frac{Y}{t\log^B Y}\right) \tag{8}
$$
for every fixed $B>0$, where $|K|$ denotes length.

To check (8) use $[\mu=-1]=(\mu^2-\mu)/2$. Write $u=tm$, with $m$ in one odd class modulo 4 and coprime to $t$. For $\mu^2$, expand over odd $k$ with $(k,t)=1$, $k^2\mid m$, and impose coprimality by inclusion-exclusion on $t$. Summation and extending the absolutely convergent main term give
$$
\frac{|K|}{4t}\prod_{l\mid t}(1-1/l)
\prod_{l\nmid 2t}(1-1/l^2)
=\frac{2|K|}{\pi^2}g(t)
$$
with error $O(\tau(t)\sqrt{Y/t})$. Here and in Euler products $l$ runs over primes. For $\mu$, use
$$
\mu(m)[(m,t)=1]=\sum_{h\mid m,\ h\mid t^\infty}\mu(m/h).
$$
The notation $h\mid t^\infty$ means all its prime factors divide $t$. For $h\le Y^{1/5}$, apply Davenport's bound in the resulting fixed class modulo 4 by additive orthogonality, taking differences of prefix sums at endpoints $\asymp Y/(th)\gg Y^{1/4}$. The reciprocal sum of such $h$ is at most a power of $\log Y$. For larger $h$ the trivial bound suffices since with $\sigma=1/\log\log Y$,
$$
\sum_{h>Y^{1/5},\ h\mid t^\infty}1/h
\le Y^{-\sigma/5}\prod_{l\mid t}(1-l^{-1+\sigma})^{-1}\ll_B (\log Y)^{-B}.
$$
In fact the product is at most a power of $\log Y$ by splitting at $(\log Y)^2$, using $l^\sigma\le e^2$ below that point and at most $O(\log Y)$ factors above it. This proves (8).

For each $q$, admissible $u$ form an interval intersected with the class $3\bmod4$. Apply (8) with $t$ and 1, subtract and sum over $t$ and $q$ with weight $1/q$. This bounds the omitted zero-frequency contribution by $O_A(Y/\log^A Y)$ for any $A$. Chebyshev's inequality in (7) gives an exceptional fraction at most
$$
(1+Y^2/H)Y^{-1/2+o(1)}
$$
at threshold $Y/\log^A Y$, proving (5). For (6) use (7) separately with weights $[\mu(u)=-1]$ and $[u\text{ prime}]$. The interval for each $q$ has length $q/3+O(\sqrt q)$. By (8) and the [prime number theorem in fixed progressions](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf), the two main terms per $q$ after division by $q$ are asymptotic to $1/(3\pi^2)$ and $1/(6\log Y)$, respectively. There are asymptotically $Y/(6\log Y)$ admissible $q$. This proves (6).

**Where the average stops.** At $a=1$ the zero-frequency estimate in (8) still applies. The outstanding sum is the nonzero-frequency sum with phases $e(h(1-d!)/q)$ and the displayed divisor weights. The supremum in (7) allows either prime range to move but does not allow selection of the target. For example $a=0$ always gives an empty sequence. No inference of (6) at $a=1$ follows from the size of the exceptional set alone.

## 4. Reproducing the finite checks

Use GNU C++17 with OpenMP and Python 3.11+ with assertions enabled. [gap_extend.cpp](gap_extend.cpp) uses the reciprocal reduction from [SCALAR.md](SCALAR.md) with both products reduced separately. Each product is below $2^{48}$ for the supported bounds. It loops over every admissible prime $q$ and every even positive $d$ with $3d+1<q$, retaining the indicated hits. The [data](gap23.txt) extend [gap.txt](gap.txt) without changing its prefix. [gap_recheck.cpp](gap_recheck.cpp) uses ordinary division on each factor. [signed_gap.py](signed_gap.py) also compares the explicit coefficients with a recursive construction at each power of two and checks the prime log sum in (3). See [signed_gap.log](signed_gap.log).

~~~bash
g++ -O3 -std=c++17 -fopenmp gap_extend.cpp -o gap_extend
g++ -O3 -std=c++17 -fopenmp gap_recheck.cpp -o gap_recheck
./gap_extend > regenerated.txt
diff -u gap23.txt regenerated.txt
./gap_recheck < gap23.txt
python3 signed_gap.py > reproduced.log
diff -u signed_gap.log reproduced.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No priority claim.
