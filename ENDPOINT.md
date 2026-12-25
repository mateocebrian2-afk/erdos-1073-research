# Four unshifted correlations, a finite bound and a limitation of moment congruences

25 December 2026 · Erdős #1073 · Partial results for review

For odd $s>1$ let $p=(9s^2+1)/2$ and $q=(27s^2+1)/4$ both be prime. Order the parameters by increasing $s$, with $m=(q-1)/3$ and $\omega=e^{2\pi i/3}$. Use the [primary orientation](CANCELLATION.md) throughout. The residue $-(1+3s)/(6s)\bmod q$ corresponds to $\omega$ in the definition by $a^m$. Conjugating individual characters could change the correlations.

**Finite theorem.** For every real $2133/2\le X<757481/2$, the block of parameters in $(X,2X]$ has $M\ge25$ terms. Its unshifted mean energy is at most $179/26<7$. In the entire certified list with $pq<10^{25}$, every consecutive block of at least 114 terms has mean at most $272/39<7$. Both bounds are attained. The length threshold is best possible on this list.

**Scope.** These bounds use [the certified table](CR_CERTIFIED.md). Sections 1, 3 and 4 are general statements independent of the scan. Section 3 gives an obstruction for a specified set of algebraic and multiplicative constraints. Section 4 exhibits an additional identity for the actual characters. A fixed gap below 7 on arbitrarily large dyadic intervals remains open.

## 1. Mixed norms at the exact endpoint

In $R=\mathbb Z[\omega]$ write $N(x+y\omega)=x^2-xy+y^2$ and $\lambda=1-\omega$. At position $i$ let
$$T_i=\sum_{a=1}^{m_i}\chi_i(a)=U_i+Y_i\omega,\qquad z_i=\omega^{Y_i}=\chi_i(m_i!).$$
Use the unit exponent $\gamma_i$ and class numbers $h_i^+=N\gamma_i,\ h_i^-=NT_i$ from [the unit calculation](UNIT_DISTRIBUTION.md). Since $U_i+Y_i\equiv m_i\equiv2\bmod3$, we have
$$\gamma_i\equiv T_i\equiv-\overline{z_i}\pmod{3R}.$$
For either choice $A_i=T_i$ or $\gamma_i$, even independently at each index, define
$$d_{ij}=[N(A_i-A_j)]_9,\qquad [x]_9\in\{0,\ldots,8\}.$$
Then
$$\boxed{d_{ij}=3[\,z_i\ne z_j\,],\qquad 2\Re(z_j\bar z_i)=2-d_{ij}.} \tag{1}$$
Indeed $3R=\lambda^2 R$. Equal labels give a difference in $3R$. Otherwise the difference is $\lambda u$ with $u$ nonzero modulo $\lambda$, hence $Nu\equiv1\bmod3$. This also explains why the higher terms of the modulo 27 unit formula disappear here. Equivalently, using units, the residue is
$$[h_i^++h_j^+-\operatorname{Tr}(\gamma_j\bar\gamma_i)]_9.$$
The mixed trace is essential to this expression. The two individual norms do not supply it.

Write $C_k=\sum_{i=1}^{M-k}z_{i+k}\bar z_i$ and $E=\sum_{r=1}^{M-4}|\sum_{j=0}^4z_{r+j}|^2$. For the four lags we obtain
$$2\Re C_k=2(M-k)-\sum_{i=1}^{M-k}d_{i,i+k},\qquad
E=25(M-4)-\sum_{r=1}^{M-4}\ \sum_{r\le i<j\le r+4} d_{ij}. \tag{2}$$
Thus the average fraction of unequal pairs within five-term windows must exceed $3/5$ for mean energy below 7. Formula (2) retains the exact end weights.

## 2. Finite proof and sharpness checks

The [script](endpoint.py) uses the 4,835 rows with $s>1$ and both primes in [cr_certified.tsv](cr_certified.tsv), in the range $pq<10^{25}$. It converts every $T_i$ to the primary orientation before taking norms. The four $2\Re C_k$ on the whole sample are $-247,-93,70,101$. As a cross-check, the older numerical unit coordinates agree on all 4,328 overlapping rows and reproduce all available differences at each lag. The finite proof uses only the certified $T_i$.

For $t=\lfloor2X\rfloor$ the left and right cutoffs are $\lfloor t/2\rfloor$ and $t$, respectively, with the left endpoint excluded. The next possible odd parameter beyond the certified range is 757481. Iterating $2133\le t\le757480$ gives 7,466 distinct blocks. The last earlier failure for $M\ge5$ is $t=2132$, with $M=29$ and $E=178>7\cdot25$. The first block at $t=2133$ has endpoints 1067 and 2133 and attains $179/26$.

