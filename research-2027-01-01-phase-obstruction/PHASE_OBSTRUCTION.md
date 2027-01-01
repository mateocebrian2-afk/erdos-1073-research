# A phase obstruction for the signed fifth moment

Erdős #1073 · 1 January 2027 · Negative result about a relaxation,
not a bound on the actual count.

In [PR #36](../research-2027-01-01-primitive-moments/PRIMITIVE_MOMENTS.md)
we reduced one sufficient route to a lower bound for the signed fifth
moment \(S_5(X)\) at the rough prime moduli. Here we determine how
much of the arithmetic can be retained without determining its sign.

The new conclusion strengthens the earlier reciprocal comparison
sets in MIXED_OBSTRUCTION.md. The previous comparison did not retain
factorial recurrence. The comparisons below retain the **actual**
ratios throughout each half of the factorial chain, all Wilson
reflection equations, all genuine prime-anchor inputs, and all
within-half multiplicative Fourier magnitudes. Only four recurrence
links need be relaxed. The resulting signed fifth moment can be
small or of order at least \(X/\log^2 X\) depending on the phase.
A second construction retains almost all recurrence links while
giving strong individual character cancellation and zero hits.
Neither comparison is a factorial sequence.

## 1. Four links can change every target hit

Let \(q\equiv3\bmod4\) be prime, \(m=(q-1)/2\) odd, and
\(a_n=n!\bmod q\) for \(0\le n\le2m=q-1\).
All \(a_n\) are units. The exact identities are
\[
 a_{n+1}=(n+1)a_n,\qquad
 a_n a_{2m-n}=(-1)^{n+1},\qquad
 a_0=1,\quad a_{2m}=-1.
\]
Use the prime-anchor orbits \(p+r=q+1\) from PR #36. Each orbit has
exactly one endpoint \(n\) in \(1\le n<m\), with \(n\) even
and \(n+1\) prime; denote those lower endpoints by \(C_q\). The
other endpoint is \(2m-n\). The middle \(m\) is odd, and the endpoints
0 and \(2m\) are not candidate anchors. In the quotient
\(G=\mathbb F_q^\times/\{\pm1\}\) of odd order \(m\), set \(u_n=[a_n]\).
The two endpoint classes are inverse to each other. Success in PR #36
is precisely \(u_n=1\). There are \(K_q=|C_q|\le(m-1)/2<m\) inputs here.

For \(\lambda\in\mathbb F_q^\times\) put
\[
 b_n=
 \begin{cases}
 a_n,&n=0,\ m,\ 2m,\\
 \lambda a_n,&0<n<m,\\
 \lambda^{-1}a_n,&m<n<2m .
 \end{cases}
\]
The following statements are immediate exact algebra:
* \(b_0=a_0,\ b_m=a_m,\ b_{2m}=a_{2m}\).
* \(b_n b_{2m-n}=a_n a_{2m-n}=(-1)^{n+1}\) for **every** \(n\).
* \(b_{n+1}=(n+1)b_n\) for all \(0\le n<2m\) except possibly
  \(n=0,m-1,m,2m-1\). All ratios \(b_j/b_i=a_j/a_i\) for \(i,j\)
  in the same open half are unchanged, irrespective of separation.
* Each within-half character sum changes by one common unit complex
  factor, so its absolute value is identical for every character,
  every subset of that half, and arbitrary fixed weights.
  Within-half multiplicities, their moments and pairwise quotient
  multisets are unchanged.

Write \(c=[\lambda]\in G\). In the lower half the comparison has
hit \(cu_n=1\) only for \(c=u_n^{-1}\). At most \(K_q\) phases are
forbidden. Hence at least \(m-K_q\) allowed phases give **no hits**
on any candidate prime-anchor orbit at this modulus. Conversely,
if \(K_q>0\), choosing \(c=u_{n_*}^{-1}\) for any one candidate
gives at least one formal hit, while preserving all the properties
above. The corresponding class at the upper endpoint is its inverse.

In fact the exact recurrence at any one of the four exceptional links
would force \(\lambda=1\), since each \(a_n\ne0\). The actual factorial
chain has that phase fixed, but none of the within-half magnitudes can
distinguish it. One may also preserve true Wilson endpoints at every
other prime modulus by leaving those sequences unchanged.

## 2. A polynomial separation of the actual target statistic in the relaxation

Use exactly the rough moduli and prime-anchor input lists of PR #36.
For each modulus choose one no-hit phase from section 1. Let
\(\widetilde S_5^{(0)}\) be the fifth moment computed with the comparison
classes \([b_n]\), not with actual factorials. The signed fifth-moment
minorant from PR #36 applies pointwise to **any** input classes in \(G\),
regardless of their factorial origin. If \(h\) is the order of the
class, the score is \(\mu(h)/\varphi(h)\). Since every prime factor of
\(m\) exceeds \(X^{6/25}\), a positive nonhit score needs at least two
distinct prime factors of \(h\). Just as in that proof,
\[
 \widetilde P^{(0)}=0,\qquad
 \widetilde S_5^{(0)}\le O(X^{-2/5}).
\]

For each nonempty modulus, instead choose a phase making some lower
endpoint a hit. For all sufficiently large \(X\) there are
\(\gg X/\log^2 X\) such moduli by the unconditional input-supply
theorem of PR #36. Thus \(\widetilde P^{(1)}\gg X/\log^2 X\).
The fixed-residue factorial bound \(O(q^{2/3})\) from that note
also bounds lower-endpoint quotient-class multiplicities by
\(O(q^{2/3})\) (two representatives). Rotating every such class by
one phase merely permutes these multiplicities. Therefore for
each \(h\mid m\), the total number of lower endpoints of quotient
order \(h\) is \(O(q^{2/3}\varphi(h))\) in either comparison.
For nonhits the total absolute fifth-moment contribution is at most
\[
 O(q^{2/3})\sum_{h\mid m,\ h>1}\varphi(h)^{-4}
       \ll q^{2/3}(X^{6/25}-1)^{-4}.
\]
There are at most 16 divisors of \(m\). Summing this bound over
\(q\le2X\) gives \(O(X^{53/75})\), since
\(5/3-24/25=53/75\). In particular
\[
 \boxed{
 \widetilde S_5^{(0)}\le O(X^{-2/5}),\qquad
 \widetilde S_5^{(1)}\ge\widetilde P^{(1)}-O(X^{53/75})
                   \gg X/\log^2 X.
 }
\]
These two families use the **same prime inputs**, same within-half
ratios, same within-half character magnitudes, same Wilson reflections
and endpoints, and differ from the actual recurrence in at most four
links per modulus. Their formal hit counts and signed moments differ
by a polynomial amount. This establishes that those retained data
alone cannot give the positive lower bound for \(S_5\).

A character magnitude estimate for the actual half-interval values
is not a signed estimate relative to the endpoint \(a_0=1\).
Even an arbitrarily accurate evaluation of every within-half ratio
and every Fourier magnitude, without its absolute phase, cannot
separate the two comparisons.

## 3. Individual cancellation can coexist with zero hits and sparse recurrence defects

For completeness the no-hit comparison can also be chosen with
simultaneous cancellation of **all nonprincipal characters** on every
modulus, without making assumptions about the actual Fourier sums.

Partition \(1,\ldots,m-1\) into consecutive blocks \(B_j\) of sizes
at most \(H\), \(1\le H\le m/2\), and their reflected images in the
upper half. Choose independent \(c_j\) uniformly from the quotient
phases in \(G\) avoiding
\(\{u_n^{-1}:n\in C_q\cap B_j\}\). There are at most
\(k_j=|C_q\cap B_j|\le H\) excluded phases in a block.
Lift the phase to the field, apply it on this block and its inverse
on its reflected block. Keep \(0,m,2m\) unchanged.
Every reflection is exact, no orbit hits, and all recurrence links
inside blocks are exact. At most \(2\lceil(m-1)/H\rceil+2\) links
can fail: the outer, central and interblock boundaries in each half.
Thus their proportion is \(O(1/H)\).

Fix a nonprincipal quotient character \(\chi\) and put
\(A_j=\sum_{n\in C_q\cap B_j}\chi(u_n)\).
The sum over the full comparison anchor list is real:
\[
 Z_\chi=\sum_j Y_j,\qquad
 Y_j=2\Re(c_j^\chi A_j),\qquad |Y_j|\le2k_j.
\]
Here \(c_j^\chi\) denotes \(\chi(c_j)\).
Before forbidding phases, the expectation of the character is zero.
After excluding at most \(k_j\), its absolute expectation is at most
\(k_j/(m-k_j)\). Therefore
\[
 |\mathbb E Z_\chi|\le
 2\sum_j \frac{k_j^2}{m-k_j}\le 4HK_q/m .
\]
Hoeffding's inequality for these independent real variables gives
\[
 \Pr(|Z_\chi-\mathbb E Z_\chi|>t)
 \le 2\exp[-t^2/(8\sum_j k_j^2)]
 \le 2\exp[-t^2/(8HK_q)].
\]
If \(K_q=0\) the sum is zero without a probability estimate. Otherwise,
take \(t=8\sqrt{HK_q\log q}\). A union bound over the at most \(m-1<q\)
nonprincipal characters gives a simultaneous choice satisfying
\[
 \boxed{|Z_\chi|\le 4HK_q/m+8\sqrt{HK_q\log q}
             \quad(\chi\ne1).}
\]
For the plentiful moduli with \(K_q\gg q/\log^2 q\), every fixed
\(0<\alpha<1\) and \(H=\lfloor q^\alpha\rfloor\) yield \(Z_\chi=o(K_q)\)
uniformly, while an \(O(q^{-\alpha})\) proportion of links may fail.
Taking \(\alpha\) small makes the individual Fourier bounds close to
square-root size and still preserves a proportion tending to one
of the complete actual recurrence. This comparison need not preserve
multiplicities across different blocks; section 1 does preserve them
within each full half.

## 4. Actual factorial data: almost every common integer phase has many shifted hits

There is also a positive unconditional asymptotic theorem in the
**shifted** target problem, using the actual factorial values (no
artificial comparisons or independence assumptions). For \(q\in{\cal Q}_X\)
and integer \(b\), put
\[
 F_q(b)=\#\{n\in C_q:b\,a_n\equiv\pm1\bmod q\},\quad
 F(b)=\sum_{q\in{\cal Q}_X}F_q(b),\quad
 \mu_q=2K_q/q,\quad M_b=\sum_q\mu_q .
\]
These periodic functions vanish when \(q\mid b\). Each lower endpoint
has exactly two residue classes of \(b\bmod q\) giving a hit, so the
complete-period mean is \(\mu_q\). The unconditional supply from
PR #36 gives \(M_b\gg X/\log^4 X\). The fixed-residue bound yields
\(\sup_b F_q(b)\ll q^{2/3}\). The actual desired count is \(F(1)=P(X)\).

Let \(I\) be any interval of \(B\) consecutive integers, regardless
of its starting point. For a nonnegative function \(g\) of period \(Q\)
and full-period mean \(\bar g\), the difference between its mean on
\(I\) and \(\bar g\) is at most \(Q\bar g/B\): tile the interval by
complete periods and a remainder whose sum and expected sum both
lie between zero and the complete-period total.
For distinct primes \(q,r\), the Chinese remainder theorem makes
the complete-period mean of \(F_q F_r\) exactly \(\mu_q\mu_r\)
over period \(qr\). Hence their contribution to the finite-interval
second-moment error is at most \(qr\mu_q\mu_r/B\);
summing gives \(O(X^2 M_b^2/B)\).
The diagonal complete-period means satisfy
\(\overline{F_q^2}\ll X^{2/3}\mu_q\); their finite-interval error
sums to \(O(X^{5/3}M_b/B)\). Also
\(\left|\mathbb E_I F-M_b\right|\le 2XM_b/B\).
Expanding the centered second moment therefore gives, for \(B\ge X\),
\[
 \mathbb E_I(F-M_b)^2
    \ll X^{2/3}M_b+X^2M_b^2/B.
\]
By Chebyshev, uniformly in the translate \(I\),
\[
 \frac{\#\{b\in I:F(b)<M_b/2\}}{B}
 \ll X^{-1/3}\log^4 X+X^2/B.
\]
In particular, for any fixed \(\epsilon>0\), on **every** interval of
length \(\lceil X^{2+\epsilon}\rceil\), a fraction \(1-o(1)\) of the
ordinary integer phases has \(\gg X/\log^4 X\) shifted hits. This is
a real lower bound for the shifted congruences, far larger than the
\(X^{1/400}\) target. There is no assertion that these shifted hits are
unshifted composite divisors. The integer \(b=1\) can be in the
exceptional set of every interval and scale.

This differs from merely averaging a Fourier proxy: it directly counts
the shifted target on the actual prime-anchor factorial values.
It emphasizes that the next step must distinguish the fixed phase 1
from the average common multiplier. For the unshifted \(S_5\) this
problem is not ameliorated by extending the range of multiplier
averaging, even when the average has small relative variance.

## 5. Consequence for subsequent work

The actual target \(S_5(X)\ge X^{1/400}\) is unresolved.
These are comparison sequences, NOT counterexamples to Erdős #1073
or witnesses to actual product divisibility.
They explicitly fail the global factorial recurrence at phase
boundaries; with the full recurrence and \(a_0=1\) the sequence
is uniquely fixed.

The constructive implication is to seek a **signed, phase-anchored**
estimate, tracking the boundary factors together with the factorial
character sums. Bounds on individual absolute values, pairwise
ratios within the halves, Wilson reflection and even a recurrence
valid away from a negligible set of links are insufficient as a
standalone criterion. The rough moduli and exact fifth-moment
minorant of PR #36 are retained; there is no new lower bound on
the actual \(S_5\) and no additional finite composite-witness scan.
The Lean modules certify the finite group phase lemmas and the
four-boundary separation; the analytic concentration argument above
is an ordinary proof using Hoeffding, not a Lean theorem.
