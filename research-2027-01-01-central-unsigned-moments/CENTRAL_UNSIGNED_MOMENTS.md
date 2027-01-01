# Canonical central phase and unsigned fourth/sixth moments

Erdős #1073 · 1 January 2027 · Partial reduction, not a resolution.

The fixed target is now expressed on a sublinear central window using
actual anchored short products, not a freely chosen multiplier.
Combining the rough moduli of PR #36, the almost-equal-prime Goldbach
theorem and an integer-product collision bound across moduli gives
a new **unsigned** fourth-moment and sixth-moment criterion. In
particular, the spurious fourth-moment contribution is smaller by a
power of X than its principal Fourier reference. No positivity of a
signed fifth moment is required. We do not prove the necessary lower
bound for the actual unsigned moment.

## 1. Unconditional central prime-anchor supply

Set \(\theta=6/25\), \(\eta=63/100\),
\(z=2X^\theta\), \(H=\lfloor X^\eta\rfloor\).
Use the moduli of PR #36:
\[
 {\cal Q}_X=\{X<q\le 2X:q\ \text{prime},\ q=3\bmod4,\
       P^-((q-1)/2)\ge z\}.
\]
That sieve proof gives \(|{\cal Q}_X|\gg X/\log^2 X\) and for
\(m=(q-1)/2\) gives \(\tau(m)\le16\). Restrict to central orbits
\[
  1\le k\le H,\quad k\ {\rm odd},\qquad
  p=m-k+1,\quad r=m+k+1,\qquad p,r\text{ prime}.
\]
Write \({\cal K}_q\) for the set of such \(k\). Then \(p+r=q+1\),
the anchors are distinct and below \(q\) for all sufficiently large
\(X\), and their factorial indices \(m-k,m+k\) are even since \(m\) is odd.