For each lower cutoff on $M$, the columns below give separate maxima over this dyadic range. Here $c_k=\Re C_k/(M-k)$ and $W=(4\Re C_1+3\Re C_2+2\Re C_3+\Re C_4)/(10M)$. The bound for $W$ is evaluated jointly on each block before maximizing.

| Minimum $M$ | Blocks | $c_1$ | $c_2$ | $c_3$ | $c_4$ | $W$ | $E/(M-4)$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 25 | 7466 | 11/92 | 13/58 | 13/100 | 7/52 | 13/155 | 179/26 |
| 31 | 7426 | 11/92 | 13/58 | 13/100 | 9/68 | 13/155 | 25/4 |
| 100 | 7197 | 11/92 | 25/214 | 17/224 | 9/68 | 233/4620 | 447/76 |
| 500 | 5644 | −1/1244 | 5/416 | 10/169 | 64/607 | 177/12340 | 3239/614 |

In particular $W\le 13/155=1/10-1/62$. The exact energy was checked separately because the boundary terms in [the lag criterion](CANCELLATION.md) matter on short blocks.

For **all consecutive blocks**, let $P_j$ be the sum of the first $j$ five-term energies with $P_0=0$. Given a proposed bound $b/d$ and a minimum number $L$ of parameters, form $F_j=dP_j-bj$. A linear scan verifies
$$F_j\le\min_{0\le i\le j-(L-4)} F_i\qquad(j\ge L-4).$$
This covers every allowed starting position. A block with $j-i$ windows has $j-i+4$ parameters. Exact witnesses in the [log](endpoint.log) show that each displayed maximum is sharp.

| Minimum $L$ | Maximum mean | First and last $s$ attaining it | Energy / windows |
|---:|---:|---:|---:|
| 114 | 272/39 | 293367 to 313183 | 816/117 |
| 200 | 247/40 | 29747 to 51623 | 1235/200 |
| 500 | 1055/193 | 29747 to 101425 | 3165/579 |
| 1000 | 1869/358 | 29747 to 170277 | 5607/1074 |

The 113 terms from 293367 to 311495 give $763/109=7$. For $L=200$ the [counting inequality](CANCELLATION.md) in particular guarantees at least $\lceil 11(M-4)/400\rceil$ occurrences of **each** label in any such block. Only label 1 gives the specified factorial witness.

## 3. What adding the unit congruence to the shifted estimates still permits

The following construction concerns a relaxation of the arithmetic problem. Retain complete multiplicativity on positive integers, local values, endpoint ratios, the three moment residues and the unit formula up to a common rotation, and the original norm residues. We do **not** require periodicity modulo $q$ of the modified function, realization of the modified exponent by cyclotomic units, or equality of the exact relative class number to the norm of the modified sum. This distinction is necessary.

**Lemma.** For any fixed $D=3^n$ with $n\ge3$, sufficiently large $q$ in the family and $\alpha\in\{1,\omega,\omega^2\}$ there is a completely multiplicative $f$, obtained from $\chi$ by changing values at at most $6(D-1)$ primes, with
$$f(a)=\chi(a)\quad(1\le a\le9m/32\ \text{or}\ 7m/8\le a\le9m/8),$$
$$\sum_{a\le m}a^j f(a)\equiv\alpha\sum_{a\le m}a^j\chi(a)\pmod{DR}\qquad(j=0,1,2). \tag{3}$$
The value at $q$ stays zero. All other prime values remain cube roots of unity.

**Proof.** Use primes $r$ in three groups, with the indicated residues modulo $D$.

1. $9m/16<r<7m/8$, residue $1$.
2. $9m/16<r<7m/8$, residue $-1$.
3. $9m/32<r<7m/24$, residue $1$.

