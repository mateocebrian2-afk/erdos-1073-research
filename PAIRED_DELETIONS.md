# Cancellation after deleting common factors and a covariance formula for the original energy

25 December 2026 · Erdős #1073 · Partial results for review

## 1. Statement

Let $s_1<\cdots<s_M$ be the odd parameters in $(X,2X]$ for which $p_i=(9s_i^2+1)/2$ and $q_i=(27s_i^2+1)/4$ are prime. Write $m_i=(q_i-1)/3$ and $z_i=\chi_i(m_i!)$ with the [primary cubic characters](ENDPOINT.md). Keep $h=0$ throughout. For a word $v$ of cube roots set
$$C_k(v)=\sum_{i=1}^{M-k}v_{i+k}\bar v_i,\qquad
E(v)=\sum_{i=1}^{W}\left|\sum_{j=0}^4 v_{i+j}\right|^2,\qquad W=M-4.$$
Take $M\ge5$. All limiting statements refer to $X\to\infty$ with $M\to\infty$, at any rate, unless a stronger hypothesis is stated. Existence of such a sequence for these prime pairs is open.

Consider two pools $I=\{n\in\mathbb Z:H/2<n\le H\}$ with $P=|I|$.

| Pool | $H$ | $g(n)$ | Delete for the minus word | Delete for the plus word |
|---|---:|---:|---|---|
| Short | $\lfloor\sqrt X\rfloor$ | $n$ | $n$ | $n^2$ |
| Long | $\lfloor X^2/2\rfloor$ | $2n$ | $2n$ | $n,4n$ |

For $S\subset I$ put
$$U_i(S)=\prod_{n\in S}\chi_i(g(n)),\qquad v_i^\pm=z_i U_i(S)^{\pm1}.$$
These are actual subproducts of $m_i!$ evaluated by $\chi_i$. In the plus column the deleted product per index is $g(n)^2$ and $\chi_i^{-2}=\chi_i$. The ranges in the long pool are disjoint and $4H\le m_i$ for large $X$.

**Connection to the reconstruction.** The short pool deletes individual terms of [formula (4)](ENDPOINT.md) with $d_a=1$, since $n^2\le X\le\lfloor\sqrt{q_i}\rfloor$. For a long-pool index $a$ the same formula represents the deleted factor by $L_i(t_{i,a})/L_i(d_{i,a})$. Thus these are specified deletions from the two reconstructed products at consecutive parameters. Multiplicativity reduces the resulting dependence on $n$ to a single Dirichlet character. We do not assume that the conductor-dependent exponents in the complete reconstruction are independent.

**Theorem A (one common deletion).** For $S=\{n\}$ chosen uniformly from either pool and each $k=1,2,3,4$,
$$\mathbb E_n |C_k(v^\pm)|^2=o(M^2),\qquad
\mathbb E_n\left|\frac{E(v^\pm)}{W}-5\right|^2=o(1). \tag{1}$$
In particular both energies per window are below 7 for a fraction $1-o(1)$ of indices in the pool. Without any growth hypothesis one has, for every $\epsilon>0$,
$$\mathbb E_n|C_k(v^\pm)|^2\ll_\epsilon X^\epsilon M^{2-1/r},
\qquad r=10\ \text{(short)},\quad r=3\ \text{(long)}. \tag{2}$$
This gives a power saving for polynomially many pairs. For example, if $M\ge X^\delta$ the fraction of failures in the long pool is $O_\delta(M^{-1/4})$ by taking $\epsilon=\delta/12$.

**Theorem B (transfer to the undeleted word).** Use edges $e=(i,j)$ with $1\le j-i\le4$ and let $w_e$ be the number of five-term windows containing both endpoints. Define
$$A_e=z_j\bar z_i,\quad \psi_e=\chi_j\bar\chi_i,\qquad
B_\pm=\sum_e\sqrt{w_e}\,\Re(v_j^\pm\bar v_i^\pm),\qquad
\rho_X=\frac{E(z)/W-5}{20}.$$
Take $S$ uniformly among subsets of size $\lceil\log M\rceil$ of either pool. Then
$$\boxed{\mathbb E B_\pm^2=5W+O(1),\qquad
\mathbb E B_+B_-=\frac{E(z)-5W}{4}+O(1).} \tag{3}$$
Both means are $O(1)$. In the long pool, **ten** distinct indices suffice for the same three second-moment estimates with errors $O_\epsilon(X^\epsilon)$, useful when $M\ge X^\delta$. For the logarithmic subset size one also has
$$\boxed{\Pr(B_+ B_->0)=\frac12+\frac{\arcsin\rho_X}{\pi}+o(1).} \tag{4}$$

