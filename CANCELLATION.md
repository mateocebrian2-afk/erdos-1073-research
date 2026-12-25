# Cancellation near the third index and a four-lag criterion at the exact index

25 December 2026 · Erdős #1073 · Research note for review

## 1. Target and scope

For positive odd $s$ put $p_s=(9s^2+1)/2$, $q_s=(27s^2+1)/4$. Order the $s$ in $(X,2X]$ for which both are prime as $s_1<\cdots<s_M$. Write $B=X/(\log X)^2$, $m_s=(q_s-1)/3$ and $\omega=e^{2\pi i/3}$. Use the cubic character $\chi_s$ attached to the primary Eisenstein prime $\pi_s=(1+3s\sqrt{-3})/2$, i.e. $\chi_s(a)\equiv a^{m_s}\pmod{\pi_s}$. This fixes the orientation across different primes.

Define
$$T_{s,h}=\sum_{a=1}^{m_s+h}\chi_s(a)=U_{s,h}+Y_{s,h}\omega,\qquad
z_{i,h}=\omega^{Y_{s_i,h}}=\chi_{s_i}((m_{s_i}+h)!).$$
The last equality follows by counting the three character values. Also $U_{s,h}+Y_{s,h}\equiv m_s+h\equiv2+h\bmod3$. Thus at fixed $h$ there are just three possible residues for $T_{s,h}$ modulo $3\mathbb Z[\omega]$. Equidistribution among these three is equivalent to $\sum_i z_{i,h}=o(M)$ when $M\to\infty$.

At $h=0$ the label 1 is exactly the event $p_sq_s\mid(p_s-1)!+1$ by [the Jacobi family](JACOBI_FAMILY.md). Equivalently $T_{s,0}\equiv-1\bmod3$ by the [unit criterion](UNIT_DISTRIBUTION.md). If $N_0$ counts these events, then
$$3N_0=M+2\Re\sum_i z_{i,0}.$$
A fixed positive fraction only requires a real-part lower bound strictly above $-M/2$ by a fixed fraction of $M$.

We give a sufficient four-lag inequality at $h=0$, prove cancellation on average over $0\le h<H$ for both the mean and these same lag correlations, and identify an obstruction to deducing the former from the latter. **The bound at $h=0$ and a polynomial lower bound for $M$ are both open.** No displaced endpoint is counted as a witness for #1073.

## 2. A sharp finite test at the exact endpoint

Set $C_k(h)=\sum_{i=1}^{M-k}z_{i+k,h}\overline{z_{i,h}}$ for $k\ge1$ (empty sums are zero). For $M\ge5$ let
$$E(h)=\sum_{i=1}^{M-4}|z_{i,h}+\cdots+z_{i+4,h}|^2.$$
For **each** label $a\in\{1,\omega,\omega^2\}$ its count satisfies

$$\boxed{N_a(h)\ \ge\ \frac{7(M-4)-E(h)}{30}.} \tag{1}$$

Indeed the squared modulus of a window with multiplicities $u,v,w$ equals $u^2+v^2+w^2-uv-vw-wu$. If a label is absent the minimum is 7, attained at $(3,2,0)$. The unrestricted minimum is 1, attained at $(2,2,1)$. A position contributes to at most five windows. The constant 30 is sharp by repeating a length-five word with counts $(2,2,1)$ and considering the minority label.

By expansion,
$$E(h)=5(M-4)+2\sum_{k=1}^4(5-k)\Re C_k(h)+R,\quad |R|\le40.$$
For each lag $k$ at most $(5-k)(4-k)$ incidences are lost at the ends. Therefore if along an unbounded sequence $M\ge X^\delta$ and
$$\frac{4\Re C_1(0)+3\Re C_2(0)+2\Re C_3(0)+\Re C_4(0)}{10M}\le\frac1{10}-\eta \tag{2}$$
for fixed $\delta,\eta>0$, then $N_0\ge(2\eta/3)M-O(1)$. Products $p_sq_s$ increase strictly and are below $561X^4$ for large $X$, giving $A(561X^4)\gg X^\delta$ along that sequence. This would give a negative answer to #1073.

