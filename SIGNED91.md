# Signed subset rotations and energy after deleting unknown phases

Erdős #1073 · 25 December 2026 · Partial results for review

For the prime-pair family in [Endpoint](ENDPOINT.md), write $z_s=\chi_s(m!)=\omega^{Y_s}$ in primary orientation. Here $s>1$ is odd, $q=(27s^2+1)/4$, $m=(q-1)/3$ and $p=2m+1$. Order the parameters of an interval by increasing $s$ and let $M$ be their number. The energy $E$ sums the squared moduli of all $W=M-4$ five-term sums of the $z_s$.

We give signed subset formulas for every visible class at 7 and 13, a sharp degree bound in a local model, and a deletion identity for metric distances. In particular we can close all gaps and study four ordinary correlations on a shorter list. Section 4 proves an estimate on unbounded scales for **almost all small prime dilations**, conditional on the specified counts. The canonical multiplier 1 remains outside that estimate. We do not prove the unbounded energy bound for the factorials.

## 1. Signed sums for all 41 visible classes

Use the [local classification and identities](SYMMETRY91.md). For $\ell=7,13$ let $k=(\ell-1)/3$, $Q=q^k\bmod\ell$, $\chi_s(\ell)=\omega^d$ and $C_j=\chi_s^{-1}(\omega^j)$ in the nonzero residues modulo $q$. An index is visible if $Q\ne1$ for at least one of the two primes. On prime pairs this excludes precisely $s=9,30,61,82\bmod91$.

