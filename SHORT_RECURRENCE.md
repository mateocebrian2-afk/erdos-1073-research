# Short prime gaps and two consecutive factorials

Erdős #1073 · 25 December 2026 · Partial results for review

Write $B(x)$ for the number of distinct semiprimes below $x$ dividing some $n!+1$, including squares. [The reduction to semiprimes](THREE_FACTORS.md) makes any positive power lower bound along an unbounded sequence sufficient for a negative answer.

For **every real** $2^{42}\le x\le2^{58}$ we certify at least $x^{1/12}$ admissible products $pq$ in $(x/4-4(x/4)^{3/4},x)$ with $0<q-p\le4\sqrt q$. The content is the moving interval and gap restriction. A cumulative bound of this size alone would already follow from [earlier counts](PRIOR_WORK.md). For unbounded scales we prove a cancellation estimate for a short rectangle of frequencies from the factorial recurrence, with one common multiplier for all primes. It permits a negative term as large as the main term. The strict lower margin needed for #1073 remains open.

## 1. Two ranges of gaps

Take primes $X<q\le2X$ and $p=q-d$, where $d$ is positive and even. Write $j_q=\lfloor\log_2 q\rfloor$. Consider

* the short range $\sqrt q/j_q^2\le d<\sqrt q$,
* the wider range $0<d\le4\sqrt q$.

Wilson gives $(p-1)!d!\equiv-1\pmod q$. Thus if $d!\equiv1\pmod q$, then $pq\mid(p-1)!+1$. Every pair gives a different product by unique factorization. The earlier [sieve](SIGNED_GAP.md) required $q\le d^2$ to infer primality from divisibility. Here both primes are tested directly.

Let $P(X)$ and $P_4(X)$ count the hits in the two ranges. For **every real** $2^{20}\le X\le2^{28}$ the [certificate](short_hits.txt) gives
$$
 P(X)\ge\max\left((4X^2)^{1/20},\frac{23\sqrt X}{20(\log_2 X)^2}\right),\qquad
 P_4(X)\ge\max\left((4X^2)^{1/12},\frac{4\sqrt X}{(\log_2 X)^2}\right). \tag{1}
$$
In particular all these wider products lie strictly between $X^2-4X^{3/2}$ and $4X^2$, by monotonicity of $t^2-4t^{3/2}$ here. Taking $x=4X^2$ proves the finite bound even in this restricted interval of products. The constants and endpoints were chosen after the scan.

The [integer checker](short_check.py) verifies both primes by trial division, the gap bound and every factorial by single-step modular multiplication. It verifies 621 distinct products, of which 482 exceed $10^{14}$. Among the 172 gaps below $\sqrt q$, 171 satisfy the lower cutoff too. The largest product in the short range is
$$
 512494973\cdot512514857=262661287800313861,\qquad d=19884.
$$
This is a lower certificate, with no requirement that the list be complete. It gives no new claim of priority for individual products.

**Continuous sweep.** Put $t=2X$. Each listed pair contributes on $[q,2q)$. Split at these endpoints and powers of two. On $[a,b)$ let $n$ be the count at $a$ and $j=\lfloor\log_2(a/2)\rfloor$. Check $n^m\ge b^2$ and $2n^2j^4\ge c^2 b$ for $(m,c)=(20,23/20)$ or $(12,4)$ respectively. Test the final point with $a=b$. See the [exact minima](short_check.log).

## 2. A frequency rectangle on the actual prime pairs

From now on use only the short range, without an upper bound on $X$. Set $D=\sqrt X$, $L=\log X$ with natural logarithm. Let $n_q$ count the eligible prime inputs at $q$, before testing the factorial. Write $P_q$ for the hits and
$$
 U=\sum_q n_q/q,\qquad P=P(X)=\sum_q P_q.
$$
We have $D/L^2\ll U\ll D$. For the lower bound partition $(X,2X]$ into $O(X/D)$ intervals of length at most $D/2$. By the prime number theorem and Cauchy–Schwarz the number of unordered pairs of different primes within intervals is $\gg XD/L^2$. At most $O(D/L^2)$ partners per larger prime fail the lower gap cutoff, hence $O(XD/L^3)$ pairs are lost. The upper bound follows by counting integers.

For each eligible $d$ put $r=d+1$, $x_d=d!-1$ and
$$
 y_d=(d+1)!-(d+1)=r x_d.
