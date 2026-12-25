# Cyclotomic products at 7 and 13 and a two-prime test for the 60% threshold

Erdős #1073 · 25 December 2026 · Partial results for review

## 1. Scope and notation

Let $s>1$ be odd, $q=(27s^2+1)/4$ prime, $m=(q-1)/3$ and $p=2m+1$. We require $p$ prime only for the pair sample and the application. Write $z=\chi(m!)=\omega^Y$ in the [primary orientation](ENDPOINT.md). For a primitive $q$th root $\zeta$ set
$$C_j=\{a:\chi(a)=\omega^j\},\quad
\theta_j=\prod_{a\in C_j}(1-\zeta^a),\qquad
v_j=1+3\eta_j=1+3\sum_{a\in C_j}\zeta^a.$$
Indices are modulo three. In the cyclic cubic field let $\sigma$ advance both triples. We use $N(\theta_0)=N(v_0)=q$ and
$$\theta_0/v_0=w_0^a w_1^b,\qquad
w_j=v_{j+1}/v_j,\qquad a+b\equiv-Y\pmod3$$
from [Unit covariance, §2](UNIT_COVARIANCE.md). The letters $a,b$ here are unit exponents.

We identify a rotation of order three and explain why it does not force equidistribution for the canonical products. A deterministic inequality uses only the phases recoverable at 7 or 13. It gives a finite lower bound of $30677/48310$ for the weighted unequal fraction over the full certified pair list even under arbitrary reassignment of the other phases. The uniform asymptotic inequality remains open.

## 2. Local classification and the relative rotation

Take $\ell=7$ or 13. Let $d$ satisfy $\chi(\ell)=\omega^d$ and let $Q=q^{(\ell-1)/3}\bmod\ell$. The auxiliary prime is called visible if $Q\ne1$. In the table $d$ is for the positive residue in each row. Negating the residue negates $d$. Classes where $\ell$ divides $pq$ are excluded.

| $\ell$ | $s\bmod\ell$ | $q\bmod\ell$ | $d$ | $Q$ | Type |
|---:|---:|---:|---:|---:|---|
| 7 | 0 | 2 | 0 | 4 | split |
| 7 | $\pm2$ | 1 | 1 | 1 | hidden |
| 7 | $\pm3$ | 5 | 2 | 4 | inert, visible |
| 13 | 0 | 10 | 0 | 3 | split |
| 13 | $\pm1$ | 7 | 0 | 9 | split |
| 13 | $\pm2$ | 11 | 1 | 3 | inert, visible |
| 13 | $\pm3$ | 9 | 2 | 9 | inert, visible |
| 13 | $\pm4$ | 1 | 2 | 1 | hidden |

For example compute $d$ by taking the difference of cubic exponents of $(1\pm3s(1+2\xi))/2$ modulo $\ell$, with $\xi=4,3$ respectively, by [cubic reciprocity](UNIT_COVARIANCE.md). There are 45 admissible classes modulo 91. The four hidden at both primes are $9,30,61,82$. This count alone says nothing about their density along prime pairs.

### Split case

Evaluate in any one copy of $\mathbb F_\ell$ and put $h=(\ell-1)/3$. Both triples $(\theta_j^h)_j$ and $(v_j^h)_j$ consist of cube roots with product $Q\ne1$. Each therefore has one exceptional position and two equal entries. Let the exceptional indices be $e_\theta,e_v$. Then
$$\boxed{Y=e_\theta-e_v\pmod3.} \tag{1}$$
Indeed, a triple with exceptional position $e$ has entries $cQ^{[j=e]}$ for a common cube root $c$. The quotient of entries 0 and 2 equals $Q^{1-e}$. Comparing the two triples by [the split formula](UNIT_COVARIANCE.md) gives $Q^{e_v-e_\theta}=Q^{-Y}$. Equivalently $\theta_0^h=c' v_{-Y}^h$ in the full residue algebra, with $c'$ a scalar cube root.

**Signed subset test.** When $\ell\mid s$ the roots of $x^3-3qx-q$ reduce to $1,-1/2,-1/2$. Consequently the values of $\eta_j$ are zero at $e_v$ and $-1/2$ elsewhere. Write $r=(\ell-1)/6$, which is 1 at 7 and 2 at 13. Form
$$F(X)=\prod_{a\in C_0}(1-X^a)^r\pmod{X^q-1,\ \ell}.$$
Its coefficients are constant on each $C_j$ by multiplication by cubes. Let $f_j$ be the coefficient at any exponent in $C_j$ and $f_*$ the constant coefficient. The $f_j$ count signed subset sums modulo $\ell$, with $r$ copies of the input set. Then **exactly two of the three $f_j$ agree and the exceptional index is $-Y$**.

