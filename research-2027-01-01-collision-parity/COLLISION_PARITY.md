# Collision parity, inverse-pair rank and binary recovery of actual hits

Erdős #1073 · 1 January 2027 · Partial reduction, not a resolution.

This develops the optional rank-parity observation in PR #38 into
a smaller matrix criterion and an exact binary reconstruction of
the hit count. It also removes the rough-modulus restriction for
this route and proves a power lower bound on the number of moduli
with **large collision rank**. Large rank need not be odd; the
required odd-rank lower count remains open.

## 1. Prime-anchor inputs without roughness

Take primes \(X<q\le2X\) with \(q=3\bmod4\); here there is **no**
restriction on the least prime divisor of \((q-1)/2\).
Set \(m=(q-1)/2\), let
\(H=\lceil4X^\eta\rceil\) with \(\eta=4/7+1/1000\), and take odd
\(1\le k\le H\) for which \(p=m-k+1\) and \(r=m+k+1\) are primes.
Let \(K_q\) denote this list and \(T=\sum_q|K_q|\).
The verified Baker–Harman binary estimate and tiling in PR #39
apply without roughness. The prime number theorem in the
progression \(3\bmod4\) gives \(\gg X/\log X\) moduli.
After removal of \(O_A(X/\log^A X)\) exceptions, each still has
\(\gg H/\log^2 X\) central orbits, so
\[
                        T\gg X H/\log^3 X. \tag{1}
\]
As before, the quotient \(G_q=\mathbb F_q^\times/\{\pm1\}\) has
odd order \(m\). Let \(u_k=[(2k-1)!!/2^k]\).
Canonical central Wilson reflection supplies the two **actual**
quotient classes \(u_k,u_k^{-1}\) and success iff \(u_k=1\).
Let \(P_q\) count successes at this modulus.

## 2. Two binary matrices: rank parity exactly detects a hit

Form the full list containing both endpoints of every orbit,
with multiplicity (length \(2|K_q|\)). Let
\(f_q(u)\) be its multiplicities and \(D_q\) its number of nonempty classes.

The full equality matrix over \(\mathbb F_2\) has entry 1
precisely when the two endpoint classes are equal.
After permuting rows and columns it is block diagonal, one all-ones
block for each nonempty class. Its rank is therefore exactly \(D_q\).
Inversion pairs all classes except 1, and the full reflected list is
inversion invariant. So
\[
                  D_q\ {\rm odd}\ \Longleftrightarrow\ P_q>0. \tag{2}
\]
This formal observation appeared in PR #38; here is a smaller
matrix criterion which uses the short rational products directly.

Index rows and columns only by \(K_q\). Define the inverse-collision
matrix
\[
                 B_q(i,j)=[u_i u_j=1] \quad\text{over }\mathbb F_2.
\]
Write \(S_q\) for the set of occupied classes on this one-sided list.
The nonzero rows associated to a given \(u\in S_q\) are identical and
supported exactly on the class \(u^{-1}\). Distinct such row labels
have disjoint nonempty supports and hence are linearly independent
over any field. Thus
\[
 \operatorname{rk}B_q=|S_q\cap S_q^{-1}|,\qquad
 D_q=|S_q\cup S_q^{-1}|,\qquad
 D_q-\operatorname{rk}B_q=2(|S_q|-|S_q\cap S_q^{-1}|).
\]
In particular
\[
 \boxed{\operatorname{rk}_{\mathbb F_2} B_q\ {\rm odd}
             \ \Longleftrightarrow\ P_q>0.} \tag{3}
\]
The two rank parities are identical. Unlike the trace test, this
detects even positive \(P_q\) as well as odd \(P_q\).
Every entry of \(B_q\) uses only a short integer product:
writing \(A_k=(2k-1)!!\),
\[
 B_q(i,j)=1\quad\Longleftrightarrow\quad
      q\mid A_i A_j-2^{i+j}\quad\text{or}\quad
      q\mid A_i A_j+2^{i+j}.
\]
The integers are nonzero (odd product versus an even power of 2).
There is no character-order or multiplier averaging in (3).
It is an exact equivalence, not a parity-distribution theorem.

## 3. Recover all central hits from parity of collision counts

For any positive integer \(j\) let
\[
       C_j(q)=\sum_{u\in G_q}\binom{f_q(u)}{j}.
\]
This is the number of j-element subsets of the **indexed** full list
with identical quotient values, so repeated values are counted with
their original distinct indices. The class multiplicities satisfy
\(f_q(u)=f_q(u^{-1})\), and \(f_q(1)=2P_q\).
Pairing the inverse classes gives the exact congruence
\[
                \boxed{C_j(q)\equiv\binom{2P_q}{j}\pmod2.} \tag{4}
\]
There are two useful interpretations.

