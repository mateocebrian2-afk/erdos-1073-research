# Exact matchings for prime divisors of Wilson quotients

**Erdős problem 1073 · Partial result for review · 29 December 2026**

Project directed by Mateo Cebrián Fraile. OpenAI GPT-6 (Codex) developed the arguments, wrote the technical text and code, and ran the checks. No independent human verification or priority is claimed. The analytic application uses classical $abc$ explicitly as an external input. The finite certificates and the matching lemma do not require it.

## 1. What can be selected at once?

Let $A(x)$ count composite integers less than $x$ that divide some $n!+1$. Put

$$
\alpha=\limsup_{x\to\infty}\frac{\log(1+A(x))}{\log x},
\qquad F_p=(p-1)!+1=pW_p
$$

for odd primes $p$. Wilson's theorem gives the last divisibility. A simple prime divisor $q\parallel F_p$ divides $F_p$ exactly once. All logarithms are natural. Write $L=\log N$ and $I_t(N)=(e^{-t}N,N]$. Each assignment below may depend on $N$. The symbol $p$ always denotes a prime row.

**Theorem A (exact selection from lists).** Fix $0<t<2$ and $\rho>t/2$. For all sufficiently large $N$, take any subset of the prime rows in $I_t(N)$ and give each row a list of distinct primes $q>N$ dividing $F_p$. Suppose that every list satisfies

$$
\sum_{q\ \mathrm{listed\ at}\ p}\log q\ \ge\ \rho pL .
$$

One can select one prime from each list with no repetitions across rows. The lists may be chosen after inspecting the factorizations. More generally, if there are at most $N^\theta$ rows with $0<\theta<1/2$, the assertion holds for any fixed $t>0$ with $\rho>t\theta$.

**Theorem B (application using classical $abc$).** Fix $0<t<2$ and $0<k<1$. In every sufficiently large window $I_t(N)$ all prime rows can be assigned distinct simple divisors $Q_p$ satisfying

$$
Q_p>kp\log p,\qquad Q_p\parallel F_p.
$$

At the same time one can require $Q_p>p^{3/2}$ outside at most $O_{t}(N/(\log N)^{3/2})$ rows. One may exclude any prescribed common set of primes of total logarithmic weight $o(NL)$, with the threshold for $N$ allowed to depend on this error. In particular one may exclude one previously marked prime $p<r_p\le p^{3/2}$ per row, when available. Thus $p r_p Q_p\mid F_p$ on every marked row. The $Q_p$ are pairwise distinct and avoid all marks. The marks themselves need not be distinct.

**Theorem C (alternative using the same input).** Fix $b>1$. If $\alpha<1/b$, every sufficiently large window as in Theorem B has a simultaneous choice $Q_p>p^b$ for **every** prime row. Consequently, if this exact matching fails for arbitrarily large $N$ for a fixed $t<2$, then $\alpha\ge 1/b$. In particular the alternatives for $b=3/2$ and $b=1000$ have exponents $2/3$ and $1/1000$ respectively.

For large $N$, all chosen $Q_p$ exceed $N$. The products $pQ_p$ are therefore pairwise coprime admissible semiprimes indexed by the rows in the window. Their size is the outstanding issue. None of these statements proves that $\alpha>0$.

## 2. A bound on a shared factor

For $p<r$ in the window put $n=p-1$, $m=r-1$, $G=\gcd(F_p,F_r)$. Then

$$
\log G\ll N\sqrt L. \tag{1}
$$

To see this, put $B=\lceil\sqrt L\rceil$. Two of the $(B+1)^2$ sums $in+jm$ for $0\le i,j\le B$ differ by $O(N/B)$ by sorting in an interval of length at most $2BN$. Their coefficient difference $(u,v)\ne(0,0)$ satisfies $|u|,|v|\le B$. Write $(n!)^u(m!)^v=R/S$ in lowest terms with $R,S>0$. This fraction differs from one, since $p$ divides $m!$ but not $n!$, and $n!>1$. Both factorials are units modulo $G$, congruent to $-1$. Thus $G$ divides the nonzero integer $R-(-1)^{u+v}S$.

For primes $\ell\le N$, Legendre's formula gives $v_\ell(j!)=j/(\ell-1)+O(L/\log\ell)$ for $j=n,m$. Hence

$$
\log(RS)\ll
\frac NB\sum_{\ell\le N}\frac{\log\ell}{\ell-1}+BL\pi(N)
\ll NL/B+BN .
$$

Here and below sums over $\ell$ are over primes. The last inequality follows by partial summation from the prime number theorem. Since $G\le R+S\le 2RS$, (1) follows.

## 3. Repeated columns

