# Why the answer "no" is out of reach of single-prime information (24 December 2026)

Proposition B (UPPER_BOUND.md) shows that size arguments cannot improve the upper bound. This file does the same for the other direction. It explains why a proof of the expected answer **no**, that is $A(x)\ge x^{c}$ for some fixed $c>0$, needs information that no known theorem supplies.

## 1. A reformulation

For $k\ge0$ put $D_k=k!-(-1)^k$, so $D_0=0$. For a prime $p$ and $0\le n\le p-2$, Wilson's theorem gives $(p-1-k)!\,(-1)^kk!\equiv-1$, so
$$
n\in N_p\iff p\mid D_{p-1-n}.
$$
This is the reflection lemma; see also the erdosproblemaday report on #1072. Hence a squarefree semiprime $u=pq<x$ with $p<q$ lies in $A(x)$ if and only if
$$
\exists\,0\le e<d:\qquad p\mid D_e,\qquad q\mid D_d,\qquad q-p=d-e,
$$
and then the witness is $n=p-1-e=q-1-d$. Wilson's theorem is the case $e=0$, which holds for every $p$. So the problem is about **coincidences between prime factors of the numbers $D_k$ at a prescribed distance**. Every element of $A(x)$ outside the $x^{o(1)}$ terms from small rows (§3) is such a coincidence, and nothing forces one except the structured mechanisms of §2.

## 2. The forced mechanisms are thin, and the third index admits no shift

The known single-prime theorems that put a given $n$ into $N_p$ are these:
* Wilson: $n=p-1$.
* Mordell: $n=\frac{p-1}2$, for $p\equiv3\pmod4$ and $h(-p)\equiv1\pmod4$.
* The fractional indices of SPECIAL_INDICES.md, such as $\frac{2(p-1)}3$ for level-0 primes when the cube root equals 1, and the sixth indices.

JACOBI_FAMILY.md classifies the pairs of these that can share a witness. Only three families exist, each parametrised by one quadratic polynomial, and only W×T has a single non-standard condition. The following lemma rules out the natural extension to shifted indices.

**Lemma (no shifted third index).** Let $q\equiv1\pmod3$ be prime, $m=\frac{q-1}3$, $4q=L^2+27M^2$ with $L\equiv1\pmod3$, and fix an integer $j\ne0$. Then $(2m+j)!\equiv-1\pmod q$ holds for only finitely many such $q$.

*Proof.*
* Since $3m\equiv-1$, $2m+i\equiv\frac{3i-2}3$ for each $i$, so $(2m+j)!\equiv(2m)!\,A_j/3^j$ with $A_j=\prod_{i=1}^{j}(3i-2)$ for $j>0$.
* For $j<0$, write $j=-k$; then $(2m-k)!\equiv(2m)!\,(-1)^k3^k/B_k$ with $B_k=\prod_{i=0}^{k-1}(3i+2)$.
* The reflection at $n=m$, with $m$ even, gives $m!\,(2m)!\equiv-1$. Therefore $(2m+j)!\equiv-1$ is equivalent to $m!\equiv R_j$ for an explicit rational $R_j$ ($A_j/3^j$, or $(-1)^k3^k/B_k$).
* Jacobi's congruence gives $(m!)^3\equiv\eta/L$ with a universal sign $\eta$ (SPECIAL_INDICES.md). So $q$ divides the integer $N_j(L)=\eta\,\mathrm{den}(R_j)^3-L\,\mathrm{num}(R_j)^3$.
* If $N_j(L)\ne0$, then $q\le|N_j(L)|\le2\sqrt q\,|\mathrm{num}(R_j)|^3+|\mathrm{den}(R_j)|^3$, which bounds $q$ in terms of $j$.
* If $N_j(L)=0$, then $L=\eta\,\mathrm{den}(R_j)^3/\mathrm{num}(R_j)^3$. For $j\ge1$, $\mathrm{den}=3^j$, so $L\equiv0\pmod3$, which is impossible. For $j\le-1$, $\mathrm{num}=\pm3^k$ is divisible by 3 and $\mathrm{den}=B_k\equiv\pm1\pmod3$, so $L$ is not an integer. ∎

So the third-index mechanism exists only at the exact index $\frac{2(q-1)}3$, with $L=1$ (level 0). That is why W×T is a one-parameter quadratic family: forcing at both primes ties both of them to $L=1$, which leaves a single parameter. A lower bound for W×T needs prime values of two quadratic polynomials at once, which is beyond Bateman–Horn-type results known today (even one quadratic polynomial is open), together with the cube-root congruence $B_{2,\chi}\equiv\chi(3)\pmod 3$ of Proposition C.

*Check.* The two congruences for $(2m\pm j)!$ and the reflection equivalence were derived by hand. A numerical check over the primes $q\equiv1\pmod3$ below $2\cdot10^4$ was prepared but has not been run.

## 3. Proposition D: single-prime information does not give the answer "no"