* The parity polynomial \(\sum_{j\ge1} C_j(q)t^j\) over
  \(\mathbb F_2\) equals \((1+t)^{2P_q}-1\).
  If all nonconstant coefficients vanish then \(P_q=0\).
  Otherwise its degree is exactly \(2P_q\). This is an exact
  reconstruction from collision parity, not a heuristic.
* In characteristic 2, the identity
  \((1+t)^{2P_q}=(1+t^2)^{P_q}\) gives zero for every odd \(j\).
  Writing \(P_q\) in binary, \((1+t)^{P_q}\) is the product over
  the nonzero binary digits \(s\) of \(1+t^{2^s}\).
  Distinct sums of these powers are unique, so
  \[
       P_q=\sum_{s\ge0} 2^s\bigl(C_{2^{s+1}}(q)\bmod2\bigr). \tag{5}
  \]
  In particular \(C_2(q)\bmod2=P_q\bmod2\). The binary identity
  is elementary; the supplied Lean proof verifies the underlying
  weighted inversion parity, the two-element case and the
  highest-degree reconstruction.

Every equality in such a subset can be tested using relative
factorial products over intervals between the indices. Specifically,
for \(a<b\) in the full reflected index list, equality modulo signs
is exactly \(\prod_{l=a+1}^{b}l\equiv\pm1\bmod q\).
This formulation does not require the absolute factorial phase
and explains why cross-half products, not only within-half ratios,
contain the missing information. It does not make the arithmetic
parity problem easy.

## 4. A power lower bound for large ranks, but not for odd ranks

The collision estimate of PR #38 did not require roughness.
For the one-sided class multiplicities \(g_q(u)\),
\[
 E=\sum_q\sum_u g_q(u)^2\ll XH+H^3\ll H^3. \tag{6}
\]
Indeed a collision \(u_i=u_j\), \(i<j\), requires \(q\) to divide
one of the two integers
\(\prod_{l=i+1}^j(2l-1)\pm2^{j-i}\), whose logarithmic sizes are
\(O((j-i)\log X)\). Thus there are \(O(j-i)\) such moduli
\(q>X\); adding all pairs and diagonals proves (6).
As \(H^2>X\), the displayed simplification follows.

Cauchy–Schwarz across all occupied lower-side classes gives
\[
 T^2\le E\,\sum_q |S_q|\le E\,\sum_q D_q.
\]
Combining (1) and (6),
\[
                   \sum_q D_q\gg \frac{X^2}{H\log^6 X}. \tag{7}
\]
Since \(1-\eta>2/5\), the total contribution of all moduli
with full equality rank \(D_q<X^{2/5}\) is at most \(2X^{7/5}\),
which is asymptotically smaller than (7).
On the remaining moduli we have \(D_q\le2H\), so
\[
 \#\{q:\ D_q\ge X^{2/5}\}
       \gg \frac{X^2}{H^2\log^6 X}
       \gg \frac{X^{\,6/7-2/1000}}{\log^6 X}. \tag{8}
\]
This is a genuine unconditional power lower bound for the number
of moduli with a large **full equality matrix rank**. It is not
a bound for the number with odd rank, nor a bound for the rank
of the cross matrix \(B_q\). Even a large rank may be even.

## 5. Precise remaining parity target

A polynomial lower count for odd ranks in (3), e.g.
\(\#\{q:\operatorname{rk} B_q\ {\rm odd}\}\ge X^{1/400}\)
on arbitrarily large scales, suffices for a negative answer to
#1073 with limsup exponent at least \(1/800\).
Each such modulus supplies a genuine product below \(4X^2+1\),
and products at different moduli are distinct since \(q\) is
their larger prime. Alternatively, the parity of the global
collision counts in (5) could give a lower bound for
\(\sum_q P_q\) without insisting on one hit per modulus.

We have neither an odd-rank distribution bound nor a lower bound for
any of the required binary digits. The even-orbit structure alone
does not determine the rank parity. The new exact reconstruction and
large-rank magnitude bound do not solve the parity problem.
For example a symmetric list containing only inverse pairs of
nonidentity classes can have very large rank and yet no hit.

The included Lean file verifies the inversion-pair parity, occupied
class and histogram congruences, binomial pair-count parity and
the highest-degree reconstruction. The elementary rank-equals-
number-of-classes block proof, the binary digit derivation and the
analytic supply and energy estimates above are written proofs, not
Lean-formalized in this file. The integer audit verifies the two
matrix ranks and parity reconstruction; it adds no new finite
witness claim.
