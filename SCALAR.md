# Exact scalar hits in two branches and a weighted criterion on factorial gaps

Erdős #1073 · 25 December 2026 · Partial results for independent review

The [two-index sieve](ROUGH_BRANCHES.md) counts primes passing a union of necessary cubic tests. Here we reverse the order. The finite calculation starts with the scalar congruence, then checks the cubic branch and the sign. A separate analytic criterion starts with exact divisibility and does not assume any estimate from the two-index sieve. The polynomial lower bound at unbounded scales is open.

## 1. A finite lower bound on every interval in the scan

Take primes $q\equiv4,7\pmod9$ and $p\equiv3\pmod4$ with $(2q+1)/3<p<q$. For $X<q\le 2X$ count distinct products $pq$ with $pq\mid n!+1$ at $n=p-1$ (W), $n=(p-1)/2$ (B), or either (union). Write their counts as $N_W(X),N_B(X),N(X)$.

**Finite theorem.** For every real $2^{14}\le X\le 2^{22}$,
$$
N_W(X)\ge\frac{X}{15(\log_2 X)^2},\qquad
N_B(X)\ge\frac{X}{30(\log_2 X)^2},\qquad
N(X)\ge\frac{X}{8(\log_2 X)^2}. \tag{1}
$$
In particular $A(4X^2)\ge N(X)$ on that range since $p<q\le 2X$. The bounds in (1) were chosen after examining finite data. They are statements about these two restricted witnesses. No extrapolation or claim of new entries in earlier global enumerations is intended.

Put $d=q-p$ and $h=(p-1)/2$. Wilson gives $(p-1)!\,d!\equiv-1\bmod q$ because $d$ is even. The two scalar tests from §5 of [Rough branches](ROUGH_BRANCHES.md) are therefore exactly
$$
(d!)^3=1\bmod q\qquad\text{and}\qquad (h!)^3=-1\bmod q.
$$
For W retain $d!\equiv1\bmod q$. For B retain $h!\equiv-1\bmod q$ and $h!\equiv-1\bmod p$. The latter factorial is a sign since $p\equiv3\bmod4$. These direct tests also avoid any dependency on the sign convention for cubic characters.

For $1000\le q\le 2^{23}$ the scan gives the following counts. Scalar hits are recorded before checking which cube root occurs.

| Branch | Scalar hits | Exact at $q$ | Exact at both |
|---|---:|---:|---:|
| W | 6,341 | 2,145 | 2,145 |
| B | 6,338 | 2,145 | 1,082 |

The successful sets are disjoint here, for 3,227 distinct products. Each has been checked at both primes by direct modular factorials. The largest is $8276143\cdot8373217=69297941262031$ at the half index. The earlier scan up to 20,000 is included. These scalar counts use the opposite order of tests from the cubic-character candidate counts in the earlier note.

To certify the interval bounds, a pair contributes for integer $x$ from $\lceil q/2\rceil$ through $q-1$. Sweep the changes at $\lceil q/2\rceil$ and $q$, splitting also at powers of two. On each constant segment ending at $b$, use the lower ratio
$$
\frac{N(b)\lfloor\log_2 b\rfloor^2}{b+1}.
$$
For real $X$ with $\lfloor X\rfloor$ on that segment all pairs at $\lfloor X\rfloor$ still count. The same procedure applies separately to W and B. The [log](scalar_check.log) gives the minima as rational numbers. The proof of the lower bounds only needs the listed successes and their direct verification.

## 2. A gap sequence defined without input primality tests

Let $Y$ be large. Form the multiset $\mathcal G(Y)$ of integers $u=q-d$ indexed by **integer** pairs $(q,d)$ with
$$
Y/2<q\le Y,\quad q\equiv4,7\pmod9,\quad
d>0\text{ even},\quad 3d+1<q\le d^2,\quad
q-d\equiv3\pmod4,\qquad q\mid d!-1.
$$
Here $q$ is automatically prime. A composite $q$ has a prime factor at most $\sqrt q\le d$, which cannot divide $d!-1$. The cut $3d+1<q$ is precisely $u>(2q+1)/3$. If $u$ is prime then $u=p$ and the W test is exact. Different pairs give different products when $u$ is prime, since the larger prime recovers $q$. The lower cut on $d$ discards short gaps, which is harmless for a sufficient condition.

Retain only $u$ with Möbius value $\mu(u)=-1$, obtaining $\mathcal B$ of size $T$. Multiplicities are always retained. This step keeps every prime and also squarefree products of 3, 5, 7 or more distinct primes with an odd number of factors. It imposes a genuine parity condition. We have no theorem giving the distribution of this subsequence.

Put
$$
D=Y^{11/20},\quad z=D^{1/4},\quad y=D^{9/10},\quad
\lambda=3-\frac{\log Y}{\log y}=97/99.
$$
Write $P^-(u)$ for the least prime factor. Define the weight
$$
w(u)=[P^-(u)\ge z]\left(1-\frac{1}{\lambda}
\sum_{\substack{z\le l<y,\ l\mid u\\l\ \mathrm{prime}}}
\left(1-\frac{\log l}{\log y}\right)\right).
$$
For large $Y$ a prime $u$ has weight 1. A composite in $\mathcal B$ with no small prime divisor has at least three distinct prime factors. Summing the parenthetical terms over **all** its prime factors gives at least $3-\log Y/\log y$. Omitting nonpositive terms only increases that sum. Thus every composite has weight at most zero and
$$
\boxed{N_W(Y/2)\ \ge\ \sum_{u\in\mathcal B} w(u).} \tag{2}
$$
For $Y=2^{20}$ the direct gap scan gives 1,007 entries, 441 with $\mu=-1$, 281 after removing factors below $z$, and a weighted lower bound of 160 after rounding up. There are 173 prime entries. The sign filter and exact gap condition already contain difficult arithmetic. The weight does not supply their abundance.

