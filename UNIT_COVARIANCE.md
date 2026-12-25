# Recovering the undeleted covariance from reductions of cyclotomic units

25 December 2026 · Erdős #1073 · Partial results for review

## 1. Target and scope

As in [Paired deletions](PAIRED_DELETIONS.md), take the odd $s_i$ in $(X,2X]$ in increasing order for which $p_i=(9s_i^2+1)/2$ and $q_i=(27s_i^2+1)/4$ are prime. Exclude $s=1$. Put $m_i=(q_i-1)/3$, $z_i=\chi_i(m_i!)=\omega^{Y_i}$ with the [primary orientation](ENDPOINT.md), and $W=M-4$ for $M\ge5$ parameters. Let $e=(i,j)$ run through $1\le j-i\le4$ and $w_e$ count five-term windows containing both vertices. Thus $\sum_e w_e=10W$. The quantity to control is
$$\rho_X=\frac1{10W}\sum_e w_e\Re(z_j\bar z_i)=\frac{E(z)/W-5}{20}
=\frac{\mathbb E B_+B_-}{5W}+O(1/M).$$
The last equality uses logarithmic subsets in [Theorem B](PAIRED_DELETIONS.md). The first two expressions are exact and independent of that theorem.

We give a local formula for $z_i$, a bound for the error in replacing $\rho_X$ by local pair statistics, and a finite robustness certificate. In particular at the expected pair-count scale it suffices to study **fixed auxiliary primes**, with a common margin for infinitely many such primes. At any polynomial pair-count scale, a version with primes of polylogarithmic size works. The local upper bound itself and growth of the prime-pair count remain open.

## 2. A residue formula with a Frobenius correction

Suppress $i$ and use the notation of [Level-zero units](LEVEL0_UNITS.md). In the cyclic cubic field $K$ of conductor $q$, write $\sigma$ for the generator advancing the cosets of $\chi$. With $\zeta=\zeta_q$ let
$$\theta_j=\prod_{\chi(a)=\omega^j}(1-\zeta^a),\qquad v_j=1+3\sum_{\chi(a)=\omega^j}\zeta^a,\qquad
u_j=\theta_j/v_j,\qquad w_j=v_{j+1}/v_j.$$
Here $j$ is read modulo three. Both $\theta_0$ and $v_0$ have norm $q$. By [the index result](UNIT_INDEX.md) and the norm-one property,
$$u_0=w_0^a w_1^b,\qquad a,b\in\mathbb Z.$$
There is no minus sign since $K$ has odd degree. Set $\beta=a+b\omega$. From Theorem 4 of the unit note and [the oriented congruence](ENDPOINT.md),
$$1-(1-\omega)\beta=2\gamma\equiv\bar z\equiv1+Y(1-\omega)\pmod{3\mathbb Z[\omega]}.$$
Since $(1-\omega)^2$ is associated to 3, this gives $a+b\equiv-Y\bmod3$.

Fix a rational prime $\ell\equiv1\bmod3$, $\ell\ne q$. Let $d\in\{0,1,2\}$ satisfy $\chi(\ell)=\omega^d$. Work in $\mathcal O_K/\ell\mathcal O_K$ where raising to $\ell$ acts by $\sigma^d$. For a norm-one element with conjugates $x_0,x_1,x_2$ put
$$\mathcal R_\ell(x)=\frac{\prod_{0\le j<d}x_j}{(x_1 x_2^2)^{(\ell-1)/3}}.$$
The empty product is one. If $x_j=y_{j+1}/y_j$ for invertible $y_j=\sigma^j(y_0)$, the numerator equals $y_0^{\ell-1}$ and $x_1 x_2^2=y_0^3/N(y_0)$. Hence $\mathcal R_\ell(x)=N(y_0)^{(\ell-1)/3}$. Apply multiplicativity to $w_0,w_1$ to obtain the scalar identity
$$\boxed{\mathcal R_\ell(u)=Q_\ell^{-Y},\qquad Q_\ell=q^{(\ell-1)/3}\bmod\ell.} \tag{1}$$
In particular this reads the full oriented phase whenever $Q_\ell\ne1$, even if $\ell$ is inert in $K$. When $d=0$ it uses just one residue field $\mathbb F_\ell$ and reduces to
$$\mathcal R_\ell(u)=\left(\frac{\theta_0 v_2}{\theta_2 v_0}\right)^{(\ell-1)/3}.$$
Here $1/(u_1u_2^2)=u_0/u_2$. The scalar is independent of the prime above $\ell$.