Consequently a fixed gap below 7 in the original mean energy is equivalent, along any such sequence, to a fixed gap below
$$\frac12+\frac{\arcsin(1/10)}{\pi}=0.5318842804\ldots$$
in the sign agreement probability in (4). Equivalently one needs $\mathbb E B_+B_-/(5W)$ bounded away from $1/10$ on the lower side. These are reductions. **We do not prove this last bound.** The square roots of the multiplicities in $B_\pm$ ensure the correct end weights in (3).

## 2. Two estimates for character averages

We give details to distinguish the estimates needed for sparse parameter sets from those giving power savings. Distinct $q_i$ are primes of size $\asymp X^2$. Products of powers of the $\chi_i$ are encoded by vectors over $\mathbb F_3$ after identifying the chosen characters with exponent one. A nonzero vector gives a primitive character of conductor the product of the primes on its support, by the Chinese remainder theorem. When exponents cancel we always mean the primitive representative. At arguments $n$ and $g(n)$ in our pools no prime in question divides the argument.

**Bounded exception lemma.** For fixed $d$ and $\eta>0$, among all nonzero vectors supported on at most $d$ positions, only $O_{d,\eta}(1)$ satisfy
$$\left|P^{-1}\sum_{n\in I}\psi(g(n))\right|>\eta. \tag{5}$$
The constant can be very large. The dependence on $d$ is important.

The factor 2 in the long pool only multiplies the sum by a unit. One of the initial sums to $H$ or $\lfloor H/2\rfloor$ has modulus at least $\eta P/2$. Its length $x$ is at least a fixed positive power of the conductor $Q_\psi$, since $X^2\ll Q_\psi\ll_d X^{2d}$. Choose a sufficiently small fixed $\epsilon_0>0$ depending on $d,\eta$ so that $x\ge Q_\psi^{\epsilon_0}$ and the sum has modulus at least $\epsilon_0x$. For sufficiently large $X$, $\epsilon_0\ge(\log Q_\psi)^{-1/200}$. By [Granville and Soundararajan, Corollary 1.5](https://arxiv.org/pdf/1501.01804), $L(s,\psi)$ has a zero with real part at least $1-C_{d,\eta}/\log X$ and height at most $C_{d,\eta}$. The log-free density bound for primitive Dirichlet characters of conductors at most $Q$,
$$\sum_{\psi\ {\rm primitive},\ Q_\psi\le Q}N_\psi(\sigma,T)
\ll (QT)^{C(1-\sigma)}\qquad(1/2\le\sigma\le1,\ T\ge2),$$
follows for instance from [Brumley, Thorner and Zaman, Theorem 1.2](https://arxiv.org/pdf/1804.06402) with degree one and trivial fixed representation. Here $N_\psi$ counts zeros to the right of the indicated line up to height $T$ in absolute value. Enlarge constants to avoid boundary issues. With $Q\asymp_d X^{2d}$ the bound is $O_{d,\eta}(1)$. Distinct vectors give distinct primitive characters, proving (5).

**Power estimate.** Suppose $\mathcal F$ consists of $\ll X^b$ distinct such primitive characters supported on at most $d$ positions. For a fixed integer $r$ with $H^r\gg X^{2d+b}$ and arbitrary coefficients $a_n$,
$$\sum_{\psi\in\mathcal F}\left|\sum_{n\in I}a_n\psi(g(n))\right|^{2r}
\ll_{\epsilon,r,d} X^\epsilon H^r \left(\sum_{n\in I}|a_n|^2\right)^r. \tag{6}$$
Here and below the size bound for $\mathcal F$ has a fixed implied constant. Raise the inner sum to the $r$th power, dropping its constant phase. The multiplicative convolution coefficients $b_t$ are supported on $t\le H^r$ and have squared norm at most $\max_{t\le H^r}\tau_r(t)(\sum|a_n|^2)^r$ by Cauchy–Schwarz, where $\tau_r$ counts ordered factorizations into $r$ positive integers. The fixed-order divisor bound absorbs this maximum into $O_{\epsilon,r}(X^\epsilon)$.

For the matrix with rows $(\psi(t))_{t\le H^r}$ the Gram diagonal is at most $H^r$. Each off-diagonal entry is $O_d(X^{2d}\log X)$ by Pólya–Vinogradov. Indeed the quotient is induced by a nonprincipal primitive character of conductor at most $O_d(X^{4d})$, with at most $2d$ primes to remove by inclusion-exclusion. For a primitive conductor $Q'$ the bound follows by finite Fourier inversion with Gauss sums of magnitude $\sqrt{Q'}$ and summing the geometric-series bounds $\ll Q'/\min(j,Q'-j)$ over nonzero frequencies, with the factor $1/Q'$ from inversion. The maximum absolute row sum is therefore $O(H^r\log X)$. This proves (6) after adjusting $\epsilon$.