By the [prime number theorem in fixed progressions](https://www.math.tau.ac.il/~rudnick/courses/sieves2015/fixed%20progressions.pdf) each group contains at least $2(D-1)$ primes with a common original character value within that group, by pigeonholing. No product of two selected primes, even with repetition, is at most $9m/8$ for large $m$. In groups 1 and 2 only the prime itself contributes up to $9m/8$. In group 3 only $r,2r,3r$ do. All these entries lie strictly between $9m/32$ and $7m/8$.

Changing the value at $r$ by an additive increment $\delta$ changes the three moments by $\delta$ times the column with entries
$$B_j(r)=\sum_{b\le m/r}(br)^j\chi(b),\qquad j=0,1,2.$$
Modulo $DR$ these columns are constant in each group. Modulo $\lambda$ they form the matrix
$$\begin{pmatrix}1&1&0\\1&-1&0\\1&1&2\end{pmatrix}.$$
Indeed $1+2+3$ vanishes and $1+4+9$ is 2 in $\mathbb F_3$. The determinant is nonzero there, so the matrix is invertible over $R/DR$. The required moment changes are multiples of $\alpha-1$, hence the three required aggregate increments lie in $\lambda R/DR$.

For an original prime value $u$, the two available increments $u(\omega-1)$ and $u(\omega^2-1)$ span $\lambda R$ over $\mathbb Z$, since their ratio in the second-to-first order is $1+\omega$. Reduce both coefficients modulo $D$ to $0,\ldots,D-1$ and use distinct primes of the common colour. This achieves the required increments and proves (3).

**Application to the two earlier notes.** Write $T_f,V_f,W_{2,f}$ for the three quantities in the [unit formula](UNIT_DISTRIBUTION.md) with $f$ in place of $\chi$. All three rotate by $\alpha$ modulo $D$ since $V=mT-\sum a\chi(a)$. With $c=\chi(3)=f(3)$ and $e=[c=1]$ unchanged, the formal exponent $\gamma^*=\alpha\gamma$ satisfies
$$\gamma^*\equiv T_f-3V_f+9(W_{2,f}+(1-c)V_f+eT_f)\pmod{27R}.$$
We have $N\gamma^*=h^+$ exactly and $NT_f\equiv h^-\bmod D$. In particular both mod-27 norm tests and the mixed term $\operatorname{Tr}(\bar T V)$ modulo 27 are preserved. Yet $T_f\equiv-\alpha\bar z\bmod3R$ implies $f(m!)=\bar\alpha z$ by counting the three values of $f$. Every factorial phase with $|h|\le m/8$ rotates by this same multiplier, as all intervening factors are unchanged.

Taking $D=27$ costs at most 156 changed primes per parameter. We can make every central phase equal to $\omega$ independently. In this relaxed system the mean energy is then 25 and all four real correlations are maximal, while the [averaged estimates](CANCELLATION.md) still hold by their weight uniformity. This rules out deducing the desired inequality solely from the retained data. It gives no counterexample for actual Dirichlet characters.

## 4. An exact identity that breaks this freedom

For the true character take $K=\lfloor\sqrt q\rfloor$ and $H_*=\lfloor(2K+1)/3\rfloor$. Define $D_0=1$, $D_j=\chi((m+j)!)/\chi(m!)$ and
$$r_j=D_j/D_{j-1}=\chi(3j-1)/\chi(3).$$
The following construction uses only $q$ and $r_1,\ldots,r_{H_*}$ to express the central phase as a monomial in these ratios with integer exponents.

First $c=\chi(3)=r_3^{-1}$ and $b=\chi(2)=cr_1$ since 8 is a cube and $H_*\ge3$. For $1\le t\le K$ write $t=3^v u$ with $3\nmid u$. Take $\epsilon=1$ for $u\equiv1\bmod3$ and zero otherwise. Then
$$L(t)=c^{v+1}b^{-\epsilon} r_{(2^\epsilon u+1)/3}=\chi(t).$$
For each $1\le a\le m$ take the least $1\le d_a\le K$ with $t_a=|d_a a|_q\le K$, where the bars mean distance to the nearest multiple of $q$. Such a choice exists because the $K+1$ points $0,a,\ldots,Ka$ on a circle of circumference $q$ have a gap at most $q/(K+1)<K+1$. They are distinct, so $t_a\ge1$. Periodicity and evenness now give
$$\boxed{z=\prod_{a=1}^m L(t_a)/L(d_a).} \tag{4}$$
The same expression recovers the conjugate of the corresponding unit residue with a minus sign modulo $3R$. Thus the rotations of §3 violate a specific relation satisfied by the actual sequence. For each lag the ratio of the two monomials in (4) gives the summand of $C_k$. The exponents depend on the conductor. The earlier theorem bounds averages over $O(\log X)$ offsets, whereas this representation uses offsets up to order $X$ and multiplies their ratios. It supplies no estimate of the required joint monomials. The cutoff here is sufficient for the identity, with no assertion of minimality.

## 5. Reproduction

Run in the repository root with Python 3.10+ and assertions enabled.

~~~bash
python3 endpoint.py > check_endpoint.log
diff -u endpoint.log check_endpoint.log
python3 endpoint_transfer.py > check_transfer.log
diff -u endpoint_transfer.log check_transfer.log
~~~

[The second script](endpoint_transfer.py) checks (4) on all 14 rows with $7<q<30000$ and constructs both nonidentity rotations at $s=1635$, $q=18044269$. In [the example](endpoint_transfer.log), 33 and 55 changed primes suffice. The original exponent of $\omega$ in the phase is 1. It becomes 0 or 2 with unchanged norm residues 1 and 16 modulo 27 for the relative sum and the formal unit, respectively.

Developed with OpenAI GPT-6 (Codex). This is a partial result pending external review, with no claim of priority.
