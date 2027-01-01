# Rough prime moduli and primitive-character moments

Erdős #1073 · 1 January 2027 · Partial reduction, not a resolution.

**New combined reduction:** on an unconditional family of \(\gg X^2/(\log X)^4\)
prime-anchor orbits, every even-order character cancels from the real
reflection sum; every nonprincipal odd-order character has order
\(>X^{6/25}\). In fact normalized characters of **maximal odd order alone**
give a signed fifth-moment lower certificate and an eighth-moment
rounding identity at unbounded scales. No independence of factorial
values, no Bateman–Horn and no pointwise binary Goldbach conjecture is
assumed. We do not prove a positive power lower bound for either moment.

## 1. Unconditional supply of rough moduli and reflected anchors

Fix \(\theta=6/25=0.24\), \(z=2X^\theta\), and take primes in
\[
 {\cal Q}_X=\{X<q\le 2X:q\equiv3\pmod4,\ P^-((q-1)/2)\ge z\}.
\]
Write \(m=(q-1)/2\); for large \(X\), \(m<X\) and
\(\Omega(m)\le4,\ \tau(m)\le16\), since five prime factors would exceed
\(X^{5\theta}>X\).

We have \(|{\cal Q}_X|\gg X/(\log X)^2\) by the dimension-one lower linear
sieve. Here are the parameters (this is an application of standard
external theorems, not a Lean proof of the analytic inputs).
For odd squarefree \(d\) with all prime factors below \(z\), the condition
\(d\mid(q-1)/2\) and \(q=3\bmod4\) specifies one reduced class modulo
\(4d\). Its expected count is
\((\operatorname{Li}(2X)-\operatorname{Li}(X))/(2\varphi(d))\).
Use level \(D=X^{49/100}\). Bombieri–Vinogradov supplies total error
\(O_A(X/\log^A X)\) over \(d\le D\) since \(4D<X^{1/2}/\log^B X\) for
all fixed \(B\) eventually. The sieve density is \(g(\ell)=1/(\ell-1)\)
for odd primes, hence \(V(z)=\prod_{3\le\ell<z}(1-g(\ell))\asymp1/\log z\).
The lower linear-sieve parameter \(\log D/\log z\to49/24>2\)
has strictly positive lower sieve function \(f(s)\); the main term
therefore dominates the error. This gives the asserted lower bound.
Compare the same CRT/sieve setup in Mangerel, *Sharp Bounds for Maximal
Sums of Odd Order Dirichlet Characters*, IMRN (2026), Lemma 4.5,
[DOI](https://doi.org/10.1093/imrn/rnag032); here we use the sharp
dimension-one lower linear sieve, without a zero-free-modulus restriction.

For each such modulus take **all** ordered-by-residue prime pairs
\[
 p+r=q+1,\qquad p\equiv1\pmod4,\quad r\equiv3\pmod4.
\]
Every unordered Goldbach representation of \(q+1\) by odd primes has
exactly one such orientation. Both anchors are smaller than \(q\) and
different. The classical almost-all weighted Goldbach lower bound
(\(r_2(N)\gg N\) for even \(X<N\le2X+1\) outside \(O_A(X/\log^A X)\)
exceptions for every fixed \(A\)) supplies \(\gg X/\log^2 X\) pairs
per nonexceptional modulus. To see the unweighted implication, divide
the weighted lower bound by \(O(\log^2 X)\); prime-power terms, if
included, contribute \(O(X^{1/2}\log^3 X)=o(X)\).
See Bhowmik–Grimmelt, *The exceptional set of the Goldbach problem*,
Analysis Mathematica 52 (2026), section 4, the estimate following (4.8),
[DOI](https://doi.org/10.1007/s10476-026-00191-z), for this classical
almost-all estimate. No special progression version of Goldbach is
needed: \(q+1\equiv0\bmod4\) enforces opposite residue classes automatically.
Remove the \(O(X/\log^A X)\) bad shifted primes, with \(A>2\).
Consequently the set \({\cal T}_X\) of oriented triples \((p,r,q)\) has
\[
     |{\cal T}_X|\gg X^2/\log^4 X,\qquad |{\cal T}_X|\ll X^2.
\]
All lower bounds above are for inputs before the factorial test.

## 2. Wilson reflection and exact parity cancellation

Set \(v=(p-1)!\bmod q,\ w=(r-1)!\bmod q\).
Both indices are even and add to \(q-1\); Wilson reflection gives
\(vw=-1\) in \(\mathbb F_q\). This reflection and the sign-free
two-anchor mechanism are already present in HalfCenter1073; the new
ingredients are the rough-modulus supply and primitive moments below.
In particular \(v^2=1\) if and only if exactly one of \(v,w\) is \(-1\)
(the other is \(1\)). That negative endpoint gives either
\(pq\mid(p-1)!+1\) or \(rq\mid(r-1)!+1\) via Wilson at the anchor.
Let \(P=P(X)\) be the number of such successful triples.

These products are distinct: the larger factor reconstructs \(q\);
the smaller reconstructs its complementary anchor \(q+1-p\) or
\(q+1-r\), and the classes modulo 4 recover the orientation.
Thus \(A(4X^2+1)\ge P\), with the harmless +1 respecting strict inequality.

For any multiplicative character \(\chi\bmod q\),
\(\chi(w)=\chi(-1)\overline{\chi(v)}\). Hence the real sum on these two
anchors cancels identically for \(\chi(-1)=-1\).
Since \(q=3\bmod4\), the even characters are precisely the characters
of odd order dividing \(m\), and all nonprincipal ones have order
at least \(z>X^\theta\). Orthogonality on the quotient yields
\[
 P=\sum_{{\cal T}_X}\frac1m\left(1+
 \sum_{\substack{\chi\ne1\\\mathrm{ord}(\chi)\mid m}}\chi(v)\right).
\]
Its principal reference \(M=\sum_{{\cal T}_X}1/m\gg X/\log^4 X\).
This does not bound the signed nonprincipal sum from below.

## 3. Use maximal odd order only: exact normalized Ramanujan score

For any unit \(v\bmod q\) let
\[
 R_q(v)=\frac{1}{\varphi(m)}
          \sum_{\mathrm{ord}(\chi)=m}\chi(v).
\]
This is a real rational number. In the cyclic quotient
\(\mathbb F_q^\times/\{\pm1\}\) of order \(m\), let \(h\) be the order
of the class of \(v\) (equivalently, the order of \(v^2\)).
Writing that class as \(g^j\) for a generator \(g\),
\[
  R_q(v)=\frac{c_m(j)}{\varphi(m)}
        =\frac{\mu(h)}{\varphi(h)},\qquad h=m/\gcd(m,j).
\]
The Ramanujan identity follows by inserting the Möbius indicator for
\(\gcd(k,m)=1\) into \(\sum_k e(kj/m)\); it also follows prime power
by prime power: for \(\ell^a\mid m\) the normalized local sum is \(1\)
if the component of \(h\) equals 1, \(-1/(\ell-1)\) if it equals
\(\ell\), and 0 otherwise. Multiplying proves the formula including
repeated factors of \(m\). All characters actually used in \(R_q\)
have order exactly \(m\asymp X\).
A success is exactly \(h=1\), in which case \(R_q=1\).

Write \(S_j(X)=\sum_{{\cal T}_X} R_q(v)^j\). There is no assumption of
randomness in these sums.

### Theorem A (one-sided signed fifth moment)

\[
 \boxed{P(X)\ \ge\ S_5(X)-O(X^{-2/5}).}
\]
Indeed a nonhit can contribute positively to \(S_5\) only when
\(\mu(h)=1\), so \(h>1\) has at least two distinct prime factors
\(\ge z\). Then \(0<R_q(v)\le(z-1)^{-2}\).
The total positive nonhit contribution is at most
\(|{\cal T}_X|(z-1)^{-10}\ll X^{2-10(6/25)}=X^{-2/5}\).
Negative terms only decrease the sum. This is a one-sided estimate;
we have not shown that the negative terms cancel. In particular
\(S_5(X)\ge X^{1/400}\) on arbitrarily large scales would give
\(A(4X^2+1)\gg X^{1/400}\), hence a limsup exponent at least
\(1/800>0.001\). This is sufficient, **not proved**.

Also, with \(b=(z-1)^{-2}<1\), the pointwise polynomial
\((R^3-bR^2)/(1-b)\) equals 1 on hits and is nonpositive on every
nonhit. Consequently \(P\ge(S_3-b S_2)/(1-b)\) exactly.

### Theorem B (eighth moment rounds to the exact count)

\[
 \boxed{S_8(X)=P(X)+O(X^{-1/75}),\quad S_8(X)\ge P(X).}
\]
An elementary fixed-residue bound needed for the proof is uniform:
for any nonzero residue \(a\bmod q\), there are \(O(q^{2/3})\)
indices \(0\le n<q\) with \(n!\equiv a\bmod q\).
Order those indices. Consecutive gaps \(d>H=\lceil q^{1/3}\rceil\)
number at most \(q/H\). For any shorter gap \(d\), the starting index
satisfies \(\prod_{j=1}^d(n+j)-1=0\bmod q\); a nonzero polynomial
of degree \(d\) has at most \(d\) roots. Summing over \(d\le H\)
gives \(O(H^2+q/H)\), as claimed.

The quotient has exactly \(\varphi(h)\) classes of order \(h\),
each with two representatives. Hence the number of candidate
endpoints yielding this order is \(O(q^{2/3}\varphi(h))\).
For \(h>1\), \(\varphi(h)\ge z-1\), and there are at most
16 divisors of \(m\). Consequently the nonhit eighth-moment
contribution at a modulus is bounded by
\[
  O(q^{2/3})\sum_{h\mid m,\ h>1}\varphi(h)^{-7}
       \ll q^{2/3}(z-1)^{-7}.
\]
Summing over even at most \(2X\) moduli yields
\(O(X^{5/3-7(6/25)})=O(X^{-1/75})\).
For sufficiently large \(X\), rounding \(S_8(X)\) to the nearest
integer recovers the exact number of successful triples. This gives
a specific analytic target in maximal-order character moments,
rather than treating lower-order character sums as a surrogate for
the exact factorial target. It is not necessarily faster computationally.


### Principal Fourier reference for the fifth moment

This reference is an exact group average, not an expectation justified
for the actual factorial residues. By the order formula,
\[
 \frac1m\sum_{u\in\mathbb F_q^\times/\{\pm1\}}R_q(u)^5
 =\frac1m\sum_{h\mid m}\frac{\mu(h)}{\varphi(h)^4}
 =\frac1m\prod_{\ell\mid m}\left(1-(\ell-1)^{-4}\right).
\]
Thus the principal term in the factorial fifth moment is
\(M_5=\sum_{{\cal T}_X}m^{-1}\prod_{\ell\mid m}(1-(\ell-1)^{-4})
=(1+O(X^{-24/25}))M\gg X/\log^4X\).
The analogous reference for \(S_8\) is
\(m^{-1}\prod_{\ell\mid m}(1+(\ell-1)^{-7})\).
The signed fifth moment suffices for a negative answer if its
nonprincipal sum exceeds \(-M_5+X^{1/400}\) on arbitrarily large
scales. The positive principal term by itself gives no such inequality.

## Scope and next target

The supply theorem and algebraic moment reductions apply on all
sufficiently large scales without assuming the sought correlations.
They do not give a lower bound for \(S_5\) or \(S_8\).
The moment expansion can contain lower-order *products* of maximal-order
characters, so eliminating low-order characters from the **score** does
not automatically eliminate them from a moment estimate. A proof of
\(S_5(X)\ge X^{1/400}\) along unbounded scales would now be sufficient,
or alternatively a positive-power lower bound for \(S_8\).
This remains the genuinely open arithmetic step. The standard
external analytic theorems in section 1 are cited, not formalized
in Lean. The included Lean module verifies the exact reflected-anchor
criterion and the finite signed-moment inequalities; the independent
integer audit checks the Ramanujan formula and the identities on small
fields. Finite tests are not evidence of an asymptotic theorem.
