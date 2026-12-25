# The negative threshold for short Wilson gaps

Erdős #1073 · 25 December 2026 · Research note for review

Use the short range of [SHORT_RECURRENCE.md](SHORT_RECURRENCE.md). Throughout, $D=\sqrt X$, $L=\log X$ (natural), $X<q\le 2X$ and $p=q-d$ are primes, $d$ is even and
$$
 \sqrt q/\lfloor\log_2 q\rfloor^2\le d<\sqrt q.
$$
Write $x_d=d!-1$. The hits are $q\mid x_d$, which give distinct semiprimes $pq\mid(p-1)!+1$ by Wilson. On any selected subset of inputs write $n_q$ for their number at $q$, $P_q$ for their hit count, $U=\sum_q n_q/q$ and $P=\sum_q P_q$. A permitted multiplier $b$ is divisible by no prime in $(X,2X]$.

We obtain three results.

* For the **original** sum, a short weighted mean recovers the integer $P$ by rounding, uniformly in the initial multiplier. This proves a finite lower margin for every such block in the certified range.
* For a **modified** sum with the same order of frequency support, the mean-square exponent in $D$ falls from $31/16$ to $17/16$. A sufficient margin on $X^2D^{-1/40}$ permitted multipliers falls from $D^{0.99}$ for the old sum to $D^{0.55}$ for the new one.
* After selecting a bin of gaps using only the prime inputs, we obtain a **sign test**. For any fixed tolerance, the fraction above the negative threshold on a sufficiently long polynomial range of multipliers is within that tolerance of a normal distribution function evaluated at $P/\sigma$. Here $\sigma\gg\sqrt D/L^5$. In particular the fraction is at least $1/2$ minus the tolerance, even with no hypothesis on $P$. A fixed excess over $1/2$ would suffice for a negative answer.

We do not prove the excess. The two modified tests do not establish the original pointwise inequality. No averaging of the factorial target is used.

## 1. Recovering the count from the original frequencies

Let $S(b)$ be any sum over the inputs, each contributing a convex combination of $e_q(btx_d)$ with $0<t<q$, where $e_q(z)=\exp(2\pi iz/q)$. All weights and frequencies are fixed independently of $b$. Both the original rectangle and §2 have this form. In applying either definition at finite scales, replace any zero interval length by 1. In the earlier notation the original step is $r=d+1$, the widths are $H=\max(1,\lfloor rD^{-1/64}/8\rfloor)$, $K=\max(1,\lfloor qD^{-1/64}/(8r)\rfloor)$ and the frequencies are $\lfloor r/4\rfloor+1+i+r(\lfloor q/(4r)\rfloor+1+j)$ for $0\le i<H,0\le j<K$ uniformly. These lie strictly between 0 and $q$ since $3\le r\le q/3$ for the gaps under consideration and each digit is at most half its scale. Use the adjusted real statistic
$$
 T(b)=\Re S(b)+U-\sum_{q\mid b} n_q. \tag{1}
$$
In (1) only the primes under study are included. The subtraction removes the contribution of the entire local list when $q\mid b$, and vanishes on permitted multipliers. Each input at $q$ contributes a function of $b$ of period $q$ with mean equal to its hit indicator. Its nonconstant Fourier coefficients have total absolute value at most 2, by the expansion of $[q\mid b]$.

Let $M=\lceil4X\rceil$, $k=\lceil 2\log_2(2X)\rceil$, and $Z$ be the sum of $k$ independent discrete uniforms on $\{1,\ldots,M\}$. For every integer $a$ and $X\ge 16$,
$$
 |\mathbb E T(a+Z)-P|\le 2\sum_q n_q\,4^{-k}\le X^{-2}. \tag{2}
$$
Indeed at each nonzero frequency the normalized geometric sum for one uniform variable has modulus at most $q/(2M)\le1/4$. There are at most $2X\sqrt{2X}$ inputs. Thus only $O(X\log X)$ consecutive integers are needed for rounding. This is an identity with small error. Evaluating the mean need not be faster than counting hits directly.

For the full short range the previous certificate gives $P\ge(4X^2)^{1/20}$ for every real $2^{20}\le X\le2^{28}$. Hence in **every translate** of the block $[k,kM]$ there is some $b$ with $T(b)\ge D^{1/5}$ on this finite range, since $(2^{1/10}-1)D^{1/5}>X^{-2}$. The selected $b$ need not be permitted, so the spike correction matters. We do not obtain the density of large values required by the previous criterion.

## 2. Interchanging the frequency step and its quotient

Put $r=d+1$, $m=\lfloor q/r\rfloor$. For $1\le R\le D^{1/8}$ let
$$
 H=\max(1,\lfloor m/(8R)\rfloor),\qquad
 K=\max(1,\lfloor q/(8mR)\rfloor).
