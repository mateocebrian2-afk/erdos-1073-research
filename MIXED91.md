# Recovering multiplier 1 from paired dilations with small individual energies

Erdős #1073 · 25 December 2026 · Partial results for review

## 1. Statement

Take the $M\ge5$ prime-pair parameters of [Endpoint](ENDPOINT.md) in increasing order and put $W=M-4$. Thus $s>1$ is odd, $p=(9s^2+1)/2$, $q=(27s^2+1)/4$ are prime and $m=(q-1)/3$. Write $\chi_i$ for the primary cubic characters, $z_i=\chi_i(m_i!)$ and
$$z_i(n)=z_i\overline{\chi_i(n)},\qquad
E(n)=\sum_{j=0}^{W-1}\left|\sum_{a=0}^4 z_{j+a}(n)\right|^2.$$
Indices start at zero. Take multipliers coprime to every $q_i$. The [signed subset formulas](SIGNED91.md) read $z_i(n)$ at visible positions. Here we may also use the actual characters at all positions, or apply the identities to the compressed visible word and then use the deletion bound.

For $1\le k\le4$ and $0\le a\le4-k$ define the number of agreements
$$L_{ka}(n)=\sum_{j=0}^{W-1}[z_{j+a}(n)=z_{j+a+k}(n)].$$
The ten choices preserve the exact boundary weights. For a finite uniform family of multipliers put
$$T=\sum_{k,a}\mathbb E_n\big(L_{ka}(n)-L_{ka}(n^2)\big)^2.$$

**Exact recovery.** There is a family of $O(M)$ multiplier pairs, avoiding the identity action, with
$$\boxed{E(1)=25W-\tfrac92 T.}\tag{1}$$
One can arrange that **every** $E(n)$ and $E(n^2)$ in the family is $5W+O(\sqrt M)$, simultaneously for the actual initial word and a constant control word. The constant word has $E(1)=25W$. Thus even uniform square-root cancellation of both marginal energies, together with the actual multiplicative relation between the two actions, does not impose the desired bound for arbitrary initial words.

The exact criterion is $T>4W$, with a fixed positive margin on the scale $W$ for a uniform energy gap. Unlike the averaged covariance in [Paired deletions](PAIRED_DELETIONS.md), (1) is finite and uses integer agreement counts. Section 4 gives a variant using products of small primes with a power-saving error, and §5 gives a separate two-multiplier reduction specific to this family of conductors. The required lower bound on $T$ for the actual unbounded sequence remains open.

## 2. Finite orthogonality and the number of probes

Let $\omega=e^{2\pi i/3}$. Take $u$ uniform on $\mathbb F_3^r$ and use multipliers $n_u$ with
$$\chi_i(n_u)=\omega^{b_i+v_i\cdot u},\qquad v_i\in\mathbb F_3^r,\quad b_i\in\mathbb F_3.$$
Such multipliers exist by surjectivity of each character and the Chinese remainder theorem. One offset and $r$ generators suffice, taking products with exponents in $\{0,1,2\}$. This construction alone gives no short bound on the integer representatives.

For each fixed $(k,a)$ suppose the $W$ vectors $v_{i+k}-v_i$ for $a\le i<a+W$ are nonzero and distinct up to sign. Write $z_{i+k}/z_i=\omega^{y_i}$ within this lag and $x_i=b_{i+k}-b_i+(v_{i+k}-v_i)\cdot u$. The contribution to the difference of counts is
$$[x_i=y_i]-[x_i=-y_i].$$
This has mean zero and second moment $2[y_i\ne0]/3$. Two distinct $x_i$ in that sum are independent, since their linear parts are nonproportional over $\mathbb F_3$. Thus $T=2D/3$, where $D$ is the total number of unequal pair incidences in the original five-term windows. Now $E(1)=25W-3D$, proving (1). Equivalently each marginal count has variance $2W/9$ and the covariance of the two counts equals $2W/9-D_{ka}/3$, with $D_{ka}=W-L_{ka}(1)$.

