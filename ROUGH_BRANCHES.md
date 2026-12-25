# Two variable factorial indices and a cubic test on genuine prime pairs

Erdős #1073 · 25 December 2026 · Research draft for independent review

## 1. Statement

The [original family](JACOBI_FAMILY.md) uses $P=(9s^2+1)/2$, $Q=(27s^2+1)/4$, $n=P-1$. If either value is composite, even its largest prime factor is at most half the value, hence at most $n$ since $Q=(3P-1)/2$. No prime factor of that composite can divide $n!+1$. The same obstruction applies whenever the proposed composite factor is less than $2(n+1)$.

We instead free the index by allowing a variable displacement. Let $q$ run through primes $1\bmod 3$, $m=(q-1)/3$, and $\chi$ be either cubic character of order three modulo $q$. For odd $u<q$ define
$$
W(u)=\chi((u-1)!),\qquad B(u)=\chi(((u-1)/2)!).
$$
Fix $A\ge0$ and let $I\subset(2m+1,q)$ be any interval of length $H\ge q/(4\log^A q)$. Denote by $P_I$ the primes $p\in I$, $p\equiv3\bmod4$. Let $R_I$ be the integers $u\in I$, $u\equiv3\bmod4$, with every prime factor above $q^{1/4}$. They have at most three prime factors counted with multiplicity.

**Theorem.** Uniformly for these intervals and any $a,b\in\mu_3$,
$$
\#\{u\in R_I:(W(u),B(u))=(a,b)\}
=\left(\frac C9+o(1)\right)|P_I|,
$$
where
$$
C=1+\log 3+\int_3^4\frac{\log(v-2)}{v-1}\,dv
=2.245832965627\ldots < 9/4.
$$
Consequently
$$
\boxed{\#\{p\in P_I:W(p)=a\ \text{or}\ B(p)=b\}
\ \ge\ (1-4C/9-o(1))|P_I|.} \tag{1}
$$
Indeed $P_I\subset R_I$ and at most four of the nine cells fail both tests. The limiting lower constant exceeds $0.001852$. More generally any five cells capture at least this fraction of the primes. No equidistribution on primes is asserted. For a single prescribed coordinate the analogous subtraction of six cells gives no positive lower bound.

In particular take $a=b=1$ and $q\equiv4,7\bmod9$. For $X<q\le 2X$ and the full interval, this gives $\gg X^2/\log^2 X$ distinct prime pairs passing at least one necessary cubic test, by the prime number theorem in fixed progressions. Intervals just above $2m+1$ of length $q/(4\log^A q)$ still give $\gg_A X^2/\log^{2+A}X$ such pairs. These are candidates. Section 5 identifies the extra tests needed for actual divisors.

## 2. Two estimates with a small factor

We give details since a small change in the sieve cutoff can destroy positivity in (1). For $c,d\in\{0,1,2\}$ not both zero set $f(u)=W(u)^c B(u)^d$. Temporarily fix $0<\eta<1/20$. All power savings below can depend on $\eta$.

For odd $r$, odd $l$ and $h\ge1$, with $r(l+4h)<q$, the ratio $f(r(l+4h))/f(rl)$ is the character of
$$
2^{-2hrd}\prod_{j=0}^{4hr-1}(rl+j)^{c+d[j\ \mathrm{odd}]} . \tag{2}
$$
Here the half factorial advances by $2hr$ factors and uses the odd offsets. Restrict $l$ to a fixed odd class modulo 4. We need cancellation for $g(l)=f(rl)$, and for $g(l)=f(rl)\overline{f(sl)}$ with distinct odd $r,s$.

Take $r,s\le2M$, $1\le M\le q^{1/4-\eta}$, $1\le h\le K=\lfloor q^\eta\rfloor$. For a single factor all the roots in (2) are distinct. At least one exponent is nonzero modulo three, even for $r=1$. In the two-factor case relabel so that $r>s$. The root from $j=2$ if $c\ne0$, or from $j=1$ otherwise, is unmatched. Indeed $sj=rj'\bmod q$ implies equality over the integers since $4hrs<q$ for large $q$. As $r$ is odd and $j$ is 1 or 2, this would force $r\mid s$. The indicated exponent is nonzero. Passing to $l=4v+l_0$ preserves distinctness.