$$
Independently choose $i,i'$ uniform on $\{0,\ldots,H-1\}$ and $j,j'$ uniform on $\{0,\ldots,K-1\}$. Use
$$
 t=\lfloor m/4\rfloor+1+i+i'+m(\lfloor q/(4m)\rfloor+1+j+j'),
 \qquad W_{q,d}(s)=\mathbb E e_q(ts).
$$
Define $S_R(b)=\sum_{q,d}W_{q,d}(bx_d)$ and $T_R$ by (1). We have changed the step $r$ to $m$ and used triangular weights in both coordinates. For large $X$, $0<t<q$ and the two digits determine $t$ injectively, since the low digit has width less than $m$. The support has size $\asymp HK\asymp q/R^2$ and no weight exceeds $1/(HK)$. In particular $R=D^{1/64}$ gives the same order of support as the earlier rectangle. The relation $(d+1)!-(d+1)=r x_d$ led to $r$ in the earlier sum. The new proof uses that $q/m$ differs from this integer $r$ by a bounded amount.

### 2.1. A common majorant across moduli

Use centered integer representatives $s$ modulo $q$. There is a nonnegative function $w_d(s)$ independent of $q$, on integers $|s|\le X$, such that
$$
 |W_{q,d}(s)|\le w_d(s)\le1,\qquad \sum_s w_d(s)\ll R^2 L. \tag{3}
$$
To see this take $u$ nearest to $ms/q$. The two squared geometric sums give
$$
 |W_{q,d}(s)|\ll
 (1+|u|/R)^{-2}(1+|s-uq/m|/R)^{-2}.
$$
For the first factor use $m|s|/q\ge |u|-1/2$ and for the second use $\|ms/q\|=(m/q)|s-uq/m|$, with distance to the nearest integer. Now $0\le q/m-r<r/m\le 3$ for all large $X$ because $d<\sqrt q$. Thus a majorant is a sufficiently large absolute constant times
$$
 \sum_{|u|\le 2X}(1+|u|/R)^{-2}
 \left(1+\frac{(|s-ur|-3|u|)_+}{R}\right)^{-2},
$$
capped at 1. The inner mass in $s$ is $O(R+|u|)$, proving (3). The centers $ur$ are independent of $q$. With the old step they would instead be near $uq/r$, which can vary substantially with $q$.

### 2.2. Coincidences across primes

Suppose the chosen inputs use at most $N$ different gaps. Write $A_{q,d}(b)$ for $\Re W_{q,d}(bx_d)$ on nonhits with $q\nmid b$, and zero otherwise. Use $\mathbb E_q$ for a uniform average over $b\bmod q$. Then
$$
 \sum_q\sum_{d\ne e}\mathbb E_q|A_{q,d} A_{q,e}|
 \ll \frac{N^2 D}{X}R^4L^2. \tag{4}
$$
In fact a term with centered residues $s,t$ requires $st\ne0$ and $q\mid s x_e-t x_d$. For each $q$ the residue $s$ determines at most one $b$. Suppose $e>d$ and write $F=\prod_{i=d+1}^e i$. The exact recurrence gives $x_e=F x_d+F-1$. Equality $s x_e=t x_d$ over the integers would imply
$$
 F<x_e/x_d=|t/s|\le X,\qquad x_d\mid s(F-1).
$$
But $0<|s(F-1)|\le X^2<x_d$ for all sufficiently large $X$ since $d\gg D/L^2$. Thus $s x_e-t x_d$ is nonzero. Its logarithmic size is $O(D\log D)$, so it has at most $O(D)$ prime divisors above $X$. The case $d>e$ follows by interchanging them. Summing over the gap pairs and over the two independent majorants in (3), and dividing by $q>X$, gives (4).

For a nonhit, $\mathbb E_q A_{q,d}=-1/q$ since the zero residue was removed. Moreover
$$
 \mathbb E_q A_{q,d}^2\asymp R^2/q \quad\text{for }R\to\infty. \tag{5}
$$
Indeed the mean square of the complex kernel is the sum of squares of its frequency weights, between $1/|\operatorname{supp}|$ and $1/(HK)$. The real part retains at least half the energy by nonnegativity of the weights at opposite frequencies. Removing $b=0$ costs $1/q$. The upper bound holds also for bounded $R$.

### 2.3. Full short range

For $R=D^{1/64}$ and $1\le b\le4X^2$ we have
$$
 \sum_b |T_R(b)-P|^2\ll X^2 D^{17/16+o(1)}. \tag{6}
$$
Indeed the contribution of each $q$ to $T_R-P$ is
$$
 \sum_d(A_{q,d}-\mathbb E_q A_{q,d})+P_q(1/q-[q\mid b]).