## 3. Proof of Theorem A

For either sign the lag sum takes the form $\sum_e A_e\psi_e(g(n))^{\pm1}$ on edges of lag $k$. The exponent vectors of these edges are linearly independent over $\mathbb F_3$, since the graph of a single lag is a disjoint union of paths. In particular the ordered nontrivial differences of two such vectors are distinct. Expanding the second moment and applying (5) with $d=4$ gives
$$\mathbb E_n|C_k(v^\pm)|^2\le M+\eta M^2+O_\eta(1).$$
First let $M\to\infty$, then $\eta\to0$. The argument allows arbitrary edge coefficients of modulus at most one. For the energy, use
$$E(v)-5W=2\sum_e w_e\Re(v_j\bar v_i),\qquad \sum_e w_e=10W,$$
and apply the same bound separately to each lag with coefficients multiplied by $w_e/4$. Cauchy–Schwarz proves (1).

For (2) put $C(n)=C_k(v^\pm)$ and $V=\sum_{n\in I}|C(n)|^2$. Use $a_n=\overline{C(n)}$ in (6) with $d=2,b=1$, and the $r$ in (2). By Hölder,
$$V\le M^{1-1/(2r)}\left(O_{\epsilon,r}(X^\epsilon H^r V^r)\right)^{1/(2r)}.$$
Divide by $\sqrt V$ if nonzero, square and use $P\asymp H$. This works with the same arbitrary coefficients, giving the asserted energy failure bound as well.

## 4. Proof of Theorem B

First consider independent uniform cube roots $U_i$ in place of the arithmetic products. Distinct edges are pairwise independent in their ratios $U_j\bar U_i$, including when they share one vertex. For a uniform cube root $U$ and $|A|=1$,
$$\mathbb E\Re(AU)^2=1/2,\qquad
\mathbb E\Re(AU)\Re(A\bar U)=\Re(A^2)/2.$$
Since $A_e^2=\bar A_e$, the means vanish and the second moments in (3) hold with zero error.

**Comparing mixed moments.** Fix total degree $t\ge1$. Expand a mixed moment of $B_+,B_-$ into oriented edge terms. Each term has bounded coefficient depending only on $t$ and character vector $v$ equal to a sum of $t$ signed edge vectors. A zero vector contributes identically in both models. For any *fixed nonzero* vector, the number of representing terms is $O_t(M^{\lfloor(t-1)/2\rfloor})$. Indeed, decompose the multigraph of the chosen edges into connected components. Each component meeting the support of $v$ is within distance $4t$ in index from an indicated vertex. Each remaining component costs at most $O_t(M)$ choices for its location and has at least two edges counted with multiplicity. There are finitely many relative configurations for fixed $t$, and at least one edge lies in a component meeting the support.