To prove this, the ratios $\theta_i/\theta_j$ are squares in the cubic field by the half-coset identity in [Level-zero units](LEVEL0_UNITS.md). Their square roots are units, so these ratios reduce to squares. Thus $\theta_i^r/\theta_j^r$ lies in the group of cube roots, where squaring is injective. The exceptional index of $(\theta_j^r)$ is still $e_\theta$. Writing $b_j=f_j-f_*$ and using $1=-\sum\eta_j$ gives
$$\theta_i^r=\sum_j b_j\eta_{i+j}=(b_{e_v-i}-\sum_j b_j)/2.$$
Now use (1). In particular $f_1=f_2$ is the factorial success test in this subfamily.

### Inert case

Here the reduction lies in $\mathbb F_{\ell^3}$. Put $h=(\ell^2+\ell+1)/3$, namely 19 or 61. Then
$$\boxed{\theta_0^h=v_{-Y}^h.} \tag{2}$$
Indeed $(v_0^h)^3=q$ and Frobenius sends $v_0^h$ to $Qv_0^h$. Since Frobenius is $\sigma^d$ and $d^{-1}=d\bmod3$, we get $v_j^h=Q^{dj}v_0^h$. Hence $w_j^h=Q^d$ and (2) follows from the unit exponents. The matching index is unique exactly when $Q\ne1$.

For a hidden class $q\equiv1\bmod\ell$, both $w_j$ have order dividing $h$ modulo $\ell$. Modulo $\ell^k$ the kernel of reduction on units is an $\ell$-group by the filtration by powers of $\ell$. Thus the orders still have no factor 3. At a class hidden at both primes, any fixed pair of lift depths admits a common period $D$ coprime to 3 for these unit generators. Changing the formal exponent $a$ by multiples of $D$ preserves both reduced units while cycling through all three possible values of $a+b$ modulo three. This limits inference from the reduced unit equations alone. The changed exponents need not be those of the canonical circular product.

## 3. Which symmetry is available?

Replacing $\zeta$ by $\zeta^c$ with $\chi(c)=\omega^t$ moves both $\theta_j$ and $v_j$ to index $j+t$. It preserves $Y$ in (1) and (2). This includes Frobenius and all rechoices of primitive root. Conjugating the character changes $Y$ to $-Y$ and fixes zero.

Rotating **only** the product triple by $t$ changes the decoded phase to $Y-t$. For an edge of two visible parameters the three rotations at one endpoint yield exactly two inequalities of phases. Independent uniform rotations would give the desired fraction $2/3$. However the product and the period in the factorial identity are evaluated at the same primitive root with the same coset indexing. Changing just one breaks that requirement. Even preserving the two unordered triples, their norms, Frobenius laws and square ratios permits one to align every visible phase to zero in this relaxed model. Thus those symmetries alone cannot force a strict lower bound for the actual unequal fraction.

## 4. A quantitative two-prime criterion

Order the $M\ge5$ prime-pair parameters as in [Endpoint](ENDPOINT.md). Use the $W=M-4$ consecutive windows of length five. Let $D$ count unequal unordered pairs within these windows, with repeated incidences counted. The original energy is $E=25W-3D$. The target is $D/(10W)>3/5$ with a fixed margin.

Call a position visible if either prime recovers the phase. In a window with $r$ hidden positions, give each pair of visible positions weight
$$b_r=(2,3,4,8,0,0)_r,\qquad 0\le r\le5.$$
Let $N_r$ count windows with $r$ hidden, $H=\sum rN_r$, and let $A_t$ count weighted visible pairs with oriented difference $Y_j-Y_i=t\bmod3$, $i<j$. Put $A=\sum A_t$. For **every** completion of the unknown positions,
$$\boxed{2D\ \ge\ A_1+A_2-N_1.} \tag{3}$$
In a window with $d$ visible unequal pairs and maximum visible multiplicity $m_*$, the minimum possible total count is $d+r(5-r-m_*)$, achieved by sending every unknown to a most frequent label. Take $m_*=0$ for an empty visible set. Enumerating the partitions of $5-r$ into at most three parts gives the following pairs of values.