Give a listed incidence weight $w_{pq}=(\log q)/(pL)$, and unlisted ones weight zero. Fix any selection of at least two rows sharing $q>N$, put $y=\log q$, and order them by increasing $p$. Each individual weight is $O_t(L^{-1/2})$ by (1).

Consecutive rows $p<r$ at distance $g$ give $U=\prod_{j=p}^{r-1}j$ with $UF_p-F_r=U-1$. Hence $q\mid U-1$ and $g\ge y/L$. For two different gaps of lengths $d\le D$ and interval products $U,V$, both products are multiples of $d!$ by the binomial formula. They differ because the prime starting the later interval divides that product and exceeds every factor of the earlier one. Since $d<q$ and both products are $1$ modulo $q$,

$$
qd!\mid |U-V|,\qquad
y\le DL-\log(d!)\le d(L-\log d+1)+(D-d)L. \tag{2}
$$

Fix $0<a\le 1/2$. If $y>N^{1-a}$, the whole repeated column has weight at most

$$
at+o(1). \tag{3}
$$

Indeed, for fixed $\varepsilon>0$ only $O_{a,\varepsilon}(1)$ gaps can be shorter than $y/((a+\varepsilon)L)$. Two such lengths differing by at most $\delta y/L$, where $\delta=\varepsilon/(3(a+\varepsilon))$, would give by (2) and $\log d\ge (1-a)L-\log L$

$$
1\le\frac{a+(\log L+1)/L}{a+\varepsilon}+\delta<1
$$

for large $N$. The interval of possible short lengths is covered by a bounded number of subintervals of width $\delta y/L$. The first row and right endpoints of those gaps contribute $o(1)$ by (1). Each other right endpoint contributes at most $(a+\varepsilon)(r-p)/r\le(a+\varepsilon)\log(r/p)$. Sum and let $\varepsilon$ decrease to zero. This proves (3) uniformly in the chosen occurrences.

## 4. A small deficient set cannot be ignored

If an injection does not exist, Hall's theorem gives a deficient set $S$ of rows of smallest cardinality $s$, with neighbor set $T$ of size less than $s$. Removing any row leaves at least $s-1$ neighbors. Hence $|T|=s-1$ and **every neighbor repeats inside $S$**. A singleton with an empty list is ruled out by the weight assumption.

For columns in $T$ with $y\le\sqrt N$, let $H=\lfloor\sqrt N/L^{1/3}\rfloor$. A column has at most $1+N/H$ occurrences that are first or follow a gap longer than $H$. There are at most $sH$ candidate ordered pairs of rows at shorter distance. For a fixed pair the product of all distinct primes making this gap divides $U-1$, so their summed logarithm is at most $HL$. Altogether the raw weight of these columns is bounded by

$$
|T|(1+N/H)\sqrt N+sH^2L=o(sNL). \tag{4}
$$

Dividing by $e^{-t}NL$ gives $o(s)$ even when $s$ is small. This relative error is what allows exact coverage. By (3) with $a=1/2$, the remaining columns cost at most $(t/2+o(1))s$. The rows require at least $\rho s$, a contradiction.

If $s\le N^\theta$, every column with $y\le N^{1-\theta}$ costs at most $e^t/L$ on its own. Use (3) with $a=\theta$ for the others. This proves Theorem A.

## 5. From a radical estimate to exact coverage

Use the classical inequality $w\le C_\varepsilon\operatorname{rad}(uvw)^{1+\varepsilon}$ for pairwise coprime positive $u+v=w$, for each fixed $\varepsilon>0$. The exact external statement used is recorded in [2]. Apply it to $1+(p-1)!=F_p$. Since $\log\operatorname{rad}((p-1)!)=O(p)$ and $\log F_p\sim p\log p$, first letting $p$ grow and then $\varepsilon$ decrease to zero gives $\log(F_p/\operatorname{rad}F_p)=o(p\log p)$. Prime powers of exponent $e\ge2$ contribute at most twice this quantity to $\log F_p$, by $e\le2(e-1)$. Removing $p$ itself from the simple primes costs at most $\log p$. All other primes exceed $p$. Thus, uniformly in the window,

$$
\sum_{q>p,\ q\parallel F_p}\log q=(1-o(1))pL . \tag{5}
$$

The rest of the proof only needs (5). In particular all implications using this input can be read conditionally on (5).

Choose $0<\eta<1-t/2$. For a cutoff $Z_p$ write $D_p(Z_p)$ for the sum of $\log q$ over simple primes $p<q\le Z_p$ dividing $F_p$.