$$
The equality holds over the integers. In particular this captures both consecutive factorials with the same target. Put $\lambda=D^{-1/64}$ and choose
$$
 H_d=\lfloor r\lambda/8\rfloor,\qquad K_d=\lfloor q\lambda/(8r)\rfloor.
$$
Both grow uniformly. Use the high-frequency intervals of consecutive integers
$$
 I_d=(\lfloor r/4\rfloor,\lfloor r/4\rfloor+H_d],\qquad
 J_d=(\lfloor q/(4r)\rfloor,\lfloor q/(4r)\rfloor+K_d].
$$
The frequencies $h+rk$ for $h\in I_d,k\in J_d$ are distinct and in $(0,q)$ for large $X$, since $H_d<r$ and $h+rk\le 3(r+q)/8$. There are $H_dK_d\asymp qD^{-1/32}$ of them per input. Define $e_q(t)=\exp(2\pi i t/q)$ and
$$
 S(b)=\sum_{q,d}\frac{1}{H_d K_d}
 \sum_{h\in I_d,\ k\in J_d}e_q\big(b(hx_d+ky_d)\big).
$$
The factor $b$ acts on the frequencies. The factorial target stays fixed at 1.

**Theorem.** For all but $O(X^2 D^{-1/32+o(1)})$ integers $1\le b\le 4X^2$ coprime to every prime $q\in(X,2X]$,
$$
 S(b)=P-\sum_q\frac{n_q-P_q}{q-1}+O(D^{63/64})
     =P-U+O\left(D^{63/64}+(P+U)/X\right). \tag{2}
$$
In particular (2) holds for a proportion tending to one of the **primes** $2X<b\le4X^2$. One multiplier works for the whole sum. The conclusion also holds for all but the stated number in any preselected subset of the permitted integers, with the same absolute exceptional count.

**What would suffice.** If for some fixed $\epsilon>0$ and unbounded $X$ a positive fraction of those prime multipliers satisfy $\Re S(b)\ge-(1-\epsilon)U$, then $P\ge(\epsilon-o(1))U$ and $B(4X^2)\gg\sqrt X/\log^2 X$ on that sequence. Conversely if $P=o(U)$ the real part reaches $-U+o(U)$ for almost all those primes. The theorem does not prove a margin, or give the estimate (2) specifically at $b=1$. The per-modulus bound (5) below does include $b=1$.

Even a shrinking improvement would suffice. Suppose that for arbitrarily large $X$, at least $X^2D^{-1/40}$ permitted integers $b$ satisfy
$$
 \Re S(b)\ge -U+D^{99/100}.
$$
Their count exceeds the exceptional bound in (2). For any one of them outside the exceptional set we have $P(1+O(1/X))\ge D^{99/100}-O(D^{63/64}+U/X)$, so $B(4X^2)\gg X^{99/200}$ along that sequence. Establishing this inequality on enough multipliers is an open sufficient condition.

## 3. A recurrence estimate uniform in the multiplier

Fix one prime $q$ and denote by $Z_q(b)$ its contribution to $S(b)$ from inputs with $x_d\ne0\bmod q$. For $b\not\equiv0\bmod q$ we claim
$$
 \sup_{b\ne0\bmod q}|Z_q(b)|\ll D^{29/32+o(1)},\qquad
 \frac1q\sum_{b\ne0\bmod q}|Z_q(b)|\ll D^{1+1/32+o(1)}/q, \tag{3}
$$
where finite-field sums run over residues.

Write $s_d,t_d$ for centered residues of $bx_d,by_d$. Split inputs into dyadic boxes with $U_1,V_1$ the least powers of two above or equal to $\max(1,r|s_d|/q)$ and $\max(1,|t_d|/r)$ respectively. There are $O(L^2)$ boxes. By two geometric series the absolute normalized kernel is
$$
 \ll D^{1/32}/(U_1 V_1).
$$
In a box $rs_d=qj+t_d$, with $|j|\le U_1+1$ and $|s_d-qj/r|\le V_1$. For fixed $d$ there are $O(U_1 V_1)$ possible integers $s_d$, each determining at most one $b$ because $x_d\ne0$. This proves the average bound by summing first over $b$.

For the uniform bound, boxes with $\max(U_1,V_1)>D^{1/8}$ contribute $O(D^{7/8+1/32})$ each by trivial counting. For the other boxes, fix $j$. Consider three selected indices $d,d+h,d+h+k$ in this box with the same $j$, with $1\le h,k\le R=\lfloor D^{1/8}\rfloor$. Since $r\gg D/L^2$ and $q\le2D^2$, each of the successive integer differences
$$
 A=s_{d+h}-s_d,\qquad C=s_{d+h+k}-s_{d+h}