**Sharpness for correlations.** Among words omitting a label the threshold $1/10$ cannot be increased. Take equal lengths of repetitions of the two binary words 11000 and 10100, encoding the two digits as $\omega,\omega^2$. The first four limiting real correlations are each $1/10$, since at each lag the average mismatch fraction is $3/5$. Hence no choice of nonnegative weights summing to one on these four real correlations can raise the separating threshold. With just the first three lags even vanishing correlations do not suffice. Mix long repetitions of 01 and 0011 in length proportions $1/3,2/3$. All three mismatch fractions tend to $2/3$ and the imaginary parts tend to zero as well, by balance of the two directions of mismatch in each cyclic word. These are combinatorial examples, not claims about the prime sequence.

## 3. Averaged estimates

**Theorem.** For $2\le H\le(\log X)/100$ integral and every fixed $k\ge1$,
$$\frac1H\sum_{h=0}^{H-1}\left|\sum_i z_{i,h}\right|\ll\frac B{\sqrt H},\qquad
\frac1H\sum_{h=0}^{H-1}|C_k(h)|\ll_k B\sqrt{\frac{\log(2H)}{H}}. \tag{3}$$
Both estimates hold with arbitrary extra weights of modulus at most one on the terms indexed by $i$, independent of $h$. In particular, if $M\gg B$ on a sequence and $H\to\infty$, all but $o(H)$ of the offsets have all three counts $M/3+o(M)$ and satisfy the analogue of (2) with any fixed $0<\eta<1/10$. The lower bound $M\gg B$ is an additional hypothesis here, not part of (3).

### 3.1. Local factors

For an admissible $s$ define
$$D_h(s)=\chi_s\left(3^{-h}\prod_{j=1}^h(3j-1)\right).$$
Since $3m_s\equiv-1\bmod q_s$, one has $z_{i,h}=z_{i,0}D_h(s_i)$. All sums over offsets start at zero. For $h>l$, only factors of the interval product $\prod_{j=l+1}^h(3j-1)$ and the denominator $3^{h-l}$ enter $D_h\overline{D_l}$.

By cubic reciprocity, for a rational prime $r\ge5$ dividing that product, $\chi_s(r)=(\pi_s/r)_3$. Signs of primary associates do not matter as $-1$ is a cube. The factor at 2 depends on $s\bmod4$, and $\chi_s(3)=\omega^{2s}$ by [CUBE_ROOT.md, Lemma 2](CUBE_ROOT.md). Thus on residues avoiding the small prime factors of $F(s)=(9s^2+1)(27s^2+1)$, all $D_h$ can be defined periodically with common period
$$P=12\prod_{5\le r\le 3H,\ r\ {\rm prime}} r\le X^{1/4}$$
for $X$ sufficiently large, by the prime number theorem. This periodic extension is used only for the ratios. It does not assert periodicity of the primality condition or of the central phase.

Here are two local estimates, with absolute implied constants. Write $f_r(s)=(\pi_s/r)_3$ and take $a=1$ or 2. Under the uniform law on residues modulo $r$ avoiding $F(s)=0$, one has
$$|\mathbb E f_r(s)^a|\ll 1/r.$$
Under the uniform law avoiding $F(s)F(s+u)=0$, for $r\nmid u$,
$$|\mathbb E(f_r(s)\overline{f_r(s+u)})^a|\ll 1/\sqrt r. \tag{4}$$
Empty admissible sets contribute nothing.

For the proof use $b=3\sqrt{-3}$ and $R(s)=(1+bs)/(1-bs)$. In the split case $r\equiv1\bmod3$, evaluation at the two conjugate primes above $r$ gives mutually inverse cubic characters on the two components, so $f_r$ is a nontrivial cubic character of $R(s)$ in $\mathbb F_r^\times$. In the inert case Frobenius interchanges the components and $\pi_s^{r-1}=1/R(s)$. The symbol is a cubic character of $R(s)$ in the norm-one torus of order $r+1$. The fractional linear map parametrizes either group, missing just $-1$ at infinity once zeros and poles are removed. A nontrivial character sums to zero over the group. Deleting the remaining forbidden residues changes a sum by $O(1)$.