Take $N=3^r$ the smallest power of three at least $\max(9,2W+1)$. Choose a generator $g$ of the multiplicative group of $\mathbb F_N$ and let $v_i$ be the coordinate vector of $g^i$ over $\mathbb F_3$. For lag $k$ the differences correspond to $(g^k-1)g^i$. The first factor is nonzero and the powers are distinct up to sign on any $W$ consecutive exponents, since $W\le(N-1)/2$. The size bound $N\ge2W+1$ is necessary for this nonproportionality condition, by counting lines. No optimality claim is made for other recovery rules.

One can choose $b$ outside the span of the coordinate columns and the all-ones vector since $r+1<M$. This avoids even constant actions on the positions. The next section gives the simultaneous cancellation claim.

## 3. Every sampled energy can be small

We use the bounded-entry matrix form of [Spencer's discrepancy theorem](https://courses.cs.washington.edu/courses/cse525/25sp/525-lecture-12.pdf) (Lecture 12, §§12.1–12.2). For $O(M)$ rows and at most $M$ columns with entries of modulus at most one, a real matrix admits a signing with all row sums $O(\sqrt M)$. Pad by zero columns and rows to a fixed aspect ratio greater than one. The same bound holds on any subset of columns. It also permits rounding a vector in $[0,1]^m$ to a zero-one vector at this error. For dyadic coordinates successively round the odd numerators up or down using the signing bound, starting with the finest denominator. The errors sum geometrically. Approximate real coordinates by dyadics and use finiteness of the rounding choices.

Consequently, if each column offers three bounded real vectors, one can pick one per column so the sum differs from the sum of their uniform means by $O(\sqrt M)$ in every row. First round the probability $1/3$ between the first vector and the average of the other two, using the differences as columns. Then round the remaining equal choices between the last two vectors. Constant factors from scaling are harmless.

Use five classes of positions modulo five. Every edge of the ten sums joins different classes. Choose the offsets $b_i$ one class at a time. At each step count only edges whose second endpoint in this **class order** is being assigned. Use a row for each choice of $u,(k,a)$, sign of the action and initial word (actual or constant). There are $O(M)$ rows. In a row count the centered agreements $[x_i=\pm y_i]-1/3$ of the newly completed edges. Each new position contributes a bounded vector depending on its three possible offsets, with average zero, since the other endpoints are fixed. The preceding rounding gives simultaneous error $O(\sqrt M)$ in this step. Summing the five steps gives
$$L_{ka}(n_u),\ L_{ka}(n_u^2)=W/3+O(\sqrt M)$$
for both words uniformly. Since $E(n)=3\sum L_{ka}(n)-5W$, the energy claim follows. For sufficiently large $M$ the constant control also excludes constant actions. For bounded $M$ use the offset outside the span in §2 and enlarge the absolute constant. The same proof allows any fixed finite collection of initial words with a corresponding change of constants.

## 4. Products of small primes

Here the parameters lie in $(X,2X]$ and we assume $M\ge X^\delta$ for fixed $\delta>0$. Fix $A>10/\delta$, $H=\lfloor(\log X)^A\rfloor$ and $0<\epsilon<1/2$. For sufficiently large $X$ there exists an affine family of $O(M^2)$ probes formed from $O_\epsilon(\log M)$ distinct primes at most $H$, with exponents in $\{0,1,2\}$, such that
$$E(1)=25W-\tfrac92 T+O(X^{10/A+o(1)}),\qquad
E(n), E(n^2)=5W+O_\epsilon(M^{1/2+\epsilon})\tag{2}$$
uniformly on the family. The error in the first formula is $o(M)$. The second holds simultaneously for the actual word and a constant control. Powers in $n^2$ may be reduced modulo three. Each nontrivial prime power used after reduction is an individual factor $p'$ or $(p')^2$ of every factorial, with distinct factors for distinct primes. Thus these actions can be implemented by actual deletions. The multipliers themselves can exceed $H$.

