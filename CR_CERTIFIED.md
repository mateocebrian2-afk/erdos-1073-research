# A finite count for Erdős #1073 via an odd character

25 December 2026 · Follow-up to [FAST_CR.md](FAST_CR.md), [Proposition C](JACOBI_FAMILY.md) and submission c7tc82.

**Result.** For positive odd $s$, set
$$p=(9s^2+1)/2,\quad q=(27s^2+1)/4,\quad m=(q-1)/3.$$
Exactly **4,836** parameters have both numbers prime and $pq<10^{25}$. Of these, **1,597** have $pq\mid (p-1)!+1$. The last is

$$s=756213,\quad p=2573361456161,\quad q=3860042184241,$$
$$pq=9933283776081306806558801,\qquad n=2573361456160.$$

The products are strictly increasing. This counts a subfamily with a specified witness. Other witnesses, even for the same pairs, are outside this count. There is no conclusion about infinitude or the exponent in Erdős's question. In particular 1,597 is not an estimate of $A(10^{25})$.

| Primality conditions and exact cut | Tested | $m!\equiv1\bmod q$ |
|---|---:|---:|
| $q$ prime, $s\le300001$ | 20,153 | 6,599 |
| $q$ prime, $q<610000000000$ | 20,196 | 6,607 |
| Both prime, $q<3300000000000$ | 4,520 | 1,487 |
| Both prime, $s\le700001$ | 4,525 | 1,489 |
| Both prime, $q<3310000000000$ | 4,526 | 1,490 |
| Both prime, $pq<10^{25}$ | 4,836 | 1,597 |

The old counts are correct at their parameter cuts. The rounded bounds in the old text do not describe precisely the same sets. The extension adds 108 successes among 311 new pairs. All counts below use exact integer comparisons. No Bateman–Horn assumption enters.

## 1. Why the test works

Since $p-1=2m$, Wilson at the two primes and $m$ even give the equivalence with $m!\equiv1\bmod q$. For $q$ prime choose a nontrivial cubic character $\chi$ with values in $\mathbb Z[\omega]$, $\omega=e^{2\pi i/3}$. Put
$$T=\sum_{a=1}^m\chi(a)=X+Y\omega.$$
If $N_i$ counts the values $\omega^i$, then $Y=N_1-N_2$ and $\chi(m!)=\omega^Y$. On this family $(m!)^3\equiv1$ and $q\equiv7\bmod 9$, so $\chi$ is injective on the three cube roots of unity modulo $q$. Hence the test is simply **$3\mid Y$**. Changing the character to its conjugate negates $Y$.

For completeness, the cube identity follows from the classical Jacobi sum $J=\sum_a\chi(a)\chi(1-a)$ of norm $q$. It is $-1\bmod 3$ in the Eisenstein integers. Indeed, expand $\omega^j$ to first order in $\omega-1$ modulo $(1-\omega)^2$. Over $a\ne0,1$ the product of the character values in the summands is one, so the linear coefficient vanishes modulo three. Now $(1+3s\sqrt{-3})/2$ has norm $q$ and the same reduction modulo three. Unique factorization and distinct residues of the six units modulo three give $J+\bar J=1$. Reduce this trace at a prime above $q$ where $\chi(a)$ becomes $a^m$. Power sums give $J\equiv0$ and $\bar J\equiv-\binom{2m}{m}$ by expanding $a^{2m}(1-a)^{2m}$. Wilson gives $(2m)!m!\equiv-1$, proving the identity.

## 2. Computing the integer without a choice of cubic Gauss sum