For the second bound count the three twists $y^3=t R(s)/R(s+u)$ in the same one-dimensional torus, with $t$ representing the three cube classes. Over the algebraic closure, after splitting the torus, the rational function has zeros $-1/b,1/b-u$ and poles $1/b,-1/b-u$. No zero meets a pole for $u\ne0$ in the field. Repeated zeros or poles have order two, so the function is not a cube. Each cover is geometrically irreducible, with at most four branch points and genus at most two by tame Riemann–Hurwitz. The Hasse–Weil bound on its smooth projective model gives $r+O(\sqrt r)$ points. Removing the finitely many bad fibers costs $O(1)$. Each surviving $s$ contributes three points for its matching cube class, zero otherwise. The three class counts are therefore $r/3+O(\sqrt r)$, which proves (4). In the inert case the map and the equations descend over $\mathbb F_r$ because conjugation inverts $R$ and the target is the norm-one torus.

### 3.2. The sieve majorant

Use either single parameters or pairs $s,s+u$ with positive even $u\le (\log X)^3$. In the pair case let $J(s)=F(s)F(s+u)$, in the single case $J=F$. Consider the uniform law on the odd residues modulo $P$ avoiding $J(s)=0\bmod r$ for every $5\le r\le3H$. Denote this product law by $\mathbb E_J$. For any nonnegative $P$-periodic function $L$ on the allowed classes the following bound holds, with the sum over actual prime parameters in the dyadic interval (both parameters in the pair case):
$$\sum L(s)\ll \frac X{(\log X)^\kappa}\,C(u)\,\mathbb E_J L,\qquad
\kappa=2\ \text{or}\ 4. \tag{5}$$
Here and below products and sums over local indices $r$ use rational primes. The single case has $C=1$. In the pair case one can take
$$C(u)=\prod_{r\mid \Delta(u),\ r\ge5\ {\rm prime}}(1+C_0/r),\quad
\Delta(u)=\operatorname{Res}_t(F(t),F(t+u)),$$
with a large absolute $C_0$. This is a fixed nonzero integer polynomial in $u$ with no positive integer root, since the four complex roots of $F$ are purely imaginary.

To see (5), remove $r\le 3H$ by the residue condition and apply the Selberg upper-bound sieve separately to each allowed progression of length $\asymp X/P$. The remaining primes have root counts $\rho_J(r)\le8$, with $\rho_F(r)=2[r\equiv1\bmod4]+2[r\equiv1\bmod3]$ for $r\ge5$. Also $\rho_J(r)\le2\rho_F(r)$ for pairs, with equality away from $\Delta(u)$. These give the uniform sieve dimension upper bound by Mertens in fixed progressions. A local obstruction makes the set empty. Otherwise the sieve gives
$$\ll (X/P)\prod_{3H<r\le X^{1/100}}(1-\rho_J(r)/r)$$
per progression. For detail, take the Selberg divisor cutoff $X^{1/10}$. In its denominator, even the squarefree terms supported on the displayed primes up to the divisor cutoff give a constant times the reciprocal product. Indeed under independent selections with probabilities $\rho_J(r)/r$, the expected log product is at most $(8/100+o(1))\log X$, so Markov leaves positive mass below the cutoff. The square expansion error is $\ll\sum_{d\le X^{1/5}}24^{\nu(d)}\ll X^{1/5}(\log X)^{23}$, where $\nu$ counts distinct prime factors. This follows from the usual Selberg weights bounded by one and the progression remainder $\le\rho_J(d)$ on squarefree $d$. This error is absorbed since $P\le X^{1/4}$. Multiplying by the number of allowed classes restores the product at the small primes, up to an absolute constant for 2 and 3. Comparing with the single or squared product for $F$ proves (5).

For all $R\ge1$ we have $\sum_{u\le R} C(u)^2\ll R$. Indeed expand the product into squarefree divisors $d\mid\Delta(u)$ with coefficients $\le C_1^{\nu(d)}/d$. The number of roots modulo $d$ is at most $C_2^{\nu(d)}$ by the Chinese remainder theorem, absorbing the finitely many content primes. Sum $(R/d+1)(C_1C_2)^{\nu(d)}/d$ for $d\ll(2R)^{\deg\Delta}$. The first part is $O(R)$ by convergence and the second grows at most as a fixed power of $\log(2R)$, hence is $O(R)$ as well.