Choose either primitive cube root $\xi$ in $\mathbb F_\ell$. Write $Q_\ell=\xi^A$ and $\mathcal R_\ell(u)=\xi^R$, with exponents in $\mathbb F_3$. For $A\ne0$, $-AR=Y$ since $A^2=1$. Replacing $\xi$ by its inverse changes both signs.

## 3. Two local statistics

Use either of these masks $I_\ell(i)$, with $\kappa$ its reference proportion among the nine possibilities for $(A,d)$.

| Mask | Test | $\kappa$ |
|---|---|---:|
| All Frobenius classes | $A\ne0$ | $2/3$ |
| Split only | $A\ne0,\ d=0$ | $2/9$ |

In both cases omit $q_i=\ell$, which cannot occur for the asymptotic ranges below. At a retained vertex define $Z_{\ell,i}=\omega^{-A_iR_i}$ by (1). Set
$$K_\ell=\frac{1}{10W\kappa^2}\sum_{e=(i,j)\ {\rm retained}}w_e\Re(Z_{\ell,j}\overline{Z_{\ell,i}}),\qquad
D_\ell=\frac{1}{10W\kappa^2}\sum_{e\ {\rm retained}}w_e.$$
Retention requires both endpoints. Where $D_\ell>0$, set $L_\ell=K_\ell/D_\ell$. This lies between $-1/2$ and 1. It is below $1/10$ precisely when the weighted fraction of unequal retained pairs exceeds $3/5$.

**Theorem 1 (fixed primes at the sieve scale).** Put $B=X/(\log X)^2$. Uniformly for $\ell\equiv1\bmod3$ up to $(\log X)/100$ there exist errors $r_\ell$ such that
$$|K_\ell-\rho_X|+|D_\ell-1|
\ll \frac{B}{W}\ell^{-1/4}+r_\ell,\qquad
\sum_\ell r_\ell^2\ll (B/W)^2. \tag{2}$$
The sum runs over the same primes. In particular, if $M\gg B$, for any fixed tolerance only a bounded number of primes in this expanding range can have $D_\ell=0$ or $|L_\ell-\rho_X|$ larger than the tolerance.

**Fixed-prime criterion.** On a sequence with $M\gg B$ the following condition suffices for a fixed gap below $1/10$ in $\rho_X$. There exist $\eta>0$ and infinitely many fixed auxiliary primes $\ell$ for each of which $D_\ell>0$ eventually and $\limsup_X L_\ell\le1/10-\eta$. Conversely, given a gap in $\rho_X$, at each sufficiently large $X$ all but a bounded number of primes in range satisfy a local gap. Along a further subsequence one gets the fixed-prime condition by diagonal extraction. The subsequence qualification accounts for the possibility of moving exceptional sets.

**Theorem 2 (polynomial pair counts).** Suppose $M\ge X^\delta$ with $0<\delta\le1$. For any fixed $A_0>18/\delta$ put $Y_*=(\log X)^{A_0}$. For either mask,
$$\frac{1}{P}\sum_{\substack{Y_*<\ell\le2Y_*\\\ell\equiv1\bmod3}}
\big(|K_\ell-\rho_X|+|D_\ell-1|\big)
\ll (\log X)^{-(A_0\delta-18)/36+o(1)}, \tag{3}$$
where $P$ counts these primes. Thus a local upper bound with a fixed margin on even a fixed positive fraction of the primes at each scale would suffice. The large exponent in this elementary version is not optimized.

All bounds apply with the primary orientation fixed in advance. Formula (1) is the arithmetic step. The estimates below control the loss from retaining only certain vertices, uniformly even for arbitrary fixed labels in place of $z_i$ when the retained labels are given. Thus they do not prove a bias bound on those labels.

## 4. Proof of Theorem 1