$$
The sum of the local mean squares is
$$
 \ll R^2 U+(N^2D/X)R^4 L^2+\sum_q P_q^2/q.
$$
Here $N\ll D$, $U\ll D$, and $P\ll D^2$ since each $x_d$ has $O(D)$ prime divisors above $X$. Consequently $\sum P_q^2/q\ll DP/X\ll D$. This proves the claimed exponent locally after summing primes. The local functions are centered and the distinct reduced frequencies have separation at least $1/(4X^2)$. The [dual large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) as in [§4 of the earlier note](SHORT_RECURRENCE.md) proves (6).

In particular, at threshold $D^{11/20}$ the number of exceptions is $O(X^2D^{-3/80+o(1)})$ by Chebyshev. Hence if at least $X^2D^{-1/40}$ permitted multipliers satisfy
$$
 \Re S_R(b)\ge -U+D^{11/20}, \tag{7}
$$
then $P\ge(1-o(1))D^{11/20}$, by taking the error threshold $D^{11/20}/L$. This would suffice along any unbounded sequence. We have **not** proved (7) for this many multipliers.

## 3. The proportion strictly above the threshold

Here we keep the same primes and take a thinner selection of gaps. Partition the integers $1\le d\le\lceil\sqrt{2X}\rceil$ into $J=\lceil L^{10}\rceil$ consecutive bins with sizes differing by at most one, putting the larger bins first. Use the bin maximizing $U$, breaking ties to the left. This uses primes only, before any factorial test. In this section $P,U,n_q$ and all sums refer to this bin. Take $R=L$.

Let $F_C(X)$ be the proportion of permitted integers $1\le b\le X^C$ with $\Re S_R(b)>-U$. There is a scale $\sigma=\sigma(X)\asymp L\sqrt U\gg\sqrt D/L^5$ such that, writing $\Phi$ for the standard normal distribution function, for every $\epsilon>0$ there is $C_0(\epsilon)$ with
$$
 \left|F_C(X)-\Phi(P/\sigma)\right|<\epsilon \tag{8}
$$
for all sufficiently large $X$ and all real $C\ge C_0(\epsilon)$. In particular the lower proportion is at least $1/2-\epsilon$. A proportion $1/2+2\epsilon$ along an unbounded sequence for such a $C$ would force $P\gg_\epsilon \sqrt D/L^5$. This would give at least a constant times $x^{1/8}/(\log x)^5$ admissible semiprimes at $x=4X^2$ along that sequence. With $P=0$, (8) permits a proportion within $\epsilon$ of one half.

**Proof.** The full short range has $U_{\rm full}\gg D/L^2$ by [§2 of the earlier note](SHORT_RECURRENCE.md). Thus $U\gg D/L^{12}$ and $N\ll D/L^{10}$. By (4) the total off-diagonal absolute contribution is $O(D/L^{14})$. By (5) the sum of the diagonal energies is $\asymp L^2 U\gg D/L^{10}$, since replacing the mass of nonhits by the mass of all inputs costs at most $O(L^2 P/X)=O(L^2)$ using $P\ll D^2$. Also $\sum_q (n_q/q)^2\ll (D/X)U=o(L^2 U)$. Thus centering the per-prime sums does not change the order of the variance.

For each $q,b$ let $V_q(b)$ equal the single $A_{q,d}(b)$ of largest absolute value, breaking ties by smallest $d$ and setting it to zero for an empty list. Put $Y_q=V_q-\mathbb E_q V_q$ and
$$
 \sigma^2=\sum_q\mathbb E_q Y_q^2.
$$
Write $E_q=\sum_d A_{q,d}-V_q$. The square of the sum of absolute values of the discarded terms is at most the sum of the absolute products over ordered distinct inputs. Indeed each discarded square is bounded by the product with the largest term. Hence
$$
 \sum_q\mathbb E_q|E_q|^2\ll D/L^{14}.
$$
By the triangle inequality for the direct sum of the local $L^2$ spaces, $\sigma^2\asymp L^2 U$. Only the proof selects the largest kernel. The statistic in (8) uses every input in the bin.

For a uniform integer $b\le X^C$, the average of any function of period $Q$ bounded by $A$ differs from its full period average by $O(AQ/X^C)$. The Chinese remainder theorem gives independence over a full period for distinct primes. For $C\ge9$ the centered discarded sum $\sum_q(E_q-\mathbb E_q E_q)$ has second moment $O(D/L^{14}+D^2X^4/X^C)=o(\sigma^2)$ by expanding in pairs and using $|E_q|\ll D$. Nonpermitted integers have proportion $O(1/L)$ by summing $1/q$. On permitted integers the hit correction $\sum_q P_q/q\ll P/X\ll1$ is negligible after normalization. Consequently
$$
 (T_R(b)-P)/\sigma=\sum_q Y_q(b)/\sigma+o_{\mathbb P}(1)