**Proof.** Fix a lag and a subset of $t$ distinct edges of that lag, with nonzero exponents in $\mathbb F_3$. The resulting product of edge characters $\chi_{i+k}\bar\chi_i$ is nonprincipal and identifies the signed subset. Indeed the graph is a union of paths, so the incidence columns are independent by removing leaves. There are $O_t(X^t)$ such characters supported on at most $2t$ conductor primes. Call one exceptional if the modulus of its average on primes up to $H$ exceeds $1/2$.

For each fixed $t$ there are at most $X^{5t/A+o(1)}$ exceptional characters. To see this, put $P=\pi(H)$ and $l=\lceil 5t\log X/\log H\rceil$. Use the character matrix on integers up to $H^l$ as in [Signed subsets, §4](SIGNED91.md). By the Pólya–Vinogradov estimate there, off-diagonal Gram entries are $O_t(X^{4t}\log X)$ and the diagonal is at most $H^l$. The squared operator norm is $O_t(H^l\log X)$ by row sums. The $l$-fold convolution of the prime indicator has squared norm at most $l!P^l$. Therefore the exceptional count is at most
$$O_t\left(4^l H^l(\log X)l!/P^l\right)=X^{5t/A+o(1)},$$
using $P\gg H/\log H$ and $\log l=(1+o(1))\log\log X$.

Choose an integer $h>1/\epsilon$. Sample $C_h\log M$ primes without replacement, rounding up. A nonexceptional character takes value 1 on at most $2/3$ of the pool, by taking the real part of its average. The chance that it takes value 1 on every sampled prime is at most $(2/3)^{\lceil C_h\log M\rceil}$. A union bound over all four lags and $1\le t\le2h$, at most $O_h(M^{2h})$ characters, gives a choice detecting every nonexceptional character. Fix that pool. Write $v_i$ for the vector of cubic exponents of $\chi_i$ on it.

First average over the full space of prime exponents. A nonzero edge combination on $t$ edges can survive the average only if it is exceptional. In the expansion of the second moment in §2 this costs at most $O(X^{10/A+o(1)})$ in total, since a nontrivial surviving term uses one or two edges with bounded multiplicity. The zero combinations give the same diagonal terms as before. This argument also works with any fixed affine offset on the exponent space.

For a complex lag sum of length $W$ with arbitrary fixed unit coefficients and either sign, its $2h$-th absolute moment is $O_h(M^h)$. In the expansion a fixed combination having $t$ nonzero edge coefficients has at most $O_h(M^{h-t/2})$ representations. Each additional edge cancelling modulo three has to occur at least twice. For $t=0$ this gives $O_h(M^h)$. For $1\le t\le2h$ sum the preceding bound over the exceptional counts, using $X^{5t/A+o(1)}=o(M^{t/2})$.

Finally take a random affine map from $\mathbb F_3^r$ into the exponent space, with independent uniform offset and columns, where $3^r$ is between $C M^2$ and $3C M^2$ for a sufficiently large absolute $C$. Each nonzero frequency in the second-moment calculation has probability $3^{-r}$ of vanishing under the linear part. A union bound over $O(M^2)$ frequencies makes the probability of any new collision less than $1/2$. Each point of the map is marginally uniform. By the moment bound the probability that any of the finitely many lag types for either control at any sampled point exceeds $M^{1/2+\epsilon}$ in modulus is $O_h(M^{2-2h\epsilon})=o(1)$. Thus both properties hold for some map. This proves (2), allowing uniform sampling with multiplicity. In particular every sampled action is nonconstant for large $M$.

## 5. A fixed pair specific to these conductors

There is also a short reduction with no averaging. In the [primary convention](CANCELLATION.md), cubic reciprocity at the inert prime 2 gives
$$\chi_s(2)=\begin{cases}\omega&s\equiv1\bmod4,\\\omega^2&s\equiv3\bmod4.\end{cases}$$
Indeed $-1$ is a cube, and the cubic symbol at 2 reduces to the element itself in $\mathbb F_4^\times$. Reduce $\pi_s=(1+3s)/2+3s\omega$ modulo 2. Thus $z_i(1),z_i(2),z_i(4)$ run once through all three labels at each position. In particular the count of factorial witnesses is $M-N_0(2)-N_0(4)$, where $N_0(n)$ counts labels equal to 1 after dilation.