| $r$ | $(d,\text{minimum total})$ |
|---:|---|
| 0 | $(d,d)$ |
| 1 | $(0,0),(3,4),(4,6),(5,7)$ |
| 2 | $(0,0),(2,4),(3,7)$ |
| 3 | $(0,0),(1,4)$ |
| 4 or 5 | $(0,0)$ |

Twice each minimum is at least $b_r d-[r=1]$, proving (3).

**Sufficient approximate symmetry.** Suppose
$$H\le 9W/20,\qquad N_1-8N_4\ge W/4,\qquad
\max_t A_t-\min_t A_t\le A/80.$$
Then $D/(10W)\ge 0.6025$ and $E/W\le6.925$. Indeed $A_0\le A/3+A/120$, $A\le20W$, and direct summation gives
$$\tfrac23 A-12W-N_1=(4W-8H+N_1-8N_4)/3\ge13W/60.$$
Deducting $A/120$ leaves at least $W/20$ above $12W$ in (3). These three conditions are sufficient, not asserted asymptotically. The first two involve just positions modulo 91. The third is a quantitative condition on the **relative rotations** measured at 7 and 13.

## 5. Checks and finite certificates

[The program](symmetry91.py) first computes the circular products directly for the 30 conductors $7<q<260000$ in the family, including those with composite $p$. It uses [a cyclic coefficient calculation](coset91.cpp) modulo 91. Multiplication in the period basis is obtained by counting representations of each residue as a sum of two coset elements. The basis remains independent since its conjugate determinant is $\pm q$. The checks cover 13 split, 28 visible inert and 19 hidden reductions. They test all three relative rotations and, in the split case, all three evaluations in the base field. The subset test is also checked wherever applicable.

For the larger experiment we use the [certified phases](CR_CERTIFIED.md) in primary orientation. The table counts pair incidences in the original five-term windows on the 4,835 rows with $q>7$ and $pq<10^{25}$. Both endpoints must be visible at the indicated prime. No gaps are closed by removing a row.

| Prime and restriction | Unequal / total | Fraction |
|---|---:|---:|
| 7 split | 1230 / 1815 | 67.77% |
| 7 all visible | 11622 / 17357 | 66.96% |
| 13 split | 3657 / 5522 | 66.23% |
| 13 all visible | 19939 / 29536 | 67.51% |

Every admissible ordered pair of residues for consecutive parameters occurs with **each** phase difference, at least 45 times modulo 7 and at least eight times modulo 13. Each of the 45 admissible residues modulo 91 occurs with every phase at least 22 times. This excludes deterministic rules of these particular residue types.

For the union test discard the 431 hidden labels. We get
$$(N_0,\ldots,N_5)=(2981,1563,270,16,1,0),\qquad
(A_0,A_1,A_2)=(29726,30758,30638).$$
These satisfy all three conditions above. In fact (3) gives $D/(10W)\ge59833/96620$.

**Exact worst completion.** A dynamic program retains the last four labels and the largest energy accumulated for each such suffix. Append each permitted label, add the new window energy when present and maximize on the new suffix. This handles consistent choices across overlapping windows. On the full list the worst possible energy is $28744$ and the minimum unequal fraction is $30677/48310$, about **63.5003%**.

For the 7,466 dyadic blocks of [the interval certificate](ENDPOINT.md), 36 admit a completion of mean energy at least 7. These are hypothetical completions. All blocks with at least 36 rows have worst mean at most $109/16$, attained from $s=2887$ through 5267. A 35-row block from 2537 through 4823 admits energy $220$ over 31 windows. The scan skips a block only if maximizing independently in each window already gives a strict upper bound below $109/16$.

For arbitrary consecutive blocks a second scan maximizes $E-7W$ by subtracting 7 at every completed window. At each right endpoint merge the extended states from the preceding endpoint with the states for the block of length exactly 304 ending there. Induction covers all starts giving length at least 304. The largest excess is $-3$. The 303 rows from $s=66535$ through 107067 admit equality at 7. These two length cutoffs concern robust bounds under erasure, distinct from the original fully observed bounds. No extrapolation to unbounded intervals is used.

Run with Python 3.10+, NumPy and C++17, with assertions enabled. [Recorded output](symmetry91.log).

~~~bash
g++ -std=c++17 -O3 -march=native coset91.cpp -o coset91
python3 symmetry91.py > check_symmetry91.log
diff -u symmetry91.log check_symmetry91.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No claim of priority.