Thus over any interval of this progression where both shifted arguments are valid,
$$
\left|\sum_l g(l+4h)\overline{g(l)}\right|\ll hM\sqrt q\log q .
$$
Combine like roots, discard exponents divisible by three and apply the [mixed character sum bound of Bourgain, Garaev, Konyagin and Shparlinski, Lemma 17](https://www.ias.edu/sites/default/files/math/csdm/11-12/jbourgain_on_the_hidden_shifted_power_problem.pdf#page=10) at each additive frequency. Completion costs $O(\log q)$ by the geometric series bound for the interval. None of the actual factors on the overlap vanishes.

For any such interval of initial arguments of length $O(q/M)$, truncate $g$ to zero off the interval. Cauchy–Schwarz on the average of $K$ consecutive translates in the progression gives, with $N=q/M$,
$$
\left|\sum_l g(l)\right|^2
\ll N^2/K+NK M\sqrt q\log q \ll N^2 q^{-\eta}\log q. \tag{3}
$$
Indeed the translated support has length $O(N+K)$, the diagonal contributes $O(N/K)$ inside the square expansion and the off-diagonal uses the preceding bound. This applies also to shorter intersections without dividing by the actual length.

**Type I.** For $r\asymp M$ the sum of $f(rl)$ over $rl\in I$, $rl\equiv3\bmod4$ is $O((q/M)q^{-\eta/2}\sqrt{\log q})$ by (3), including $r=1$. Even factors give empty sums.

**Type II.** For $q^\eta\le M\le q^{1/4-\eta}$ and arbitrary coefficients of modulus at most one,
$$
\left|\sum_{M\le r<2M}\alpha_r
\sum_{rl\in I,\ rl\equiv3\bmod4}\beta_l f(rl)\right|
\ll q\left(M^{-1/2}+q^{-\eta/4}(\log q)^{1/4}\right). \tag{4}
$$
Apply Cauchy–Schwarz in $l\le q/M$ to remove $\beta_l$. After squaring the inner sum the $O(M)$ diagonals each cost $O(q/M)$. Each of the $O(M^2)$ off-diagonals uses (3) on the intersection of two intervals in a common progression, or is empty for incompatible progressions. This proves (4).

## 3. Sifting up to the fourth root

Put $y=q^\eta$, $z=q^{1/4-2\eta}$. Expand the condition of having no prime factor $\le z$ by inclusion-exclusion over squarefree divisors. In each divisor order its primes increasingly. Terms of product $r<y$ are complete Type I sums with coefficient $\mu(r)$. For every other term stop at the first prefix $r\ge y$, which satisfies $r<yz$. If $P^+(r)$ is its largest prime, the permissible prefixes are squarefree, supported on primes up to $z$, with $r/P^+(r)<y$.

Writing $u=rl$, the sum over all possible tails of this prefix equals
$$
\mu(r)[D_z(l)\le P^+(r)],\qquad
D_z(l)=\max(\{1\}\cup\{a\le z:a\text{ prime},\ a\mid l\}).
$$
This follows by summing $\mu$ over products of the primes of $l$ strictly above $P^+(r)$ and at most $z$. Repeated factors cause no problem.

The comparison separates at a cost $O(\log q)$ in (4). Expand the indicator of $[0,q]$ on $\mathbb Z/(2q+1)$ in normalized Fourier series at $P^+(r)-D_z(l)$. Each frequency separates the two variables and the sum of absolute coefficients is $O(\log q)$ by a geometric series. Dyadically group prefixes starting at $y$, truncating the last block at $yz$. Equations (3) and (4) show that the sum of $f$ on the sifted progression is $O_\eta(q^{1-\eta/5})$ for large $q$.

To pass to $q^{1/4}$, a discarded integer has a prime factor $a\in(z,q^{1/4}]$ with all remaining factors above $z$. The remaining product is $>1$ and has boundedly many factors since $z\ge q^{3/20}$. Designate one of them as the last prime, and write $v$ for the product of the others. For fixed $a,v$ the last prime lies in $I/(av)$, with upper endpoint $\gg z$ whenever feasible. The [prime number theorem in progressions, Montgomery–Vaughan, Corollaries 11.19–11.21](https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf#page=29) bounds this count by $O_A(H/(av\log q))$, since relative interval lengths are at least a fixed inverse power of $\log q$. By partial summation, the sum of reciprocals of primes in $(z,q]$ is bounded absolutely, so $\sum_v1/v=O(1)$ over these products. Also $\sum_a1/a=\log((1/4)/(1/4-2\eta))+o(1)=O(\eta)+o(1)$. The discarded count is $O_A((\eta+o(1))H/\log q)$ with the implied constant independent of $\eta$. First send $q$ to infinity and then $\eta$ to zero. This proves
$$\sum_{u\in R_I} f(u)=o(H/\log q).$$
Orthogonality gives each cell size $|R_I|/9+o(H/\log q)$.

## 4. The mass of the rough numbers

Here $|P_I|\sim H/(2\log q)$ by the same prime number theorem. We detail the count giving $|R_I|/|P_I|\to C$. Repeated prime factors $>q^{1/4}$ affect at most $O(q^{3/4})$ integers by summing $q/a^2$. Order the primes increasingly and count the largest in the required odd class modulo four, which is determined by the others. For a fixed product $v$ of preceding primes the count, away from ordering boundaries, is
$$
(1+o(1))\frac{H}{2v\log(q/v)}.
$$
This estimate is uniform by the same relative length argument. Partial summation gives the limiting reciprocal-prime measure $dx/x$ for $x=\log a/\log q$ in $[1/4,1]$. The boundaries where the largest two exponents agree have measure zero. More explicitly, on a fixed strip of width $\rho$ around such a boundary use the unrestricted last-prime upper bound from §3, giving $O(\rho)+o(1)$ after normalization. Outside this strip the ordering is determined by the exponents for large $q$ because every integer in $I$ is between $2q/3$ and $q$. Then let $\rho\to0$.

The contributions of one, two and three primes, divided by $|P_I|$, thus tend respectively to
$$
1,\qquad \int_{1/4}^{1/2}\frac{dx}{x(1-x)}=\log3,\qquad
\int_{1/4}^{1/3}\int_x^{(1-x)/2}\frac{dy\,dx}{xy(1-x-y)}.
$$
Integrating in $y$ and putting $v=1/x$ gives the integral in §1. The accompanying rational check brackets $C$ between $2.2458329656273$ and $2.2458329656274$. This proves (1).

## 5. The remaining exact tests

Now take $q\equiv4,7\bmod9$, and write $4q=L^2+27t^2$ with $L\equiv1\bmod3$. For $p\in P_I$ write $j=p-1-2m$, a positive even shift. Work modulo $q$ with
$$
R_j=\prod_{i=1}^{j}(3i-2)/3^j,\qquad
S_j=\prod_{i=1}^{j/2}(3i-1)/3^{j/2}.
$$
By [Jacobi's congruence](SPECIAL_INDICES.md) and Wilson, with $F=m!$ we have $F^3=L^{-1}$ and
$$
(p-1)!=-R_j/F,\qquad ((p-1)/2)!=F S_j\pmod q.
$$
Since $3\nmid m$, an element with cube $-1$ equals $-1$ precisely when its cubic character is 1. Consequently the following tests are exact for the indicated witnesses.

| Witness | At $p$ | At $q$ |
|---|---|---|
| $p-1$ | Wilson, automatic | $W(p)=1$ and $L R_j^3=1$ |
| $(p-1)/2$ | $((p-1)/2)!\equiv-1\bmod p$ | $B(p)=1$ and $S_j^3=-L$ |

The half factorial modulo $p$ is a sign by Wilson for $p\equiv3\bmod4$. The sieve has no control of that sign. Equation (1) supplies many pairs passing the union of the two cubic character tests. It does not show that either particular branch alone has positive density or that the remaining congruences occur on that branch. At shift zero the first scalar condition would force $L=1$, the old thin family. Here the shift varies. The [fixed-shift obstruction](BARRIER_NO.md) still applies to any one nonzero fixed $j$ on the first branch.

For any fixed $\delta>0$, finding $\gg X^\delta$ distinct pairs passing one complete row of the table for arbitrarily large $X<q\le2X$ would give $A(4X^2+1)\gg X^\delta$ by unique factorization. The candidate lower bound alone gives no such estimate. This approach exchanges simultaneous quadratic primality for extra arithmetic tests whose frequency is open.

## 6. Reproduction

[rough_branches.py](rough_branches.py) uses Python 3.10+ and the standard library. Run with assertions enabled.

~~~bash
python3 rough_branches.py > check_rough_branches.log
diff -u rough_branches.log check_rough_branches.log
~~~

The [log](rough_branches.log) records the integral enclosure, 30,000 checks of stopped inclusion-exclusion and 10,416 checks of (2) and the unmatched root. For all 699 eligible primes $1000\le q\le20000$, using the full interval, 70,977 out of 128,259 prime pairs pass the union of the cubic tests. The first row gives 15 products. At the half index 12 pass at $q$ and eight of those also pass at $p$. There is no overlap, giving 23 distinct products in this scan. A second scan recovers 23 by direct factorial tests modulo the products. These products are not claimed as new entries in the enumeration. Six larger individual moduli are also checked. Finite tests cannot certify the asymptotic argument.

Developed with OpenAI GPT-6 (Codex). Pending independent review. No priority claim.