### 3.3. How often do the interval products have new factors?

Work in a dyadic range $U\le l<h<2U$ and set $d=h-l$. Divide the range into a bounded number of consecutive subintervals of length at most $\epsilon U$ for a sufficiently small fixed $\epsilon>0$. Consider pairs within a subinterval. We claim that, except for $O(U)$ pairs in total, the product $\prod_{j=l+1}^h(3j-1)$ has at least eight distinct prime factors $r>d$, each with exponent 1 or 2.

Here is a proof with the exceptional pairs included in the count. Ignore bounded $d$ at a cost $O(U)$. Each prime $r>d$ occurs in just one factor since $r\ne3$. For primes $r\le d$ the total logarithmic contribution with multiplicity is at most
$$d\sum_{r\le d}\frac{\log r}{r-1}+\pi(d)\log(6U)
\le d\log d+O(d)+2d\log(6U)/\log d.$$
This uses at most $d/r^a+1$ occurrences at each power $r^a$. The product itself has log at least $d\log U$. If $d\le\sqrt U$, the difference is at least $c_1d\log U$ for sufficiently large absolute $d$, so $\gg d$ positions have a prime factor exceeding $d$. Unless at least eight positions give exponents 1 or 2, $\gg d$ positions are divisible by a cube $r^3$ with $r>d$. There are $\ll U\sum_{n>d}n^{-3}\ll U/d^2$ such positions in the whole range by counting multiples up to $6U$. Each lies in at most $d$ windows of this length. Thus only $O(U/d^2)$ windows fail at this $d$. For $\sqrt U<d\le\epsilon U$, the difference of the log bounds is at least $d$ by taking $\epsilon$ small. This gives at least $d/\log(6U)$ positions and there are no cubes $r^3\le6U$ with $r>d$ for large $U$. The bounded ranges are absorbed by the constants. Summing proves the claim.

### 3.4. Second moments and the passage to ordered lags

For any complex $|b_h|\le1$ the preceding estimates give
$$\sum_{s\ {\rm prime\ parameter}}\left|\sum_{h<H} b_h D_h(s)\right|^2\ll B H, \tag{6}$$
$$\sum_{1\le u\le R,\ u\ {\rm even}}\ \sum_{s,s+u\ {\rm prime\ parameters}}
\left|\sum_{h<H} b_h D_h(s+u)\overline{D_h(s)}\right|^2
\ll \frac{RXH}{(\log X)^4}\qquad(1\le R\le(\log X)^3). \tag{7}$$

Apply (5) to the nonnegative square before expanding over $h,l$. On a subinterval of §3.3 an exceptional or diagonal term costs at most one in the local average. For a good pair use eight of the indicated primes. In (6) the absolute value of the product of local averages is $\ll d^{-8}$ by §3.1. In (7), unless at least four of the eight primes divide $u$, at least four have the second bound of (4), giving $\ll d^{-2}$. The exceptional $u$ number $O(R/d^4)$ by summing over choices of four distinct divisors. Their total $C(u)$ weight is $O(R/d^2)$ by Cauchy–Schwarz and §3.2. All other local factors have modulus at most one. Since $\sum_d d^{-2}<\infty$, the bound on the expanded local sum is $O(U)$ in (6) and $O(RU)$ after weighting and summing over $u$ in (7). The bounded number of subintervals costs a constant by Cauchy–Schwarz. Combine dyadic pieces, including $h=0$ separately, by the triangle inequality in the respective square norms and $\sum_{U\ {\rm dyadic}\le H}\sqrt U\ll\sqrt H$.

