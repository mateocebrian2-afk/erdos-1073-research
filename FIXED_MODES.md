# The fixed residue 1 and two reciprocal Fourier variables

Erdős #1073 · 25 December 2026 · Research note for review

This continues [the signed gap calculation](SIGNED_GAP.md). We never replace 1 by an averaged target. There are two separate results.

* For the original additive expansion we certify a finite one-sided bound on the **whole** nonzero-frequency sum. A second calculation uses an explicit pair of short intervals detecting 1 through a residue and its inverse.
* At unbounded scales we can remove two strips and truncate both tails in a **different**, two-variable expansion. The proof uses auxiliary dilations chosen separately for each prime. The remaining mixed sum is uncontrolled. The theorem does not prove that 1 is nonexceptional.

## 1. Definitions and direct finite bound

Use the prime pairs
$$
Y/2<q\le Y,\quad q\equiv4,7\pmod9,\quad
(2q+1)/3<p<q,\quad p\equiv3\pmod4,\quad (q-p)^2\ge q.
$$
Write $d=q-p$, $v=d!\bmod q$, $x=v-1$, $y=v^{-1}-1=-x/(1+x)$ in the field. Thus $x=y=0$ precisely at our target. Let $n_q$ count admissible $p$ and $P$ count pairs with $x=0$. Wilson gives $(p-1)!d!\equiv-1\pmod q$, so $A(Y^2)\ge P$ by unique factorization. Set $e_q(t)=\exp(2\pi i t/q)$.

The undilated sum in the previous note, now on prime inputs directly, is
$$
P=U+E,\qquad U=\sum_q n_q/q,\qquad
E=\sum_q\frac1q\sum_{0<|h|\le(q-1)/2}\sum_p e_q(hx).
$$
**Finite theorem.** For every real $2^{18}\le Y\le 2^{20}$,
$$
E>-0.127 U,\quad\text{equivalently}\quad P>0.873 U. \tag{1}
$$
This is an exact count comparison. For context the following partial sums $E_H$ use $0<|h|\le H$ in the same expression, with cutoffs rounded down for each $q$. Only these intermediate-frequency diagnostics use floating-point trigonometry.

| $Y$ | pairs | $P$ | $U$ | $E_{64}$ | $E_{\sqrt q}$ | $E_{q/4}$ | $E$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
|262144|9594932|49|49.168|−0.292|−0.329|−16.090|−0.168|
|524288|34981902|84|89.537|0.094|−0.446|−27.103|−5.537|
|1048576|125293929|173|160.035|0.092|−0.822|−46.726|12.965|

A systematic effect in the intermediate sums is worth separating. Since $v$ is a unit, the uniform-on-units reference for $E_H$ is
$$
-\sum_q\frac{n_q}{q(q-1)}
\sum_{0<|h|\le H}\! e_q(-h).
$$
This follows by summing $e_q(h(v-1))$ over all $v\ne0$. At $H=\lfloor q/4\rfloor$ the reference is $-(1/\pi+o(1))U$ by the geometric series. A large negative partial sum there need not signal a deficit at 1.

## 2. A deterministic reciprocal test

For the finite test put $K=\lfloor\sqrt q/4\rfloor$, let $b$ be the first prime above $K$, and let $W(t)=(1-|t|_q/K)_+$, with $|t|_q$ the least absolute residue. Then
$$
W(bx)W(by)=[v=1]. \tag{2}
$$
Indeed, simultaneous positivity places the representatives of $bv,b/v$ strictly between $b-K$ and $b+K$. Their product is positive, below $q$ because $b\le 2K$, and congruent to $b^2$. The only factorization of $b^2$ in these intervals is $b\cdot b$ since 1 is excluded.

The normalized Fourier coefficient of $W$ at zero is $K/q$. Write
$$
M=\sum_q n_q(K/q)^2,\quad
L=\sum_{q,p}(K/q)W(bx)-M,\quad
R=\sum_{q,p}(K/q)W(by)-M,\quad
C=P-M-L-R.
$$
The axes $L,R$ correspond to exactly one nonzero frequency and $C$ to two. Throughout the real range in (1),
$$
|L|+|R|<0.024M,\qquad C>13M. \tag{3}
$$
This larger mixed term includes the correlation forced by inversion. The reference $M$ is much smaller than $U$. In particular (3) is not evidence that the two coordinates are independent. At $Y=2^{20}$ the four terms are approximately $9.956698,-0.000464,-0.001977,163.045744$.

The [checker](fixed_modes.py) sweeps 30,095 knots at the endpoints and at $q,2q$. Values are constant from each knot up to the next, with the left endpoint included. Each rational summand is rounded down in units of $10^{-18}$ with fewer than 28,000 rows active. The integer tests allow $10^{-13}$ per basic sum. The lowest observed $P/U$ is about 0.873047 near 462199. Constants in (1) and (3) were selected after the scan.

## 3. A band reduction at the fixed target