We have the unconditional supply
\[
       T=\sum_{q\in{\cal Q}_X}|{\cal K}_q|
          \gg X H/\log^4 X. \tag{1}
\]
Indeed Coppola and Laporta, *On the representation of even integers
as sum of two almost equal primes*, Rend. Sem. Mat. Univ. Pol.
Torino 53(3) (1995), Theorem 1 and Corollary
([original PDF, p. 246](https://www.giovannicoppola.name/files/articoli/8_giovanni_coppola_number_theory_seminar_politecnico_torino_245.pdf)),
prove the weighted almost-all Goldbach asymptotic in a window of width
\(U>X^{5/8+\epsilon}\) about half of an even number in \([X,2X]\),
outside \(O_A(X/\log^A X)\) exceptions for arbitrary fixed \(A\).
Here \(H=X^{0.63+o(1)}>X^{5/8+\epsilon}\) for small fixed
\(\epsilon>0\). The binary Goldbach singular series is bounded
below on even numbers, so the weighted count is \(\gg H\).
Prime-power terms are \(O(X^{1/2}\log^3 X)=o(H)\); dividing by
\(O(\log^2 X)\) and removing the duplicate ordering gives
\(\gg H/\log^2 X\) prime pairs at every nonexceptional modulus \(q\)
with even number \(q+1\). A possible endpoint outside the range
costs \(O(1)\). The center \(m+1\) is even (and \(>2\)),
so every pair of odd primes has odd \(k\) and is counted.
Remove the \(O_A(X/\log^A X)\) exceptional \(q+1\)'s with \(A>2\).
A positive proportion of the sieve lower bound survives, proving
(1). This theorem is used as an external analytic input, not
Lean-formalized, and does not rely on pointwise binary Goldbach.

## 2. Canonical phase by the actual central factorial

Put \(A_k=(2k-1)!!=\prod_{j=1}^k(2j-1)\) and
\(v_k=A_k/2^k\) in \(\mathbb F_q^\times\).
Here \(2H<q\), so all factors are units.
Wilson gives
\[
 (m!)^2=(-1)^{m+1}=1,\qquad
 2^k(m+k)!=m!A_k\pmod q .
\]
The second identity follows by reducing \(2(m+j)\) to \(2j-1\).
In the odd cyclic quotient \(G_q=\mathbb F_q^\times/\{\pm1\}\)
these identities give the **actual**, not averaged, classes
\[
 [m!]=1,\qquad [(m+k)!]=[v_k],\qquad [(m-k)!]=[v_k]^{-1}.
\]
Thus we use the central factorial to fix the phase within a
sublinear window. The reflection/norm mechanism was already in
HalfCenter1073; the new combination is the unconditional window
supply, exact primitive score there, and global collision-moment
bound below. There is no assumption that the original
phase is typical among the shifted multipliers in PR #37.

A central success is \(v_k=1\) or \(-1\), or equivalently that
the class of \(v_k\) has order \(h=1\). Exactly one of the reflected
endpoint factorials equals \(-1\bmod q\); Wilson at its prime anchor
gives \(pq\mid(p-1)!+1\) or \(rq\mid(r-1)!+1\).
Different central successful orbits give distinct products:
the larger prime determines \(q\), the smaller prime determines its
complementary anchor. Let \(P_c(X)\) count these successes.
Then \(A(4X^2+1)\ge P_c(X)\).

Use the normalized primitive odd-order Ramanujan score from PR #36:
\[
 R_q(v)=\frac{1}{\varphi(m)}
          \sum_{\operatorname{ord}(\chi)=m}\chi(v)
        =\frac{\mu(h)}{\varphi(h)},\qquad h=\operatorname{ord}_{G_q}([v]).
\]
It is unchanged by taking inverses. In particular the actual central
moment is the moment of \(A_k/2^k\) with **no** variable phase or long
factorial beyond the known midpoint, and all scores are real.

## 3. Sum of collision energies across distinct moduli

Define the class multiplicities and their energy
\[
 f_q(u)=\#\{k\in{\cal K}_q:[v_k]=u\},\qquad
 E=\sum_{q\in{\cal Q}_X}\sum_{u\in G_q}f_q(u)^2 .
\]
We prove the unconditional bound
\[
                      \boxed{E\ll XH+H^3\ll H^3.} \tag{2}
\]
For \(1\le i<j\le H\), let \(d=j-i\) and
\[
 B_{i,d}=\prod_{t=i+1}^{i+d}(2t-1).
\]
A collision \([v_i]=[v_j]\) at any selected modulus requires
\(q\mid B_{i,d}-2^d\) or \(q\mid B_{i,d}+2^d\).
These two integers are independent of \(q\), and nonzero: the product
is odd while \(2^d\) is even. Each has logarithmic size
\(O(d\log(2H))\). Since \(q>X\), at most \(O(d)\) different such
prime moduli can divide the product of the two integers.
This statement even counts noncandidate \(i,j\), so restricting to
\({\cal K}_q\) cannot increase the count. The off-diagonal ordered
collisions over all q are therefore at most
\(O(\sum_{d=1}^{H-1}(H-d)d)=O(H^3)\).
The diagonal term is at most \(2XH\); because \(\eta>1/2\),
it is also \(O(H^3)\). This proves (2). The key point is that
the short normalized products have integer ratio tests independent
of the modulus, **and** the midpoint supplies their actual absolute
quotient phase.

## 4. Power savings for unsigned moments at the exact phase

For even \(s\) write
\[
 U_s(X)=\sum_{q\in{\cal Q}_X}\sum_{k\in{\cal K}_q}R_q(v_k)^s .
\]
This is nonnegative, and each true hit contributes 1. The nonhit
contribution can be bounded globally rather than modulus by modulus.
For \(h>1\) we have \(\varphi(h)\ge z-1\), and there are exactly
\(\varphi(h)\) quotient classes of order \(h\). Since \(\tau(m)\le16\),
\[
 \sum_{q\in{\cal Q}_X}\sum_{u\ne1}|R_q(u)|^{2s}
   \le \sum_{q\in{\cal Q}_X}
                   \sum_{\substack{h\mid m\\h>1}}\varphi(h)^{1-2s}
   \ll X(z-1)^{-(2s-1)} .
\]
Cauchy–Schwarz across the actual multiplicities \(f_q(u)\) and the score
weights, together with (2), gives
\[
 \boxed{
 0\le U_s(X)-P_c(X)
     \ll \bigl(H^3 X (z-1)^{-(2s-1)}\bigr)^{1/2}
     \ll X^{(3\eta+1-(2s-1)\theta)/2}.
 } \tag{3}
\]
No randomness of factorials, no phase averaging and no unproved
factorization hypothesis occurs in this estimate.

For \(\eta=63/100,\theta=6/25\) the concrete consequences are
\[
 \begin{aligned}
 U_4(X)&=P_c(X)+O(X^{121/200}),\\
 U_6(X)&=P_c(X)+O(X^{1/8}),\\
 U_8(X)&=P_c(X)+O(X^{-71/200}).
 \end{aligned}
\]
Hence, for example, either of these **open sufficient bounds**
along arbitrarily large scales would give a negative answer:
\[
          U_4(X)\ge X^{31/50}
       \quad\text{or}\quad
          U_6(X)\ge X^{13/100}.
\]
In the first case \(P_c(X)\gg X^{31/50}\), because
\(31/50=124/200>121/200\), giving a limsup exponent
at least \(31/100\) for \(A(x)\). In the second the exponent is
at least \(13/200=0.065\). A weaker positive surplus over the
nonhit term would also suffice. Neither lower bound is proved.

For context, the exact **uniform-group** principal coefficient of
the fourth moment is
\[
 \frac1m\sum_{u\in G_q}R_q(u)^4
  =\frac1m\prod_{\ell\mid m}(1+(\ell-1)^{-3}).
\]
By (1) its total reference size is \(\gg H/\log^4 X\).
This is larger by a power than \(X^{121/200}\), since
\(\eta=126/200\). But the reference is not a justified estimate of
the actual \(U_4\); the remaining nonprincipal contribution might
cancel it. Showing that the actual fourth moment exceeds
\(X^{31/50}\) is the new analytic objective. The unsigned statistic
reduces the degree from the signed fifth moment and has a power
margin over the quantified spurious contribution.


### Optimizing the two exponents

The proof of (3) works for any fixed \(1/5<\theta<1/4\) and
\(\eta>5/8\) with \(\eta<1\). For each such \(\theta\), simply
run the rough-modulus lower linear sieve at a fixed level exponent
strictly between \(2\theta\) and \(1/2\); the number of prime factors
of \(m\) remains at most four. The Coppola–Laporta theorem gives
(1) at every \(\eta>5/8\). Taking
\(\eta=5/8+\epsilon,\theta=1/4-\epsilon\) with small fixed
\(\epsilon>0\), (3) has nonhit exponents
\[
  s=4:\ 9/16+5\epsilon,\qquad
  s=6:\ 1/16+7\epsilon,\qquad
  s=8:\ -7/16+9\epsilon .
\]
For example, \(\epsilon=1/1000\) reduces the sufficient unsigned
sixth-moment target to \(U_6(X)\ge X^{3/40}\) along unbounded scales,
still with the unconditional principal reference of order
\(X^\eta/\log^4 X\).

A further possible optimization uses the sharper almost-equal-prime
result of Jia and Mikawa **as reported** in Coppola–Laporta, p. 246,
equation (1.2): nearly all even \(n\in(2P,2P+U)\) have
\(\gg U/\log^2 P\) prime pairs in the displayed intervals with
\(U=P^{7/12+40\varepsilon}\). Tiling dyadic intervals with these
intervals of comparable length would supply (1) for every fixed
\(\eta>7/12\) (constant window factors are harmless). The original
Jia paper, *Three primes theorem in a short interval (VII)* (1994),
[DOI](https://doi.org/10.1007/BF02582033), is paywalled in the
available source and its internal lower-bound statement has not
been independently inspected here; we record this sharpening
separately instead of using it for the fully checked supply above.
With this reported input one could take
\(\eta=7/12+\epsilon,\theta=1/4-\epsilon\) and the nonhit
exponent for the sixth moment becomes \(7\epsilon\).
For \(\epsilon=1/10000\) the **unsigned** sixth-moment lower bound
\(U_6(X)\ge X^{1/400}\) would then suffice for the original
\(1/800\) limsup-exponent target. The lower bound itself remains
entirely open.

### Optional exact parity criterion from the same collision data

On the full reflected central list, counted with both endpoints,
let \(D_q\) be the number of nonempty quotient classes. Because \(G_q\)
has odd order, each class other than the identity has a distinct inverse
class. The reflection pairs them with equal multiplicity. Therefore
\(D_q\) is **odd if and only if** at least one central orbit is a hit.
In fact the histogram of positive multiplicities has exactly one odd
histogram entry, at multiplicity \(2P_c(q)\), when any hit exists, and
all entries are even otherwise. This also recovers the exact local
hit count using only the equality partition of actual short products.
The binary matrix of equal quotient classes has one all-ones block per
class, hence rank over \(\mathbb F_2\) precisely \(D_q\). An odd-rank
lower-count result on \(X^\delta\) different moduli for any fixed
\(\delta>0\) would suffice to refute; no such parity distribution
is currently obtained.

## Scope

All supplied prime-anchor triples are actual prime inputs, at the exact
phase, and the collision estimate (2) is elementary. Only the displayed
classical sieve/Goldbach theorems are external analytic inputs.
The included Lean file verifies the midpoint square identity and
the algebraic/nonvanishing short-ratio criteria used by (2).
It does not formalize the analytic inputs or establish the
open moment lower bound. The integer audit verifies the normalization
and ratio identities on small fields; it adds no new finite witness claim.