$$
on the permitted sample, uniformly for $C\ge9$. The probability is only over the multiplier.

Replace the $Y_q$ by independent copies with their local distributions. They are centered and bounded by 2, and their variance sum tends to infinity. Their normalized sum has all fixed moments tending to the Gaussian ones. To see this, expand the $k$th moment. Singletons vanish. Terms with $j<k/2$ distinct indices are $O_k(\sigma^{2j-k})$ after normalization by boundedness and summation of the second moments. For even $k$, the pairings contribute $(k-1)!!+o(1)$ since any repeated pair index costs $O_k(1/\sigma^2)$.

For the actual common multiplier, use the unrestricted interval first. Each product of $k$ factors has period at most $(2X)^k$ and bound $2^k$. Summing over tuples gives moment error $O_k(X^{2k-C}/\sigma^k)$. Along every sequence $X\to\infty$, $C\to\infty$ all fixed moment errors vanish. The standard normal is determined by its moments, so the normalized sums converge in distribution, with uniform convergence of their distribution functions by continuity of the limit. Removing the nonpermitted fraction changes probabilities by $o(1)$. The preceding probability estimate transfers convergence to $(T_R-P)/\sigma$. Evaluating at the moving point $-P/\sigma$ proves (8) by contradiction, since failure of its uniform statement would yield a sequence with both $X,C\to\infty$.

**An explicit alternative at $C=9$.** At this fixed exponent the first four moments of $\sum Y_q/\sigma$ still converge. If $P=o(\sigma)$ along a sequence, then
$$
 1/6-o(1)\le F_9(X)\le 5/6+o(1). \tag{9}
$$
In fact
$$
 Q(z)=1+3z/4-z^2-z^3/4+z^4/2
$$
majorizes $[z\ge0]$. For $z\ge0$, $Q-1=z(z-1)^2(z/2+3/4)$, while $Q=(z+1)^2(z^2/2-5z/4+1)\ge0$ everywhere. Its expectation at a standard normal divided by $\sqrt3$ is $5/6$. Apply it to both signs of the normalized sum divided by $\sqrt3$, allowing a fixed positive shift before taking the limit and then letting the shift decrease to zero. This absorbs the discarded terms and $P/\sigma$. It follows that $F_9(X)\ge5/6+\epsilon$ infinitely often would also suffice, by passing to a subsequence if $P/\sigma$ had limit inferior zero on those scales.

## 4. A finite check and a control with no hits

The [integer program](margin_check.cpp) tests the **full** short range of §2 on two small scales. It does not test the asymptotic normal law on the selected bin. In the earlier rectangle we clamp both widths to at least 1, as they can vanish on these small examples. The new one uses $R=D^{1/64}$. All permitted integers up to $4X^2$ are included.

| $X$ | prime pairs | hits | permitted multipliers | original above or at $-U+D^{0.99}$ | modified above or at $-U+D^{0.55}$ | modified strictly above $-U$ |
|---:|---:|---:|---:|---:|---:|---:|
| 2048 | 1,639 | 0 | 15,370,865 | 0 | 142,245–145,509 | 7,639,797–7,675,492 |
| 4096 | 3,916 | 1 | 61,974,056 | 0 | 510,997–522,137 | 37,541,710–37,672,975 |

Both finite samples fall short of $X^2D^{-1/40}$ at the two power margins. At zero margin even the sample with zero hits has millions of successes. These observations cannot decide the asymptotic sign condition.

**Numerical enclosure.** The code uses signed fixed point with unit $10^{-9}$. The bound $6.283185307<2\pi<6.283185308$ gives angle error at most two units after truncation. For the complex exponential through degree 26 the accumulated absolute rounding error in the terms is under 45 units, by summing $a_i=1+3.15a_{i-1}/i$ from $i=1$ through 26 starting at zero. The remainder is at most $3.15^{27}/27!<10^{-12}$. Thus the complex error per wave is below 50 units. Averaging a box costs less than two more units. A complex multiplication introduces less than two units of truncation in addition to the errors of its inputs. Propagating through at most five wave factors, counting repeated factors, costs less than 300 units per contribution. The integer divisions for $U$ cost at most one unit per pair. Even with 5,000 pairs the resulting error is below $0.01$. The code allows another $0.01$ for enclosing each power threshold and compares the required number of multipliers by integer powers. Inclusion-exclusion through pairs of primes checks the permitted denominator, since $X^3>4X^2$.

Reproduce the [output](margin_check.log) on GNU C++17 with OpenMP, GMP and assertions enabled.

~~~sh
g++ -O3 -std=c++17 -fopenmp margin_check.cpp -lgmpxx -lgmp -o margin_check
./margin_check | diff -u margin_check.log -
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. The strict positive surplus at unbounded scales is open.