For $L=\lceil\log M\rceil$ let $f_l$ be the expected product of $\psi_v(g(n))$ over $l$ indices sampled without replacement. Write $p_j=\sum_{n\in I}\psi_v(g(n))^j$. Newton's identities for elementary symmetric functions divided by $\binom{P}{l}$ give
$$|f_l|\le\sum_{j=1}^l\frac{\binom P{l-j}}{l\binom P l}|p_j||f_{l-j}|,\qquad f_0=1.$$
For a nonexceptional vector in (5) with $d=2t$, $|p_1|\le\eta P$ and all $|p_j|\le P$. For $1\le l\le L$ the first coefficient including $|p_1|$ is at most $2\eta$, and those for $j\ge2$ are at most $2(2L/P)^{j-1}$ for large $X$. Set $a=\exp(-t-2)$ and $\eta=a/8$. Induction gives $|f_l|\le a^l$, since
$$2\eta/a+(2/a)\sum_{j\ge2}(2L/(Pa))^{j-1}<1$$
eventually. This uses $L=O(\log X)$ and $P\gg\sqrt X$. Thus $|f_L|\le M^{-t-2}$. The $O_t(M^t)$ terms of this kind cost $O_t(M^{-2})$ in total. The bounded exceptional set costs $O_t(M^{\lfloor(t-1)/2\rfloor})$ by the component count. For $t=1,2$ this proves the required $O(1)$ bounds. For every fixed $t$ the error after normalization by $(5W)^{t/2}$ tends to zero.

**Ten indices in the long pool.** For degree two use (6) with $d=4,b=2,r=5$ on the distinct nonzero vectors, with $a_n=1$. The sum of tenth powers of their absolute normalized means is $O_\epsilon(X^\epsilon)$. This proves the claimed error for ten independent draws with replacement, since every vector has bounded multiplicity. Conditioning on no repetitions changes each expectation of a unit product by $O(1/P)$, for an additional total cost $O(M^2/P)=O(1)$. No normal limit for this fixed number of indices is needed.

**Sign law.** Pass to a subsequence on which $\rho_X\to\rho$. In the independent model every fixed real linear combination of $B_\pm/\sqrt{5W}$ tends to a centered normal with the variance given by (3) after normalization. To see moment convergence directly, a component with one edge contributes zero. Configurations with any component of at least three edges contribute $o(1)$ after normalization. In a component of two edges only repetitions of the same edge contribute, by pairwise independence and centering. The surviving pairings give the Gaussian moments, since discarding intersections between different paired components costs $O_t(M^{t/2-1})$ before normalization. The argument includes zero limiting variance. Moment comparison transfers this to the arithmetic model, and the normal law is determined by its moments.

The limiting bivariate normal has unit marginal variances and correlation $\rho$. The axes thus have probability zero even at a singular limit. For two projections of a rotationally symmetric standard normal in the plane onto directions meeting at angle $\arccos\rho$, sign agreement has probability $1-\arccos\rho/\pi$. This proves (4) along the subsequence, hence the formula with the varying $\rho_X$ on the full sequence by compactness.

## 5. What remains and numerical checks

The comparison permits any initial cube-root labels independent of $S$. If they were all equal, (1) would still hold, while $\rho_X=1$ and $B_+=B_-$ identically. Thus marginal cancellation alone cannot remove the deletion. The unresolved task concerns **joint** fluctuations for the actual factorial phases. Prime-pair growth is a separate issue even if the unmodified energy bound is proved.

The [script](paired_deletions.py) uses the [certified data](CR_CERTIFIED.md) and checks the short reconstruction against direct character values. Here are counts of all single choices in the short pool and failures of the strict energy test for the two words separately.

| $X$ | $M$ | Pool size | Minus failures | Plus failures |
|---:|---:|---:|---:|---:|
| 3000 | 44 | 27 | 2 | 1 |
| 5000 | 72 | 35 | 1 | 1 |
| 10000 | 112 | 50 | 0 | 0 |
| 40000 | 336 | 100 | 0 | 0 |
| 160000 | 1006 | 200 | 0 | 0 |
| 320000 | 1821 | 283 | 0 | 0 |

For $X=5000$ the exhaustive check of 324,632 short-pool subsets of size five gives 164,668 sign agreements (50.725% rounded), compared with 50.796% from the limiting expression at $\rho_X=0.025$. At $X=320000$ the single-choice agreement is $151/283$, above the proposed threshold despite the original energy being below 7. Formula (4) uses logarithmic subset size and an asymptotic error. Larger subset spaces are sampled with a fixed seed. A separate long-pool test reconstructs 43,200 factors at $X=5000$ using short fractions. These diagnostics do not prove a limiting claim.

Run with Python 3.10+ and NumPy, with assertions enabled. The [log](paired_deletions.log) records the exact counts and rounded diagnostics.

~~~bash
python3 paired_deletions.py > check_paired.log
diff -u paired_deletions.log check_paired.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No claim of priority.