Fix $x$. Call the following the **known information** about the sets $N_p$, $p\le x$:
* (I1) Wilson: $p-1\in N_p$.
* (I2) Reflection: if $n\in N_p$ is odd, then $p-1-n\in N_p$.
* (I3) The forced fractional indices, with their true values. Mordell's sign and the cube roots are included as they actually are.
* (I4) Small rows: the complete factorisations of $n!+1$ for $n!+1\le x^{C}$, and of $D_k$ for $D_k\le x^{C}$, for a fixed $C$. These are integers that a proof could in principle compute.
* (I5) Size constraints: (T), (S), (A), (A′) and (W) of Proposition B, and for each row the inequality $\sum_{p\le x,\ n\in N_p}\log p\le\log(n!+1)$.

The following theorems are consequences of (I1)–(I5), or are compatible with the model below:
* Stewart's and Lai's bounds on $P(n!+1)$, and Stewart's bound $p(n!+1)\le1.38n$ for infinitely many odd $n$. Their witnesses come from reflections of prime factors of small $D_i$, which are covered by (I4).
* The Erdős–Stewart bound for almost all $n$.
* The infinitude of Pillai primes.
* The upper bounds of Stewart, Garaev–Luca–Shparlinski, Theorem T and Proposition B.

**Proposition D.** Define a model by taking, for each $p\le x$, $M_p$ to be the set of elements of $N_p$ forced by (I1)–(I4) together with their closure under (I2). The remaining mass of each row goes to labels larger than $x$. Then $M_p\subseteq N_p$, and the model satisfies (I1)–(I5). Its count is
$$
A_M(x)=A_{\rm forced}(x)+x^{o(1)},\qquad A_{\rm forced}(x)\le x^{1/4+o(1)},
$$
where $A_{\rm forced}$ counts the coincidences between forced elements at two primes, that is, the doubly forced families. Consequently, a proof that $A(x)\ge x^c$ must do one of the following:
1. prove $\ge x^{c}$ coincidences inside the doubly forced families. That needs simultaneous prime values of two quadratic polynomials (Bateman–Horn) and, for W×T, the cube-root congruence of Proposition C. The exponent cannot exceed $1/4$;
2. or use information about $N_p\cap N_q$ that is not forced by single-prime structure, that is, a genuine joint distribution of $n!$ modulo two primes, or small prime factors of $n!+1$ beyond those forced. CONDITIONAL.md and PIGEONHOLE.md give sufficient forms: equidistribution of $n!\bmod q$ at level $q\le n^K$ with $K>e$, or W($K,c$).

*Proof.*
* The forced elements are true elements of $N_p$, so every constraint that the true sets satisfy and that involves only forced elements holds automatically.
* The size constraints are monotone under taking subsets, and the labels above $x$ do not enter $A(x)$.
* A composite $u<x$ counted by $A_M$ needs two prime factors $p,q\le x$ with a common element of $M_p\cap M_q$. Such an element is either:
  * a coincidence of forced elements, which gives the doubly forced families. Their members up to $x$ number $O(x^{1/4})$, since each family is parametrised by $s$ with $pq\asymp s^4$;
  * or an incidence from (I4). There are $x^{o(1)}$ of these, because the rows and the $D_k$ involved satisfy $n,k=O(\log x/\log\log x)$ and each has $x^{o(1)}$ divisors below $x$.
* Prime powers and integers with three or more prime factors are handled in the same way. ∎

**Scope.** Proposition D is a relativisation statement. It does not say that $A(x)$ is small. It says that every known tool, listed in (I1)–(I5), is compatible with $A(x)=x^{1/4+o(1)}$, and unconditionally with $A(x)=x^{o(1)}$ plus the forced families (whose members are themselves not known to exist in quantity). The data at $10^{14}$ contain tens of thousands of generic coincidences (42.1% of the two-prime terms have witnesses in the generic range alone), as against 8 forced ones. This is the arithmetic that the known information does not capture.

## 4. Routes checked and closed

* *Alford–Granville–Pomerance (Carmichael numbers).* Their method produces many primes with a common property, $p-1\mid L$, that can be arranged for many primes at once. Nothing analogous makes many primes divide the same $n!+1$. See RELATED_PROBLEMS.md.
* *Stewart's least prime factor.* $p(n!+1)\le1.38n$ for infinitely many odd $n$ comes from reflecting a large prime factor $P$ of $i!+1$. The resulting $n=P-1-i$ is of size $P$, which is astronomically large, and there is one such small prime per $n$. Two at the same $n$ would need $P-i=P'-i'$ for prime factors of two different $D$'s, which is the same coincidence problem.
* *Large sieve for $n!\bmod q$.* It gives equidistribution on average only for $q\le N^{1/2-\varepsilon}$, but $q\mid n!+1$ forces $q>n$. The level needed is $K>e$.
* *Chebyshev's identity, as in Hooley and Deshouillers–Iwaniec for $n^2+1$.* The total mass $\sum_{n\le N}\log(n!+1)\asymp N^2\log N$ lies almost entirely on primes far beyond $N^K$. So it cannot be localised to a polynomial window, unlike the case of polynomial values.
* *Shifted third index.* See the lemma in §2.