**How many rows lose substantial weight?** Suppose $S$ consists of $s$ rows with $D_p(p^{3/2})>\eta pL$. For $H=\lfloor h\sqrt{NL}\rfloor$ with small fixed $h>0$, repeat the gap argument of (4) just on these rows. The first and long-gap terms cost at most $(1+N/H)\vartheta(N^{3/2})$, where $\vartheta(z)=\sum_{\ell\le z}\log\ell$. For a given starting row there are $O(H/\log H)=O(H/L)$ possible prime endpoints by Brun–Titchmarsh for intervals. The total short-gap cost is at most $C s H^2$ for an absolute $C$ and sufficiently large $N$. Therefore

$$
\eta e^{-t}sNL\ \le\ (1+N/H)\vartheta(N^{3/2})+CsH^2 .
$$

Choose $h$ so $Ch^2<\eta e^{-t}/2$ and absorb the last term. This gives $s\ll_{t,\eta}N/L^{3/2}$. The argument uses only the gap identity and prime counts. It also bounds the number of rows with this much weight in **all distinct** primes up to the cutoff, without imposing simplicity. Replacing the cutoff by any common $Y\ge N$ gives $O_{t,\eta}(Y/(\sqrt N L^{3/2}))$ such rows.

**Handling exceptional rows.** At most $O_{t,\eta,k}(1)$ rows satisfy $D_p(kp\log p)>\eta pL$. Otherwise choose $m$ such rows, for a sufficiently large fixed $m$. The union of the counted primes has log weight at least

$$
m\eta e^{-t}NL-O(m^2N\sqrt L)
$$

by subtracting all pairwise intersections using (1). Its weight is at most $\vartheta(kNL)\sim kNL$. This is impossible for $m\eta e^{-t}>k$ and $N$ large.

Use the cutoff $p^{3/2}$ when $D_p(p^{3/2})\le\eta pL$, and $kp\log p$ otherwise. Both cutoffs exceed $N$ eventually. Remove the prescribed forbidden set. The bounded number of rows losing more than $\eta pL$ at the lower cutoff still have weight at least $(1-k-o(1))pL$ above it by (5) and the prime number theorem. Serve them first, one by one. Every chosen prime that occurs in a different row costs that row $O(N\sqrt L)$ by (1). After these boundedly many deletions the remaining rows each have list weight at least $(1-\eta-o(1))pL$. Apply Theorem A with $t/2<\rho<1-\eta$. Taking, for example, $\eta=(1-t/2)/2$ proves Theorem B. All marked primes together have log weight $O(\pi(N)L)=O(N)$.

## 6. The alternative and sparse rows

Suppose $\alpha<s<1/b$. If $m$ distinct primes $p<q\le p^b$ divide $F_p$, all $\binom m2$ products of two of them are different admissible composites below $p^{2b}+1$. Therefore

$$
\binom m2\le A(p^{2b}+1)\ll_s p^{2bs},\qquad
D_p(p^b)\le bm\log p\ll_{b,s}(1+p^{bs})\log p=o(p\log p).
$$

This holds for **each** sufficiently large row. Apply (5) and Theorem A to prove Theorem C. Conversely, if exact selection at this cutoff fails in a sufficiently large window, some row must have $D_p(p^b)>\eta pL$ with fixed $0<\eta<1-t/2$. It then has more than $\eta p/b$ such primes, so $A(N^{2b}+1)\gg_{t,b} N^2$. No failure on an unbounded sequence has been proved.

If $\alpha<1/1000$, choose $\alpha<s<1/1000$ and $1000<b<1/s$. The same conclusion holds for this $b$. Now consider only rows with a marked prime $p<r_p\le p^{3/2}$. Their number is at most $A(N^{5/2}+1)\ll_s N^{5s/2}$, since the smaller prime in each product $pr_p$ identifies its row. Choose $5s/2<\theta<1/400$. By the sparse part of Theorem A, all marked rows in $(e^{-400}N,N]$ then admit different simple partners $Q_p>p^b$. Such partners exceed $N^{3/2}$ eventually in this fixed window, so they avoid every mark.

**One missing row in a wider window.** For any fixed $t>0$, suppose a matching with simple $Q_p>p^b$ fails. For each fixed $0<a<\min(1/2,1/t)$ and sufficiently large $N$, take a minimal deficient set as in Section 4. All primes with $\log q>N^{1-a}$ eventually clear the cutoff. By (3) they contribute at most $(at+o(1))s$ in normalized weight. By (5) some row has at least $(1-at-o(1))pL$ of simple prime weight at $\log q\le N^{1-a}$, including any removed primes up to $p^b$. It contains $\gg_{t,a} N^a L$ such primes. All subproducts using at least two of these primes divide the same $F_p\le N!$ for integral $N$. Thus $\log(1+A(N!+1))\gg_{t,a}N^a L$. This remains a subpower lower bound and is conditional on the matching failure.