$$
has absolute value $O(U_1 R L^4+V_1)=O(D^{1/4}L^4)$.

Put $F_h(T)=\prod_{i=1}^h(T+i)$. The exact factorial recurrence gives
$$
 A\equiv b d!(F_h(d)-1),\qquad
 C\equiv b d! F_h(d)(F_k(d+h)-1)\pmod q.
$$
Consequently
$$
 C(F_h(d)-1)-A F_h(d)(F_k(d+h)-1)\equiv0\pmod q. \tag{4}
$$
If $A\ne0$ this is a nonzero polynomial of degree $h+k$ in $d$, as $|A|<q$. If $A=0$, use $F_h(d)=1\bmod q$, of degree $h$. In both cases each fixed $(h,k,A,C)$ admits at most $2R$ starting indices since $0<d<q$.

Order all selected indices for this fixed $j$. Gaps exceeding $R$ spoil at most $O(D/R)$ consecutive triples, because the total span is $O(D)$. Including two end losses, the count for this $j$ is
$$
 \ll 2+D/R+R^3 D^{1/2}L^8\ll D^{7/8+o(1)}.
$$
Sum over $O(U_1)$ choices of $j$, apply the kernel bound, and then sum boxes. This proves (3). The same proof bounds the sum of absolute kernel values over the off-target inputs. The at most $O(D^{2/3})$ hits for this $q$ follow directly by counting consecutive gaps $h\le D^{1/3}$ via $F_h(d)=1$ and bounding larger gaps by total span. Hence even without deleting hits,
$$
 \left|\sum_{d}\frac{1}{H_d K_d}
 \sum_{h\in I_d,k\in J_d}e_q(b(hx_d+ky_d))\right|
 \ll D^{29/32+o(1)}\qquad(q\nmid b). \tag{5}
$$
Here $d$ still runs over the actual prime inputs. No assumptions on their distribution were needed in (3)–(5).

## 4. One multiplier across all primes

Write $m_q=n_q-P_q$. Each off-target input contributes a normalized sum of nonzero frequencies in $b$, so $Z_q(0)=m_q$ and its mean over the nonzero residues is $-m_q/(q-1)$. Set
$$
 G_q(0)=0,\qquad G_q(b)=Z_q(b)+m_q/(q-1)\quad(q\nmid b).
$$
It is important to remove the spike at the zero residue. The function has zero mean and centering decreases its mean square on units. By (3) and Parseval, with normalized Fourier coefficients,
$$
 \sum_{a=1}^{q-1}|\widehat G_q(a)|^2
 \le \frac1q\sum_{b=1}^{q-1}|Z_q(b)|^2
 \ll D^{31/16+o(1)}/q.
$$
The reduced fractions $a/q$ have spacing at least $1/(4X^2)$ modulo 1. Thus the [dual additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf) gives
$$
 \sum_{1\le b\le4X^2}\left|\sum_q G_q(b)\right|^2
 \ll X^2 D^{31/16+o(1)}.
$$
Alternatively, expanding the square and bounding each off-diagonal geometric sum by the reciprocal circular distance costs at most an extra $O(\log X)$ by spacing and $2|uv|\le|u|^2+|v|^2$, absorbed in $D^{o(1)}$. Chebyshev at $D^{63/64}$ gives the exceptional count. When all $q\nmid b$ the sum inside equals $S(b)-P+\sum_q m_q/(q-1)$. This proves (2).

## 5. Reproduction

The AVX-512 [discovery program](short_scan.cpp) steps from $(d-2)!$ to $d!$ by multiplying by $d(d-1)$, using fused multiply-add for floating-point residuals. Only the integer checks establish (1). From the repository root with assertions enabled, run

~~~sh
python3 short_check.py | diff -u short_check.log -
python3 digit_check.py | diff -u digit_check.log -
~~~

The [second script](digit_check.py) checks (4), the frequency parametrization and the centered Parseval computation in small fields, using denser index sets and smaller rectangles for the tests. See [its log](digit_check.log). To regenerate the candidate list on a compatible CPU, run

~~~sh
g++ -O3 -march=native -fopenmp -std=c++17 short_scan.cpp -o short_scan
./short_scan 536870912 > candidates.txt
diff -u short_hits.txt candidates.txt
~~~

Developed with OpenAI GPT-6 (Codex). Pending independent review. No priority claim.