## 3. A sufficient distribution estimate for the exact sequence

For odd squarefree $t$ put
$$
g(t)=\prod_{l\mid t}\frac1{l+1},\quad
r_t=\#\{u\in\mathcal B:t\mid u\}-Tg(t),\quad
R=\sum_{t\le D,\ t\ \mathrm{odd\ squarefree}} |r_t|,\quad
V(v)=\prod_{2<l<v,\ l\ \mathrm{prime}}(1-g(l)).
$$
The product for $g$ runs over prime factors. This is the comparison density for divisibility among odd squarefree integers. The definition of $r_t$ makes no distribution assumption.

**Proposition.** Unconditionally,
$$
N_W(Y/2)\ge (K+o(1))T V(z)-\frac{99}{97}R,\quad
K=\frac{e^\gamma}{2}\left(\log3-\frac{99}{97}
\left(\log(18/5)+\frac19\log(2/15)\right)\right)>0.0175. \tag{3}
$$
Hence if for some $\delta>0$ and arbitrarily large $Y$ we have **both** $T\ge Y^\delta$ and $R\le0.01 T V(z)$, then
$$
A(Y^2)\ge N_W(Y/2)\gg Y^\delta/\log Y.
$$
This would give a negative answer to #1073. Neither estimate has been proved. For comparison the measured $R/(T V(z))$ at $Y=2^{20}$ is about 2.009, far above 0.01. Here (2) is useful while (3) is numerically vacuous. The absolute-error condition is sufficient only.

**Proof.** Use the [linear sieve, Theorem LS and the functions in §7 of Kevin Ford's notes](https://ford126.web.illinois.edu/Sieve_methods_notes_part6.pdf). The local dimension condition follows from $1/(1-g(l))=1+1/l$ and Mertens' product formula. In particular $V(v)\asymp1/\log v$. The lower estimate at level $D$ with cutoff $z$ has main term $TV(z)(f(4)+o(1))$ with $f(4)=e^\gamma\log3/2$. Its error in absolute value is bounded by the sum of $|r_t|$ over odd squarefree $t\le D$ supported on primes below $z$.

For a prime $z\le l<y$ in the subtraction, apply the upper estimate to the multiples of $l$ with level $D/l$ and cutoff $z_l=\min(z,D/l)$. A smaller cutoff majorizes the count. The main term is
$$
Tg(l)V(z_l)\big(F(\log(D/l)/\log z_l)+o(1)\big).
$$
The error uses $|r_{lt}|$ for $t\le D/l$ supported below $z_l$, by multiplicativity. Since $l\ge z$, each such index has exactly one prime factor at least $z$. Therefore none is repeated across $l$ or shared with the lower estimate. All coefficients are at most $1/\lambda$. This gives the stated total error.

Write $v=\log l/\log D$. The sieve parameter lies in $[1,3]$ where $F(s)=2e^\gamma/s$. Since $D/l\ge D^{1/10}$, Mertens' formula gives uniformly
$$
\frac{V(z_l)}{V(z)}F\left(\frac{\log(D/l)}{\log z_l}\right)
=\frac{e^\gamma}{2(1-v)}+o(1).
$$
Partial summation over primes, using $g(l)=1/l+O(1/l^2)$, gives the subtracted integral
$$
\int_{1/4}^{9/10}\frac{1-10v/9}{v(1-v)}\,dv
=\log(18/5)+\tfrac19\log(2/15).
$$
Combining with (2) gives (3). The comparison with $0.01$ leaves a positive margin since $K=0.0175984\ldots$.

## 4. Reproduction

The [main scan](scalar_scan.cpp) loops over prime $q$ and multiplies successive pairs of integers up to the half index. The two factors are reduced together **before** multiplication by the running residue. This matters because a three-factor product can exceed 64 bits. For $q\le2^{24}$ the inputs to each reduction are below $2^{48}$. Multiplication by $\lfloor 2^{64}/q\rfloor$ followed by a 64-bit right shift underestimates the quotient by at most one. A single subtraction suffices. The two nonidentity cube roots are ordered by least positive representative. Column `root` encodes $-(p-1)!$ or $-h!$ as 0 for 1, 1 for the smaller root and 2 for the larger. Column `sign` records the test at $p$.

The [separate verifier](scalar_verify.cpp) checks primality by trial division and computes the factorial for each of the 12,679 scalar hits directly by ordinary modular division at both primes. The [gap scan](wilson_gap.cpp) uses ordinary division with a smaller bound. The [summary script](scalar_check.py) checks the W overlap, performs the interval sweep and computes the weighted bound. It encloses the weights conservatively by subtracting $10^{-30}$ before flooring to millionths at 50 decimal digits. The logarithm inputs are at most $2^{20}$, denominators are above 1 and there are fewer than 21 factors, so the rounding allowance exceeds the accumulated error.

Run from the repository root with GNU C++, OpenMP and Python 3.11+, assertions enabled. The [hits](scalar_hits.tsv) and [gaps](gap.txt) allow skipping the two scans. The full calculation is intended for a 64-bit platform with unsigned 128-bit multiplication.

~~~bash
g++ -O3 -std=c++17 -fopenmp scalar_scan.cpp -o scalar_scan
g++ -O3 -std=c++17 -fopenmp scalar_verify.cpp -o scalar_verify
g++ -O3 -std=c++17 wilson_gap.cpp -o wilson_gap
./scalar_scan 8388608 > scalar_hits.tsv
./wilson_gap > gap.txt
./scalar_verify < scalar_hits.tsv
python3 scalar_check.py > check.log
diff -u scalar_check.log check.log
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No priority claim.