Here we change the dilations and smooth the tent. The frequency labels below are in the new expansion, **not** the undilated $h$ of §1. Fix
$$
0<\alpha<1/2,\qquad 0<\beta<\min(1-2\alpha,1/2+\alpha),
\qquad 0<\eta<\alpha.
$$
Take $K=\lfloor Y^\alpha\rfloor$, $H=\lfloor Y^\beta\rfloor$, $D=\lfloor Y^{1-\alpha+\eta}\rfloor$. On each field take the $m$-fold convolution of the tent of width $K$ with itself, divided by its value at zero, calling the result $W_q$. Choose a fixed integer $m$ with $(2m-1)\eta>4$. Write $c_q(h)$ for the normalized Fourier coefficients, so $W_q(t)=\sum_h c_q(h)e_q(ht)$. Set
$$
M=\sum_q n_q c_q(0)^2,\quad
J_q(t)=\sum_{H<|h|_q\le D} c_q(h)e_q(ht).
$$

**Proposition.** There exist nonzero $b_q,c'_q$ such that $W_q(b_qx)W_q(c'_qy)=[x=0]$ for **every** $v\ne0$ and
$$
\boxed{\sum_{q,p} J_q(b_qx)J_q(c'_qy)
=(1+o(1))P-M+o(M),\qquad M\asymp Y^{2\alpha}/\log^2Y.} \tag{4}
$$
More precisely the hit contribution on the right is $\sum_{x=0}J_q(0)^2$. The estimate holds with probability $1-o(1)$ for independent choices across $q$, uniform on the allowed pairs of dilations defined below. No independence of factorial values is assumed.

For example $\alpha=1/6$ allows $\beta=2/3-\epsilon$ and $D=Y^{5/6+\eta}$ up to rounding. Alternatively $\alpha=2/5$ gives a reference of order $Y^{4/5}/\log^2Y$ with any $\beta<1/5$. A lower bound $-(1-\delta)M$ with fixed $\delta>0$ for the left side of (4) along unbounded scales for a positive proportion of allowed choices would give $P\gg M$ and a negative answer to #1073. That lower bound is open. In fact (4) also explains why further averaging the axes alone cannot give it.

### 3.1. Fourier estimates and allowed multipliers

Write $a=K/q$ locally (this is a width ratio, never a varying factorial target). The unsmoothed tent has coefficients
$$
a\left|K^{-1}\sum_{j=0}^{K-1} e_q(hj)\right|^2.
$$
Raise to the $m$th power and normalize the sum to one. The normalizing sum is comparable to $a^{m-1}$ by the geometric series and the frequencies $|h|_q\le q/(4K)$. Thus $c_q(0)\asymp a$, the coefficients are nonnegative, and
$$
c_q(h)\ll_m a(1+a|h|_q)^{-2m},\qquad
\sum_{|h|_q>D}c_q(h)\ll_m (aD)^{1-2m}\ll Y^{-4}.
$$
The kernel lies in $[0,1]$ with support in $|t|_q<mK$. The estimate for $M$ follows from the [prime number theorem in fixed progressions](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf), since $n_q\sim q/(6\log q)$ and there are $\sim Y/(6\log Y)$ moduli.

For each $q$ take initially independent uniform nonzero multipliers $b,c$. Reject a pair if any $x\ne0,-1$ has both $|bx|_q<mK$ and $|cy|_q<mK$. For **each fixed** $b$, at most $2mK$ possible $x$ each exclude at most $2mK$ values of $c$. The same holds with the coordinates reversed by inversion. The excluded fraction in every row or column is $O_m(K^2/q)=o(1)$. Condition on acceptance independently at each $q$. The product then detects the target exactly. This choice depends on the field and the hyperbola alone.

Write $B(t)=\sum_{|h|_q\le H} c_q(h)e_q(ht)$ and $W=W_q$. We have
$$
|B(t)|\ll_m a\min(H,q/|t|_q),\qquad B(0)\ll aH=o(1).
$$
Indeed $HK/q=o(1)$ and the coefficients on this interval are decreasing in $|h|_q$ by the sine quotient on its first lobe, so use summation by parts. At zero take the first bound $O(aH)$. Over uniform units the means of $B,W$ are respectively $c_q(0)+O(aH/q)$ and $c_q(0)+O(1/q)$ by removing the zero input. Their absolute first moments are $O(a\log q)$ and $O(a)$.

For any of $(F,G)=(B,W),(W,B),(B,B)$, and each nonhit, the conditional mean of $F(bx)G(cy)$ is
$$
c_q(0)^2+o(a^2)
$$
uniformly. Before conditioning this follows by independence. For the rejected part fix the multiplier on the second coordinate if $F=B$. The loss is $O_m(a^2 H(K^2/q)\log q)=o(a^2)$ by the column bound, the supremum of $B$ and the other absolute first moment. Reverse the roles for $(W,B)$. The normalizing probability is $1-o(1)$.

### 3.2. The second moment on the reciprocal curve

On units put $C_F(r)=(q-1)^{-1}\sum_{t\ne0}|F(t)F(rt)|$, with unnormalized $\ell^2$ norm over $r\ne0$. Then with $J=\max(H,\sqrt q)$,
$$
\|C_W\|_2\ll_m a q^{o(1)},\qquad
\|C_B\|_2\ll_m a^2 J q^{o(1)}. \tag{5}
$$
For the indicator of $0<|t|_q\le L\le q/2$, the squared norm is bounded by
$$
q^{-2+o(1)} L^2(1+L^2/q).
$$
Indeed, count $t_1t_2\equiv t_3t_4\pmod q$ in this interval. After the first pair is fixed there are $O(1+L^2/q)$ possible integer products and $q^{o(1)}$ signed factorizations per product by the divisor bound. This proves the first assertion by support. For the second, dominate $|B|$ by dyadic intervals starting at $L\asymp q/H$ with weights $O(aq/L)$, capped at $q/2$. Each weighted indicator contributes $\ll q^{o(1)}a^2(q/L+\sqrt q)$ to the correlation norm. Cross terms obey the geometric mean bound by Cauchy–Schwarz, since the squared norm of the cross correlation of two nonnegative functions is the inner product of their autocorrelations by a change of variables. This proves (5).

Let $m_x$ count prime inputs with the given $x\ne0$. We have $\sum_x m_x^2\ll q^{3/2}$ by [Garaev–Luca–Shparlinski, Theorem 1](https://arxiv.org/abs/math/0403424) or the block argument in [SIGNED_GAP.md, §3](SIGNED_GAP.md). For
$$
Z_q=\sum_{x\ne0}m_x F(bx)G(cy(x))
$$
we claim, even after conditioning,
$$
\mathbb E |Z_q|^2\ll q^{3/2}\|C_F\|_2\|C_G\|_2. \tag{6}
$$
It suffices to prove this before conditioning because the second moment is nonnegative. The diagonal costs at most $C_F(1)C_G(1)\sum m_x^2$. Off the diagonal the map
$$
(x,x')\longmapsto (r,s)=(x'/x,y(x')/y(x))
$$
is injective. Indeed $s=r(1+x)/(1+rx)$, so $x=(r-s)/(r(s-1))$ and $x'=rx$. Here $s\ne1$. Apply Cauchy–Schwarz to the sum of $m_xm_{x'}C_F(r)C_G(s)$, using injectivity in the second factor. This proves (6).

### 3.3. Removing the strips

Sum the conditional variances over the independent moduli. By (5)–(6), divided by $M^2$, the bounds for $(B,W),(W,B)$ and $(B,B)$ respectively are
$$
Y^{o(1)}\frac{\max(H,\sqrt Y)}{K\sqrt Y},
\qquad
Y^{o(1)}\frac{\max(H,\sqrt Y)^2}{Y^{3/2}}.
$$
Both vanish since $\beta<1/2+\alpha$ and $\beta<2/3$ by the two restrictions together. Chebyshev and §3.1 give each of the three off-target sums as
$$
M-\sum_{x=0}c_q(0)^2+o(M).
$$
The removed part of $M$ is $o(M)$ since per $q$ the multiplicity at zero is $O(q^{3/4})$ by the same collision bound. On nonhits $WW=0$ identically, hence $(W-B)(W-B)=WW-BW-WB+BB$ sums to $-M+o(M)$. Truncating both tails costs $O(Y^{-2})$ even using $Y^2$ pairs. On hits both factors equal $J_q(0)=1-o(1)$. This proves (4).

The dilation step is essential to this proof. It yields no such theorem for the specific $b$ of §2 or for individual exponential sums at an unscaled frequency. The mixed sum can be as negative as $-M+o(M)$ if the hits are sparse.

## 4. Reproduction

Run from the repository root with GNU C++17, OpenMP, Python 3.11+ and assertions enabled. [fixed_modes.cpp](fixed_modes.cpp) computes the factorial by reducing each paired factor before multiplication, as in [SCALAR.md](SCALAR.md). Its last six columns use the geometric series with the argument reduced before the sine evaluation. [check_modes.cpp](check_modes.cpp) independently rebuilds the prime list and the integer columns with ordinary division and a recurrence for the modular inverses. [fixed_modes.py](fixed_modes.py) also checks the count at each prime against the earlier scalar data. The 3.4 MB intermediate table is regenerated locally. The [summary](fixed_modes.log) includes floating diagnostics, whose last digits may vary by platform.

[reciprocal_test.py](reciprocal_test.py) checks injectivity, the multiplier exclusions, the second moment inequality before conditioning and the Fourier identity at four small primes with a twice-convolved tent. It deliberately uses all factorial indices for these algebraic checks, independently of the prime-pair scan. See [the output](reciprocal_test.log).

~~~bash
g++ -O3 -std=c++17 -fopenmp fixed_modes.cpp -o fixed_modes
g++ -O3 -std=c++17 -fopenmp check_modes.cpp -o check_modes
./fixed_modes > fixed_modes.txt
./check_modes < fixed_modes.txt
python3 fixed_modes.py > modes.log
diff -u fixed_modes.log modes.log
python3 reciprocal_test.py > reciprocal.log
diff -u reciprocal_test.log reciprocal.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No priority claim.