## 7. A finite two-sided packing

In the supplied table, $2<p<2^{17}$ and $p<q<2^{30}$. Its 8,263 pairs are verified by computing $F_p$ modulo $q^2$ and separately by using exact integer factorials. The third column is $(F_p/q)\bmod q$, always nonzero. There are 956 rows with a divisor on both sides of $p^{3/2}$. They give 1,373 candidate triples

$$
(p,r,Q),\qquad p<r,\quad r^2<p^3<Q^2,\quad r,Q\parallel F_p .
$$

Here each of $r,Q$ is simple. For example $17\cdot61\cdot137\mid16!+1$.

The maximum number of pairwise prime-disjoint triples **within this table** is exactly **937**. The file `triples.tsv` contains 937 triples using 2,811 different primes. The file `cover.txt` contains 937 primes meeting every candidate triple. Disjoint triples require different covering primes. This is a direct upper certificate for this data set and needs no general duality theorem for triples. The lower certificate remains valid even if the table is incomplete.

For the fixed packing and all real $4096\le Y\le65536$ the fraction of primes in $(Y,2Y]$ used as first entries is at least $109/1903$. Its minimum is attained for $2Y=131071$. One check iterates $j=\lfloor 2Y\rfloor$ using $\lfloor Y\rfloor=\lfloor j/2\rfloor$. The other updates the counts at all entries and exits. Neither the finite ratio nor the optimality certificate implies an asymptotic density.

## 8. Relation to previous work and the open step

Convariance [3, Theorem 1.1] gives a matching for shifted factorials outside $o(N)$ integer indices. That exceptional budget could contain every index $p-1$ with $p$ prime. The exact window statement here uses different hypotheses and, for the simple-prime application, the explicit radical input. Our earlier project notes treated the character expansion of the residue indicator, Wilson reflection, totient deficits, common divisors, moment estimates, interval products and prime endpoints. The more recent work obtained a single disjoint family of simple partners above $p^{3/2}$ with lower relative coverage $1-e^{-2}$ in prime prefixes, using (5). The exact window theorem permits an assignment that changes with $N$. It does not give a single assignment covering every prime forever.

The project also studied the upper bound through semiprimes and the finite short recurrence [4]. The new conclusion concerns simultaneous distinctness and multiplicity. Indeed, even the elementary choice of $F_p$ itself already gives distinct composites for $5\le p\le N$ up to $N!$. No improvement of that elementary counting bound is claimed here.

The missing estimate is a **lower** bound on the number $R(P)$ of pairs $P<p\le2P$, $p<q\le p^{3/2}$, $q\mid F_p$. A sufficient goal is

$$
\limsup_{P\to\infty}\frac{\log(1+R(P))}{\log P}\ \ge\ 1/400 .
$$

Indeed $R(P)\le A((2P)^{5/2}+1)$ by unique factorization. This would give $\alpha\ge 1/1000$. Estimating the weight of large factors does not imply this lower bound. In particular (5) by itself allows almost all the weight in one enormous factor per row.

## 9. Checking the evidence

See [README.md](README.md) for the code, logs, file names and reproduction commands. Lean 4.24.0 checks the finite Hall reductions, the two-gap divisibility bound with its explicit hypotheses, and certain counting implications. Neither the analytic estimates nor the whole application have been formalized in this project. The external verification of classical $abc$ was not rerun here.

1. [Erdős Problem a Day, #1073](https://www.erdosproblemaday.com/problem/1073) and [working report](https://www.erdosproblemaday.com/report/1073).
2. A. V. Sutherland, [verification files, ClassicalABC](https://math.mit.edu/~drew/abc/), statement abc.variants.lt_constant_mul. We distinguish that external statement from a review of any manuscript.
3. Convariance, [Distinct prime divisors of polynomially shifted factorials](https://hexagonmath.org/pdf/2612.01395v1), 12 December 2026, Theorem 1.1.
4. [Earlier project notes and computations](https://github.com/mateocebrian2-afk/erdos-1073-research/blob/main/README.md).
5. [NIST DLMF §27.12](https://dlmf.nist.gov/27.12) for the prime number theorem. [Brun–Titchmarsh for intervals, slide 4](https://math.mit.edu/~drew/PrimeGapsOberwolfach3.pdf#page=4).
6. [Mathlib, finite Hall theorem](https://github.com/leanprover-community/mathlib4/blob/v4.24.0/Mathlib/Combinatorics/Hall/Finite.lean).