Split the $10W$ pair incidences into $S$ with equal parameter residues modulo 4 and $C$ with different residues. Write $U_S(n)$ for disagreements on $S$, $L_C(n)$ for agreements on $C$. Then
$$\boxed{D=U_S(2)+L_C(2)+L_C(4).}\tag{3}$$
On $S$ both labels are rotated together. On $C$ the relative rotations at 1, 2 and 4 exhaust the three possibilities, with exactly one agreement. This proves (3). For example it suffices to have $U_S(2)\ge0.61|S|$ and $L_C(2)+L_C(4)\ge0.61|C|$. These give $D\ge6.1W$ and $E(1)/W\le6.7$ irrespective of the proportions of the two kinds of pairs. These fixed-multiplier bounds are open. Averaging over primes does not guarantee them.

## 6. Reproduction and limits

The [Python driver](mixed91.py) uses the [certified factorial phases](CR_CERTIFIED.md) in primary orientation. It chooses the following explicit family for the 4,835 rows with $s>1$ and $pq<10^{25}$.
$$n=79\prod_{p'\in P}(p')^{u_{p'}},\quad
P=\{3,5,7,11,13,17,19,31,37,41,43,47,53,71,73\},\quad
u\in\mathbb F_3^{15}.$$
The primes were selected by searching for nonzero, pairwise nonproportional differences within each lag. The offset 79 was selected to keep both the factorial and the constant-control energies small. These are designed tests. No estimate for a random choice of these primes is inferred. The augmented column rank including the offset and the all-ones vector is 17. Thus no test is a constant rotation. Independently all primes up to 59 suffice for separation, while those up to 53 leave one collision in each of lags 2 and 3.

The [integer transform](mixed91.cpp) evaluates all $3^{15}=14,348,907$ pairs. For each of the ten sums it puts $\omega^{y_i\pm(b_{i+k}-b_i)}$ at the corresponding signed frequency and takes the ternary Fourier transform with positive exponent. Twice the real part is $3L-W$. All calculations use integer coordinates in $\mathbb Z[\omega]$. Intermediate coordinates after each stage are sums of at most $W$ unit contributions. Squared counts and their sums use signed 64-bit arithmetic. On this range $10N(3W)^2<2^{63}$. The driver checks the direct energies and the program checks the marginal and mixed second moments individually.

| Initial word | $E(1)$ | Range of $E(n)$ | Range of $E(n^2)$ | $T/W$ |
|---|---:|---:|---:|---:|
| Factorial | 23137 | 21406–27199 | 21574–27094 | $65092/14493$ |
| Constant | 120775 | 21430–27163 | 21430–27163 | 0 |

All shifted totals lie below $7W=33817$. For the factorial word the sum of the ten squared differences over the entire family is $311333018148$, against the required threshold $4WN=277278278868$. A second construction with $N=19683$ and $g^9=2+g+g^2+g^3$ gives the same $T/W$. Its powers are checked to visit all nonzero vectors. This smaller run represents the CRT multipliers by their character values. The large run uses the actual prime factors. Both checks use the known initial phases as input, so they check the transfer and do not supply independent evidence of asymptotic cancellation.

For (3) the observed counts are $16379$ out of $24188$ on $S$, and $7955+8212$ out of $24122$ on $C$. This gives $D=32546$. The desired step for unbounded intervals is a lower bound strictly above $6W$ with a fixed margin on this combined statistic, or equivalently above $4W$ in (1). Growth in the number of prime pairs is a separate open issue.

Run from the repository root with Python 3.10+, NumPy and C++17, with assertions enabled. [Recorded output](mixed91.log).

~~~bash
g++ -std=c++17 -O3 -march=native mixed91.cpp -o mixed91
python3 mixed91.py > check_mixed91.log
diff -u mixed91.log check_mixed91.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No claim of priority.