Work in $\mathbb F_\ell[X]/(X^q-1)$ and write
$$F_j=\prod_{a\in C_j}(1-X^a),\qquad
V_j=1+3\sum_{a\in C_j}X^a-\sum_{a=0}^{q-1} X^a.$$
A coefficient of $F_j^b$ at $X^t$ counts subsets of $b$ labelled copies of $C_j$ summing to $t\bmod q$, with sign $(-1)^{\# S}$. All these polynomials for positive powers vanish at 1. At a primitive root they evaluate to the cyclotomic products and corrected periods of the preceding note. Since $\ell\ne q$, equality at 1 and at all primitive roots gives equality in the ring. Coefficients are constant on each of the three cosets, so only four coordinates including the constant term are needed.

**Split case, $d=0$.** Put $r=k/2$. Exactly one shift $u\bmod3$ satisfies
$$F_0^r=c V_{-u}^{2k}\qquad(c\in\mathbb F_\ell^\times),\qquad u=Y_s.\tag{1}$$
Indeed $F_0^k$ is proportional to $V_{-Y_s}^k$ by the split identity. The ratios of the conjugate cyclotomic products are squares by the [half-coset identity](LEVEL0_UNITS.md). Their $r$-th powers thus belong to $\mu_3$, where taking the square twice is the identity. Consequently the three entries of $F_0^r$ are proportional to those of $F_0^{2k}$. The proportionality factor is common to all primitive roots since multiplication by $C_0$ fixes the values and the other cosets permute them. The exceptional position for $V^{2k}$ is unique since $Q^2\ne1$. This covers also $s=\pm1\bmod13$, where the earlier two-equal-coefficients test need not hold.

**Inert case, $d=1,2$.** Put $h=(\ell^2+\ell+1)/3$. Then
$$\boxed{F_d^{k+1}=Q^{-dY_s}V_0^h F_0^k.}\tag{2}$$
In fact $F_0^\ell=F_d$ by Frobenius, $(k+1)\ell=h+k$ and $F_0^h=V_{-Y_s}^h=Q^{-dY_s} V_0^h$ by the inert identity. Any coordinate nonzero on the right before scaling determines the scalar, hence $Y_s$ if visible. Such a coordinate exists by evaluation at a primitive root. The power $h$ occurs only on the explicit period polynomial, independent of signed subset data. When $Q=1$ the scalar is always 1.

| Auxiliary prime | Copies in (1) | Copies on the two sides of (2) |
|---|---:|---:|
| 7 | 1 | 3 and 2 |
| 13 | 2 | 5 and 4 |

For a common multiplier $n$ prime to $q$, replace the input sets $C_j$ in **only the signed subset products** by $nC_j$. If $\chi_s(n)=\omega^t$, this shifts every product by $t$. Both formulas now read $Y_s-t$. The periods and the comparison coordinates stay fixed. Thus the new visible label is $z_s\overline{\chi_s(n)}$. This is a genuine change to the subsets unless $t=0$.

## 2. Optimal rational degree in the full local model

Fix a visible prime and the period data. Allow polynomial coordinates over the algebraic closure, of total degree at most $D$ in the three conjugate product values. Seek a quotient $P/R$ equal to the phase scalar on the full model described below. It suffices for the lower bound that $R$ be nonzero somewhere and that $P$ equal the scalar times $R$ everywhere. Constants and linear changes of basis cost no degree. The model may contain values never attained by the actual cyclotomic products.

In the inert model the coordinates are $x,x^\ell,x^{\ell^2}$, ordered by Frobenius, with $x^{N}=q$ and $N=\ell^2+\ell+1$. Up to a fixed factor the scalar is $x^h$. Formula (2) attains $D=k+1$. To prove minimality, monomials restrict to characters on a translate of $\mu_N$. Distinct exponents modulo $N$ are linearly independent there, so two degree-at-most-$D$ monomials must differ by $h\bmod N$. Let $(a,b,c)$ be their exponent difference, in the order giving $+h$. Put $u=a-c$, $v=b-c$. Then
$$u+\ell v\equiv h\bmod N,\qquad
|u|,|v|,|u-v|\le 2D.$$
For $D\le k$, the absolute value of the left side is at most $2k(\ell+1)=2h-2$. Hence it equals $h=(k+1)\ell-k$. If $v\le k$ then $u\ge2k+1$. If $v\ge k+1$ then $v-u\ge2k+1$. Both contradict the bounds.

In the split model take $x_0x_1x_2=q$ in $\mathbb F_\ell^\times$ with all ratios squares. Each entry has the square class of $q$. Up to a fixed factor the scalar is $(x_0/x_2)^k$ by the [split formula](UNIT_COVARIANCE.md). The quotient $(x_2/x_0)^r$ equals it without the fixed factor, since the ratio has order dividing $3r$. For the lower bound the model is a translate of the product-one triples in $\mu_{3r}^3$. By character independence the difference of two exponent vectors must equal $(k,0,-k)$ modulo $3r$ up to a common additive shift. Three such residues are equally spaced by $r$, so their integer representatives span at least $2r$. A difference of degree-at-most-$D$ monomials spans at most $2D$. Thus $D\ge r$.

These are degree bounds for rational extraction on the specified models. They do not bound algorithms using arbitrary lookup tables, nor the complexity of computing the original coefficients.

## 3. Closing gaps and putting them back

For a word $w$ in a metric space let $D_L(w)$ be the sum, over all length-$L$ windows, of distances over all unordered pairs of positions within that window. Count repeated incidences. Use zero for words shorter than $L$. For the discrete metric on the three phases put $D=D_5$. Then $E=25W-3D$.

**Deletion lemma.** For every subsequence $v$ of $w$,
$$D_L(w)\ge D_L(v). \tag{3}$$
In particular this compares windows formed **after closing gaps** with the original windows. It uses unnormalized sums.

**Proof.** Delete one position $t$ in a word of length $n\ge L$ indexed from zero. Write $a=\max(0,t-L+1)$, $b=\min(t,n-L)$ and $K=[b,a+L-1]$. Write $d_{ij}$ for the distance between entries. The exact decrease is
$$\begin{aligned}
&\sum_{i=a}^{b-1}\sum_{j=a+L}^{i+L}(d_{it}+d_{tj}-d_{ij})\\
&\quad+(b-a+1)\sum_{i\in K\setminus\{t\}} d_{it}
+\sum_{\substack{i<j\\ i,j\in K\setminus\{t\}}}d_{ij}.\tag{4}
\end{aligned}$$
Indeed only old starts $a,\ldots,b$ and replacement starts $a,\ldots,b-1$ matter. A replacement window with start $u$ consists of $[u,u+L]$ minus $t$. For $i<j$ avoiding $t$ subtract the size of $[a,b-1]\cap[j-L,i]$ from that of $[a,b]\cap[j-L+1,i]$. This gives $+1$ on pairs inside $K$, $-1$ on the cross pairs of the double sum and zero elsewhere. For pairs containing $t$ the multiplicities are $i-a+1$ on the left of $K$, $b+L-j$ on its right, and $b-a+1$ within it. This proves (4). All terms are nonnegative by the triangle inequality. Iterate.

Let $B$ be the number of hidden positions, $v$ the compressed visible word and $W_v=W-B>0$. With $\bar E_v=E(v)/W_v$, every completion satisfies
$$\boxed{\frac{E(w)}W\le(1-B/W)\bar E_v+25 B/W.}\tag{5}$$
For example $B/W\le0.09$ and $\bar E_v\le5.2$ imply $E/W\le6.982$. At $B/W=4/45$ the threshold for $\bar E_v$ is $215/41$, or $1/82$ for $(\bar E_v-5)/20$. The residue-class count alone does not establish this density. The coefficient 25 is sharp as a worst-case asymptotic cost. Appending a constant hidden tail gives equality up to a bounded boundary contribution to the total energy.

**A local improvement.** Reinsert the hidden symbols from left to right. When there are at least four positions on either side at insertion, let $l_i,r_j$ denote the symbols at distances $i,j$ from the inserted position. Add the bonus
$$\min_{c\in\{0,1,2\}}\sum_{\substack{i,j\ge1,\ i+j\le5\\l_i,r_j\ {\rm visible}}}
\left([l_i\ne c]+[r_j\ne c]-[l_i\ne r_j]\right).$$
Use zero near a boundary. This drops only nonnegative terms of (4), then minimizes over the inserted label. Sum these bonuses, repeat in reverse order, and take the **larger** sum $J$. Then $D(w)\ge D(v)+J$, so (5) improves by subtracting $3J/W$. In particular $B/W\le0.10$, $J\ge2B$ and $\bar E_v\le5.6$ suffice for $E/W\le6.94$. All these statistics use only visible labels and positions.

## 4. Almost all small prime dilations on unbounded scales

Take the pair parameters in $(X,2X]$ and assume $M\ge X^\delta$ for a fixed $\delta>0$. For a multiplier $n$ apply the signed subset tests of §1 to the dilated sets, independently using either visible auxiliary prime at each position. Leave **all hidden labels arbitrary**, even dependent on $n$. Let $R$ be the number of hidden positions immediately preceded by four consecutive visible positions and followed by at least four visible positions, the latter with gaps allowed.

**Theorem.** Put $H=\lfloor(\log X)^A\rfloor$. For any fixed $\epsilon>0$ the following estimates hold except for the indicated number of primes $n\le H$.

1. If $B/W\le1/10-\eta$ with fixed $\eta>0$ and $A>5/\delta$, then
$$E/W\le 7-20\eta+\epsilon$$
with at most $(\log X)^{A+1-A\delta/5+o(1)}$ exceptions.
2. If $B/W\le 13/100$, $R\ge2B/3$ and $A>17/\delta$, then
$$E/W\le 518/75+\epsilon$$
with at most $(\log X)^{A+1-A\delta/17+o(1)}$ exceptions.

Both exceptional sets have relative size tending to zero among these primes by the elementary Chebyshev lower bound. For completeness, $\binom{2m}{m}\ge4^m/(2m+1)$ and each prime contributes a power at most $2m$ by the floor formula at each prime power, giving $\pi(2m)\gg m/\log(2m)$.

**Proof.** We first prove a Fourier estimate for short patterns of the compressed word. Write its labels as $Z_i(n)=z_i\overline{\chi_i(n)}$, indexing only the visible positions in their new order. Consider a fixed nonconstant monomial in a fixed number of consecutive $Z_i(n)$ with exponents in $\{0,1,2\}$, of support size $d$. Sum over any subset of the valid starts with complex weights of modulus at most one fixed independently of $n$. The result is a sum
$$T(n)=\sum_i c_i\psi_i(n)$$
of distinct primitive characters. Indeed the smallest nonzero offset in the monomial identifies the start from the smallest conductor prime in the support. All primes $q_i$ are distinct and of size comparable to $X^2$. The Chinese remainder theorem gives primitivity on the product of the support primes. The original phases are absorbed in the coefficients.

For fixed $\tau>0$ let $\mathcal P$ be the $P$ primes up to $H$ with $|T(n)|>\tau M$. Choose $|b_n|=1$ aligning $b_n T(n)$ on these primes. Set
$$r=\left\lceil(2d+1)\log X/\log H\right\rceil,\qquad J=H^r.$$
The coefficients of the $r$-fold multiplicative convolution of $b_n$ are supported up to $J$ and have sum of squares at most $r!P^r$ by unique factorization. The matrix of $\psi_i(t)$ for $1\le t\le J$ has squared operator norm $O_d(J\log X)$. Indeed the Gram diagonal is at most $J$, and each off-diagonal entry is $O_d(X^{2d}\log X)$ by the Pólya–Vinogradov argument of [Paired deletions, §2](PAIRED_DELETIONS.md). The quotient has primitive conductor at most $O_d(X^{4d})$ and at most $2d$ primes to remove by inclusion-exclusion. There are $O(X)$ rows, so the absolute row sums give the claim. This use of the matrix estimate has constants independent of $r$.

Hölder followed by the matrix bound gives
$$M(\tau P)^{2r}\le\sum_i\left|\sum_{n\in\mathcal P} b_n\psi_i(n)\right|^{2r}
\ll_d J(\log X)r!P^r.$$
If $P>0$, then
$$P\ll_{d,\tau} Hr(\log X/M)^{1/r}
\le(\log X)^{A+1-A\delta/(2d+1)+o(1)}.$$
Thus for all but the stated exceptions the specified sums are small, with any prescribed fixed tolerance on the scale $M$. A finite number of patterns and weights can be handled together. Nothing here assumes independence of the original labels.

For the first assertion apply this with $d=2$ to the four lags on the compressed word, with the exact window multiplicities divided by four as weights. Expanding the squares gives $E(v)=5W_v+O(\tau M)$. Use (5) to obtain $E/W\le5+20B/W+O(\tau)$.

For the second assertion keep just the qualifying $R$ gaps in the forward insertion. The eight neighbours of each such gap form a length-eight block in the compressed list. Different qualifying gaps have different starts because there is a visible position immediately before each. Under eight independent uniform labels the bonus has mean
$$\mu=5864/2187>8/3.$$
For bonus values 0 through 8 the respective counts are $885,834,1284,1284,1320,726,174,48,6$ out of $3^8$, by enumerating the displayed minimum in §3. Expand this fixed function in the characters of $(\mathbb Z/3)^8$. The constant term is $\mu$, and each other term has $d\le8$. The estimate proves $J_{\rm bonus}\ge\mu R-O(\tau M)$, writing $J_{\rm bonus}$ for the insertion bonus to distinguish it from the matrix length. Therefore
$$E/W\le 5+20B/W-3\mu R/W+O(\tau)
\le5+(20-16/3)(13/100)+O(\tau)=518/75+O(\tau).$$
Choose $\tau$ sufficiently small in terms of $\epsilon$.

**Scope.** These bounds concern the signed subset products with a common prime multiplier. They tolerate adversarial missing phases, and only the stated count conditions are required. No claim is made that the prime-pair counts or the mask hypotheses hold on an unbounded sequence. Even if they do, this estimate does not control the undilated products. Indeed the Fourier argument works for arbitrary initial labels, including a constant visible word which at $n=1$ admits energy $25W$ after constant completion. This example concerns the estimate and gives no counterexample for the arithmetic sequence.

## 5. Checks on the undilated distribution

The [reproduction script](signed91.py) checks (1) and (2) by group-ring arithmetic on all 30 prime conductors in this family with $7<q<260000$, allowing composite $p$. It constructs $F_0$ with [coset91.cpp](coset91.cpp). The four-coordinate multiplication counts ordered representations of a target residue by two input classes, including zero as its own class. All 60 reductions pass, each with all three relative rotations. Separate tests check the degree intersections and the deletion identity coefficient by coefficient for 900 choices of length, window and deleted position.

For the larger scan we reuse the [certified labels](CR_CERTIFIED.md) in primary orientation. Of 4,835 prime pairs with $s>1$ and $pq<10^{25}$, the 4,404 visible phases have multiplicities $(1450,1532,1422)$. The following counts are unweighted on the compressed word, classified by the later exponent minus the earlier one modulo 3.

| Lag | 0 | 1 | 2 |
|---:|---:|---:|---:|
| 1 | 1408 | 1491 | 1504 |
| 2 | 1435 | 1500 | 1467 |
| 3 | 1501 | 1425 | 1475 |
| 4 | 1448 | 1480 | 1472 |

With exact end weights $D(v)=29617$ and $\bar E_v=21149/4400$. Compression alone proves $D(w)\ge29617>6\cdot4831$. The forward and backward bonuses are 1048 and 1039. Hence
$$D(w)\ge30665,\qquad E(w)/W\le28780/4831<5.958.$$
The [exact worst completion](SYMMETRY91.md) gave $D(w)\ge30677$. The local formula loses twelve incidences, but has no optimization over long words. Among the 7,466 dyadic blocks of [Endpoint](ENDPOINT.md), 64 are inconclusive under this new sufficient test. All with at least 38 terms pass with mismatch fraction at least $217/360$. The 37 terms from $s=2887$ through 5275 give exactly $3/5$ in the lower bound. This is a limitation of that bound.

The full finite sample has $R=312$ and $B=431$. For multiplier 1 and every prime multiplier below the smallest conductor 61, the largest upper bound on the completed mean is $30718/4831$ at 31. This last finite test changes the visible labels by the formula in §1. The large scans do not recompute the full subset products.

Run from the repository root with Python 3.10+, NumPy and C++17, with assertions enabled. [Recorded output](signed91.log).

~~~bash
g++ -std=c++17 -O3 -march=native coset91.cpp -o coset91
python3 signed91.py > check_signed91.log
diff -u signed91.log check_signed91.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No claim of priority.