This uses the classical theta transformation for a primitive odd character, with the normalization in [Continuations and functional equations](https://people.reed.edu/~jerry/361/lectures/feqn.pdf) and [DLMF §25.15](https://dlmf.nist.gov/25.15). The application and integer error test here are independent of the unit coordinates, logarithms and floating-point decisions in FAST_CR.md.

Let $\psi=(\cdot/3)$ and $\xi=\chi\psi$, primitive odd of conductor $D=3q$. The special value is
$$L(0,\xi)=-D^{-1}\sum_{a=1}^D a\xi(a)=2\chi(3)T.$$
For the last equality group $a,a+q,a+2q$ for $1\le a\le q$. Their weighted sum divided by $D$ is $\chi(a)([a\equiv2\bmod3]-1/3)$. Reflection $a\mapsto q-a$ interchanges residues zero and one modulo three, and $\chi$ is even. Each of these two classes contributes $\chi(3)T$ to the sum of $\chi$.

Write $E(x)=e^{-\pi x^2}$, $F(x)=2\int_x^\infty E(t)\,dt$, $x_n=n/\sqrt D$, and form three sums over positive integers
$$A=\sum n\xi(n)E(x_n),\quad B=\sum\bar\xi(n)E(x_n)/n,\quad C=\sum\xi(n)F(x_n).$$
For $\Theta(t)=\sum n\xi(n)e^{-\pi n^2t/D}$, Poisson summation gives $\Theta(t)=\epsilon t^{-3/2}\overline{\Theta(1/t)}$ with $|\epsilon|=1$. Thus if $A\ne0$ we have $\epsilon=A/\bar A$. Split the Mellin integral $\int_0^\infty\Theta(t)t^{-1/2}\,dt=\sqrt D L(0,\xi)$ at one. This identity follows by continuing the Mellin transform from $\Re s>1$ with exponent $(s+1)/2-1$, since the theta function decays exponentially at both ends. The upper half is $\sqrt D C$ and the lower half after inversion is $\epsilon D B/\pi$. Therefore
$$T=\tfrac12\bar\chi(3)\left(C+\tfrac{\sqrt D}{\pi}\tfrac{A}{\bar A}B\right).$$
Nonvanishing of $A$ is checked in each run, never assumed uniformly. This uses $O(\sqrt q)$ terms at the specified finite precision and range. For larger conductors the error bounds and word sizes must be revisited.

## 3. Certificate of rounding

Use $Q=2^{60}$ and $N=\lfloor4\sqrt D\rfloor$. For $s=1$ the direct check is $m!=2$ and $T=1+\omega$ with $\chi(2)=\omega$. Otherwise $61\le q$, $N<q$, $D<1.17\cdot10^{13}$ and $N<14\,000\,000$.

1. **Tails.** Since $F(x)\le E(x)$ for $x\ge4$, the first omitted term and integral bounds give respectively $(N+1+D/(2\pi))e^{-16\pi}$ for $A$, $(1+\sqrt D/(8\pi))e^{-16\pi}$ for $C$ and the latter divided by $N+1$ for $B$. We allow $10^{-8},10^{-12},10^{-18}$ in that order.
2. **Table.** On $x=(j+z)/128$ with $0\le z<1$, use Taylor polynomials through degree 11 in $z$. On $|z|=64$ both functions have modulus below 5. For $E$ use $e^{\pi/4}$, and for $F$ integrate vertically from the real axis where $0<F<2$. The Cauchy tail is at most $5\cdot64^{-12}/(1-1/64)<1/Q$. At $j/128$ the generator encloses $\pi$ by Machin's formula and the Gaussian and its integral by 260 terms of the exponential series with alternating tail. The recurrences from $E'=-2\pi xE$ and $F'=-2E$ give coefficient intervals. All endpoints are rounded outwards at scale $10^{95}$ and each stored coefficient is checked within $1/Q$.
3. **Evaluation.** The argument is $\lfloor n\lfloor2^{88}/\sqrt D\rfloor/2^{28}\rfloor/Q$, within $2/Q$ of $x_n$. Both real derivatives have magnitude at most two. Sum the argument error, the tail, 12 coefficient errors and 11 Horner truncations. As $|z|\le1$, the error of either weight is below $40/Q$. A division by $n$ adds at most $1/Q$. The table checks an absolute coefficient sum $\le2Q$ in scaled units, so all Horner intermediates fit signed 64 bits. The largest sum is bounded by $2QN(N+1)$ even after taking differences, within signed 128 bits. The modular products use Montgomery reduction with modulus below $2^{42}$ and 128-bit intermediates.
4. **Propagation.** With hats for approximations after rescaling, absolute errors are bounded by
$$d_A=40N(N+1)/(2Q)+10^{-8},\quad d_B=41N/Q+10^{-18},\quad d_C=40N/Q+10^{-12}.$$
Check $|\hat A|>d_A$. From $A=\epsilon\bar A$ we obtain $|\epsilon-\hat A/\overline{\hat A}|\le2d_A/|\hat A|$. Approximate $\sqrt D/\pi$ by $k$ using a square root floored at scale $Q$ and $\pi$ truncated to 18 decimals. The error is below $h=10^{-12}$ since $\sqrt D<3.43\cdot10^6$. A bound on $|T-\hat T|$ is
$$d=\tfrac12\left(d_C+(k+h)d_B+(2kd_A/|\hat A|+h)|\hat B|\right).$$
The verifier enlarges this using integer square root bounds, then takes a tentative lattice point $P$ by rounding both rational coordinates. It checks $d<1$ and $|\hat T-P|^2<(1-d)^2$ in rational arithmetic. Thus $|T-P|<1$ and $P=T$, since a nonzero Eisenstein integer has norm at least one. No decision uses floating point.

## 4. Reproduction

The prime sieve crosses out both roots of each polynomial modulo every relevant prime $\ell\ge5$, except at a value equal to $\ell$ itself. Neither polynomial takes even values or multiples of three on odd inputs. The cutoff is exact by monotonicity and evaluation at 757479 and 757481. In the table, the first prime with nontrivial cubic character is assigned $\omega$ (for the trivial small range use the convention above). The file contains the union of the two scans, one row per $s$. Both $X,Y$ are included so that the test can be checked without storing an enormous factorial.

Run from the repository root with GNU C++17, OpenMP, Python 3.10+ and SymPy, keeping assertions enabled.

```bash
set -eo pipefail
python3 cr_weights.py weights > weights.in
python3 cr_weights.py scan 757479 > primes.in
g++ -std=c++17 -O3 -march=native -funroll-loops -fopenmp cr_sums.cpp -o cr_sums
awk '$1>1 && $1<=401 {print $1}' primes.in | python3 cr_weights.py jobs | ./cr_sums weights.in > small.log
python3 cr_verify.py small.log
awk '$1>1 && ($2 || 27*$1*$1+1<2440000000000) {print $1}' primes.in | python3 cr_weights.py jobs | ./cr_sums weights.in > full.log
python3 cr_verify.py full.log
git diff --exit-code -- cr_certified.tsv
```

The full run recovered 22,787 character sums. The largest certified upper bound on the error was below 0.01204, at $s=694435$. Including the direct case $q=7$ gives 22,788 distinct parameters. The (CR) decisions agree throughout the original 22,436 rows. Of the 43 primes needed to complete the first decimal cutoff, two had appeared in the old pairs file. The union counts each once.

The small run computes both the full character sum and the modular factorial directly in 54 cases. The full run checks equality of the old and new decisions on their common domain, as well as equality of the parameter sets at the old bounds. The table is a computational result subject to review of the code and proof. [UNIT_INDEX.md](UNIT_INDEX.md) separately settles the unit index question. Neither result assumes a distribution law.

Developed with OpenAI GPT-6 (Codex). No independent human verification is claimed.