For the first part of (3), take $b_h$ aligning the inner sums in the left hand side. Interchange the sums, use $|z_{i,0}|=1$, and apply Cauchy–Schwarz with (6) and $M\ll B$ from (5). For the second part use $b_h$ aligning the correlations. Write $u_i=s_{i+k}-s_i$. Then $\sum_i u_i\le kX$ by telescoping. Set $L=(\log X)^2$, $R=L\sqrt H$. Terms with $u_i>R$ contribute $\ll_k HX/R\ll_k B\sqrt H$ before division by $H$. For the others apply weighted Cauchy–Schwarz with weights $1+u_i/L$. Their sum is $O_k(B)$. The second square sum has reciprocal weights and is bounded by (7), first through $L$ and then on dyadic blocks up to $R$. Each block costs $O(LXH/(\log X)^4)=O(BH)$. This gives $O_k(B\sqrt{H\log(2H)})$ before division by $H$, as asserted. Extra weights independent of $h$ disappear under the same inequalities.

### 3.5. Why (3) cannot pick out the required endpoint

The bound has an exact invariance that limits the method. Replace $z_{i,h}$ by $\alpha_i z_{i,h}$ for arbitrary cube roots $\alpha_i$. The ratios $D_h(s_i)$ are unchanged, and the proof of (3) applies verbatim to both the mean and the lag sums. Taking $\alpha_i=\omega\overline{z_{i,0}}$ would make every central label $\omega$ in the modified array. No argument relying only on these ratio estimates can force (2). This example concerns the scope of the method. The modified central labels need not be factorial values. A proof for $h=0$ must exploit information about the initial phase itself, for example through the unshifted unit exponent in [UNIT_DISTRIBUTION.md](UNIT_DISTRIBUTION.md).

## 4. Finite tests

The script reorients the [certified data](cr_certified.tsv) by sending the residue $-(1+3s)/(6s)\bmod q_s$ to $\omega$. This can exchange the last two classes relative to the earlier tables. It preserves the first. The exceptional $q=7$ is omitted as in the unit study.

| Domain | Count | Label 1 | Label $\omega$ | Label $\omega^2$ | Mean five-term energy | Lower bound (1) per label |
|---|---:|---:|---:|---:|---:|---:|
| All level-zero primes $7<q<610000000000$ | 20,195 | 6,607 | 6,894 | 6,694 | 5.08791 | 1,287 |
| Prime pairs $q>7$, $pq<10^{25}$ | 4,835 | 1,597 | 1,690 | 1,548 | 4.78928 | 356 |
| Pairs with $320000<s\le640000$ | 1,821 | 621 | 639 | 561 | 4.57127 | 148 |
| Pairs with $700001<s\le757479$ | 311 | 108 | 114 | 89 | 4.84039 | 23 |

For all 4,835 pairs the exact squared absolute value of the central sum is 15,607. Twice the real parts at lags 1 to 4 are $(-247,-93,70,101)$ and $E(0)=23137$. In the 16-offset check the sum of the 4,835 individual row energies is 76,955 compared with $16M=77,360$. This is a finite diagnostic and is outside the stated asymptotic range for $H$ at these sizes. No inference of an asymptotic law is made from the data.

The code also checks the two sharpness mixtures, the local torus counts at the 166 primes from 5 through 997, and all 75,956 nonzero shifts modulo those primes against a loose local bound. These checks do not certify the analytic proof.

## 5. Inputs and reproduction

* Cubic reciprocity and the supplement at 3 as in [CUBE_ROOT.md](CUBE_ROOT.md), Lemmas 1–2 and references there. See also [Booher, Cubic Reciprocity](https://www.math.canterbury.ac.nz/~j.booher/expos/cubic_rec_promys.pdf).
* The classical Selberg upper-bound sieve, e.g. [Ford, Sieve Methods](https://ford126.web.illinois.edu/sieve2023.pdf), and the prime number theorem and Mertens estimates for fixed arithmetic progressions.
* Tame Riemann–Hurwitz and the Hasse–Weil bound for smooth projective curves over finite fields, e.g. [Stoll, Arithmetic of Hyperelliptic Curves](https://www.mathe2.uni-bayreuth.de/stoll/teaching/ArithHypKurven-SS2019/Skript-ArithHypCurves-pub-screen.pdf) for the general point bound.

Run from the repository root with Python 3.10+ and assertions enabled.

```bash
python3 cancellation.py > check_cancellation.log
diff -u cancellation.log check_cancellation.log
```

Developed with OpenAI GPT-6 (Codex). This is a proposed partial result pending external review, with no claim of priority.