Use $\pi_s=(1+3s\sqrt{-3})/2$ with $\sqrt{-3}=1+2\omega$ and let $\lambda$ be the primary prime above $\ell$ sending $\omega$ to $\xi$. With the cubic symbol valued in $\{1,\omega,\omega^2\}$ define
$$\omega^a=(\pi_s/\lambda)_3,\qquad \omega^b=(\bar\pi_s/\lambda)_3.$$
Then $A=a+b,\ d=a-b$. The second identity follows by [cubic reciprocity](https://www.math.canterbury.ac.nz/~j.booher/expos/cubic_rec_promys.pdf), using $\ell=\lambda\bar\lambda$ and conjugation. This change of coordinates is invertible modulo three. Reduction of $\pi_s,\bar\pi_s$ gives two affine forms with distinct roots.

Fix a lag $k\le4$ and a gap $u=s_{i+k}-s_i$. On residues $s\bmod\ell$ avoiding $F(s)F(s+u)=0$, where $F(s)=(9s^2+1)(27s^2+1)$, let $p_\ell(u)$ denote the mean of $I_\ell(s)I_\ell(s+u)$. Empty local sets give no pairs. Unless $\ell\mid u(27u^2+4)$, the four affine forms for $s,s+u$ have distinct roots. Every nonconstant Fourier term in the four exponents is a cubic character of a product with some root of multiplicity one or two. The [multiplicative Weil bound](https://page.mi.fu-berlin.de/szabo/PDF/SubgraphsPNG.pdf) gives a complete sum $O(\sqrt\ell)$, and deleting the excluded residues costs $O(1)$. Consequently
$$p_\ell(u)=\kappa^2+O(\ell^{-1/2})$$
outside the exceptional congruences. We use the trivial bound for the other gaps.

Here are the sieve inputs, with proof in [Cancellation, §3.2](CANCELLATION.md). Write $T=(\log X)^2$. For positive even $u\le(\log X)^3$ and nonnegative tests $G$ on the small-prime residues of $s$ up to $(\log X)/100$, the sum over admissible prime pairs of parameters $s,s+u$ is
$$\ll C(u)\frac{X}{T^2}\mathbb E_u G,\qquad
\sum_{u\le R} C(u)^2\ll R.$$
Here $\mathbb E_u$ is the product of the uniform laws on the allowed residue sets. One can take the earlier sieve cutoff $3H$ with $H=\lceil(\log X)/300\rceil$ and ignore extra primes. The single-parameter bound gives $M\ll B$.

For arbitrary complex edge coefficients $|c_i|\le1$ independent of $\ell$, first center each summand by $p_\ell(u_i)$, where $u_i=s_{i+k}-s_i$. We claim
$$\sum_\ell\left|\sum_i c_i(I_\ell(i) I_\ell(i+k)-p_\ell(u_i))\right|^2\ll B^2. \tag{4}$$
By duality take coefficients $b_\ell$ of squared norm one. At fixed gap the fourth moment of $\sum_\ell b_\ell(I_\ell(s) I_\ell(s+u)-p_\ell(u))$ under $\mathbb E_u$ is $O(1)$ by independence and centering. Only terms with each prime appearing at least twice survive. Apply the sieve to this nonnegative fourth power. Through gaps $u\le R\le(\log X)^3$ the sum of fourth powers is $O(RX/T^2)$, including all pairs before selecting a lag. Through $T$ this is $O(B)$, giving $O(B)$ for the selected first absolute moment by Hölder. For $2^{h-1}T<u\le2^hT$ with $h\ge1$ there are $O_k(B/2^h)$ selected pairs since $\sum_i u_i\le kX$. Their first absolute moment is $O_k(B2^{-h/2})$ by Hölder, with the last block truncated if needed. The remaining gaps above $(\log X)^3$ number $O_k(B/\log X)$ and each dual sum is $O(\sqrt{\log X})$. Summation proves (4).

To replace the centers by $\kappa^2$, truncate at $R=T\ell^{1/4}$. The tail costs $O_k(B\ell^{-1/4})$. There are $O(R/\ell)$ exceptional gaps through $R$ since $R\ge\ell$ and the polynomial has at most three roots. Cauchy–Schwarz bounds the sum of $C(u)$ over them by $O(R/\sqrt\ell)$. Their contribution by the sieve is $O(B\ell^{-1/4})$. Ordinary gaps cost $O(M/\sqrt\ell)$. Use (4) for each lag with coefficients $w_e/4$ and $w_e\Re(z_j\bar z_i)/4$, and divide by the normalizations in §3. This proves (2).

For the sufficient fixed-prime criterion, choose a finite subset of the proposed primes larger than the uniform bound on the number of exceptions at tolerance $\eta/4$. For large $X$ all members are in range and satisfy $L_\ell\le1/10-3\eta/4$. At least one approximates $\rho_X$ to within $\eta/4$. For the subsequence assertion, pass successively to subsequences on which the exceptional indicator at each fixed prime stabilizes. At most the same bounded number of indicators can stabilize at one.

## 5. Proof of Theorem 2

Fix one lag. Expand the two masks in the four variables $a_i,b_i,a_j,b_j$ modulo three. The constant term is $\kappa^2$. By reciprocity each nonconstant term is $\Psi_e(\lambda)$ for a character on $\mathbb Z[\omega]$ of the form
$$\Psi_e(x)=\prod_{t=i,j}(x/\pi_{s_t})_3^{h_t}(x/\bar\pi_{s_t})_3^{h'_t}$$
with fixed exponents in $\{0,1,2\}$, not all zero. Omit factors of exponent zero. For this fixed term and lag different edges give distinct characters even when only one endpoint occurs. Indeed the supporting prime ideals determine that endpoint or both endpoints. The two primes above each $q_i$ are distinct. We have $P\asymp Y_*/\log Y_*$ by the [prime number theorem in fixed progressions](https://www.math.tau.ac.il/~rudnick/courses/sieves2015/fixed%20progressions.pdf).

Set $r=\lceil18\log X/\log Y_*\rceil$ and $J=(2Y_*)^{r/2}$. All products of $r$ selected $\lambda$ have both integer coordinates bounded by $2J$, by the Eisenstein norm. For arbitrary $|b_\ell|\le1$, raising $\sum b_\ell\Psi_e(\lambda)$ to power $r$ gives coefficients supported on this box, with sum of squares at most $r!P^r$. This follows from unique factorization, since there is just one fixed prime element for each $\ell$ and each multiset gives at most $r!$ ordered tuples.

For the matrix with these characters as rows evaluated on the whole integer box, diagonal Gram entries are $O(J^2)$. Each pair of distinct rows has a common rational period $D\ll X^8$ in both coordinates, the product of at most four distinct conductors $q_t$. The complete inner product modulo $D$ vanishes by the Chinese remainder theorem and character orthogonality, even when some local factors impose just a coprimality restriction. Tiling by $D$-squares leaves $O(JD)$ points since $J\ge X^9$. There are $O(X)$ rows, so the absolute row sums are $O(J^2)$. It follows that
$$\sum_e\left|P^{-1}\sum_\ell b_\ell\Psi_e(\lambda)\right|^{2r}
\ll J^2 r! P^{-r}\le X^{18/A_0+o(1)}.$$
Indeed $\log r=(1+o(1))\log\log X$ and $\log(2Y_*/P)=O(\log\log Y_*)$. For any $|c_e|\le1$ choose $b_\ell$ to align $\sum_e c_e\Psi_e(\lambda)$ and use Hölder. The average absolute sum divided by $M$ is at most
$$(X^{18/A_0+o(1)}/M)^{1/(2r)}\le(\log X)^{-(A_0\delta-18)/36+o(1)}.$$
Apply this to the finitely many Fourier terms and the two choices of edge weights from §4, using (1) at retained vertices. This proves (3).

## 6. Finite checks

The [script](unit_covariance.py) computes actual circular products in the period basis at all 14 conductors $7<q<30000$ in the family, simultaneously for $\ell=7,13,19,31,37,43,61,67,73$, skipping $q=\ell$. All 125 reductions satisfy (1), including 82 with $Q_\ell\ne1$. The 28 visible split cases also pass the single-field formula.

The larger test uses the [certified labels](CR_CERTIFIED.md) to simulate (1). It does not recompute the large circular products. For the 4,835 pairs with $pq<10^{25}$, keeping only edges visible at a common prime among $7,13,19,31$ gives $\rho_X\le941/9662<1/10$ on the whole list, with every missing edge assigned its worst possible real part. Here the notation $\rho_X$ means the same statistic on that list.

A stronger check allows each vertex to use any of $7,13,19$. Discard the 188 labels invisible at all three. In each five-term window give all missing entries to the most frequent remaining label. This maximizes the squared modulus because it maximizes the sum of squares of the multiplicities. Allowing different completions in overlapping windows gives an upper bound valid for every simultaneous assignment. Even under this relaxation the maximum upper bound on the 7,466 dyadic blocks of [the interval certificate](ENDPOINT.md) is $179/26<7$. All consecutive blocks of at least 235 rows also pass strictly by the prefix-minimum test. These are finite statements only.

Run with Python 3.10+ and NumPy, with assertions enabled.

~~~bash
python3 unit_covariance.py > check_unit_covariance.log
diff -u unit_covariance.log check_unit_covariance.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No claim of priority.
