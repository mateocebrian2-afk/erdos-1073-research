# Verified 4/7 central supply and sixth-moment resonances

Erdős #1073 · 1 January 2027 · Partial reduction.

This strengthens PR #38 using a checked primary source, not the
previously uninspected Jia (VII) lower-bound statement. The exact
canonical central sixth moment now rounds to the number of real
successful prime-anchor orbits at all sufficiently large scales.
We also identify the correct principal resonance in the sixth-moment
expansion. The **positive-power lower bound for the actual moment
remains open**.

## 1. Baker–Harman binary lower bound inside their ternary proof

The original article R. C. Baker and G. Harman, *The three primes
theorem with almost equal summands*, Phil. Trans. R. Soc. Lond. A 356
(1998), 763–780, [DOI](https://doi.org/10.1098/rsta.1998.0184),
was inspected in the [publisher full text](https://www.researchgate.net/publication/243687189_The_three_primes_theorem_with_almost_equal_summands).
The relevant input is **not** simply its ternary theorem. It is the
binary lower estimate in its proof, pp. 763–765 and 779:

For fixed \(4/7<\eta<7/12\), large \(N\), \(Y=N^\eta\), the paper
uses the prime interval \(I=[N/3-Y,N/3]\) and the target interval
\(J=[2N/3-Y,\,2N/3-Y/2]\).
The lower/upper prime sieve functions \(A_0,A_1,B_0,B_1\) satisfy
the vector sieve inequality (1.4) for the product of prime indicators.
Theorem 1.2 gives (1.5) for each of the three relevant products of
sieve functions with at most \(O_A(Y(\log N)^{-A})\) exceptional
even targets in \(J\), for arbitrary fixed \(A\). Section 3 confirms
that these three pairs of functions have the hypotheses of Theorem 1.2.
The density gap computed at the end of that section is strictly
positive: its lower estimate from the given constants is
\(1/4-2.32\cdot0.02>1/5\). The binary representation count is therefore
\(\gg_\eta Y/(\log N)^2\) for the remaining even targets \(s\in J\),
since \(2N/3-s\ge Y/2\) and the Goldbach singular series is bounded
below on even targets. The \(O(1/\log N)\) errors in (1.5) are harmless
against this fixed density gap.

All these representations have both primes within \(Y\) of \(s/2\).
To get a dyadic window \([X,2X+1]\), choose odd \(N\) in
\([X,4X]\) with gaps of order \(X^\eta/10\). The corresponding intervals
\(J\) overlap and cover the required target window for large \(X\):
their left endpoints increase by at most the spacing of \(N\), while
their lengths are at least \(X^\eta/2\).
There are \(O(X^{1-\eta})\) intervals. Summing the exceptional estimates
gives \(O_{A,\eta}(X/\log^A X)\) exceptions on \([X,2X+1]\).
All representations counted stay within
\(H=\lceil4X^\eta\rceil\) of \(s/2\).

This directly supplies the stronger binary input used below.
It does not require the correctness of any recent conditional
Goldbach preprint or the Riemann hypothesis. The published sieve
and Dirichlet polynomial arguments are classical external inputs,
not proved in Lean here.

## 2. Exact sixth-moment rounding with the stronger supply

Choose
\[
  \eta=4/7+1/1000,\qquad
  \theta=1/4-1/1000,\qquad z=2X^\theta,\quad H=\lceil4X^\eta\rceil.
\]
Use the rough prime moduli
\(X<q\le2X,\ q\equiv3\bmod4,\ P^-((q-1)/2)\ge z\).
The lower linear sieve from PR #36 works with any fixed level
exponent strictly between \(2\theta\) and \(1/2\) (e.g. 0.499),
so there are \(\gg X/\log^2 X\) such moduli; \(\Omega((q-1)/2)\le4\).

For each modulus put \(m=(q-1)/2\); as before take odd
\(1\le k\le H\) for which \(p=m-k+1\) and \(r=m+k+1\) are primes.
Call this list \({\cal K}_q\).
Since \(q+1\) is even and its half \(m+1\) is even, every
representation by two primes near its center yields two distinct
odd primes, hence exactly one such \(k\) per unordered pair.
Apply section 1 to \(q+1\) and remove
\(O_A(X/\log^A X)\) bad targets, \(A>2\). Consequently
\[
               T=\sum_q|{\cal K}_q|\gg XH/\log^4 X.
\]
All are genuine prime inputs.

Retain the **exact** central phase from PR #38.
For \(v_k=(2k-1)!!/2^k\bmod q\), put
\(R_q(v_k)=\mu(h)/\varphi(h)\) with \(h\) its order in
\(\mathbb F_q^\times/\{\pm1\}\) of order \(m\).
Let \(P_c\) count the actual successful central orbits \(h=1\),
and \(U_s=\sum_{q,k\in{\cal K}_q}R_q(v_k)^s\).

The collision proof in PR #38 still applies:
for distinct \(i,j\le H\), a collision modulo signs forces \(q\)
to divide one of the two nonzero integers
\(\prod_{l=i+1}^j(2l-1)\pm2^{j-i}\), of logarithmic size
\(O((j-i)\log X)\), so at most \(O(j-i)\) large prime moduli.
Summation gives \(E=\sum_{q,u}f_q(u)^2\ll H^3\)
because \(H^2>X\); the \(f_q\)'s count the quotient classes.
Cauchy–Schwarz bounds the false contribution to every even moment by
\[
     0\le U_s-P_c\ll (H^3 X(z-1)^{-(2s-1)})^{1/2}.
\]

The crucial exponents are now
\[
 \begin{aligned}
 U_4&=P_c+O(X^{341/700}),\\
 U_6&=P_c+O(X^{-19/1750}).
 \end{aligned}
\]
Indeed \((3\eta+1-7\theta)/2=27/56+5/1000=341/700\),
and \((3\eta+1-11\theta)/2=-1/56+7/1000=-19/1750\).
Thus the **unsigned sixth moment** is within \(o(1)\) of the real
hit count \(P_c\) on all sufficiently large scales. This closes
the uncertain short-window input of PR #38 by using a stronger
verified source. In particular either open lower bound
\[
    U_6(X)\ge X^{1/400}\quad\text{or}\quad U_4(X)\ge X^{1/2}
\]
along unbounded scales would imply a negative answer to Erdős #1073.
The former gives the desired exponent \(1/800=0.00125\);
the latter gives exponent \(1/4\). Neither bound is established.

## 3. Exact sixth-order Fourier weights: isolate resonances before estimation

Label the quotient group by \(\mathbb Z/m\), and its characters
by \(t\in\mathbb Z/m\). Let \(C=\{t:(t,m)=1\}\),
\(L_c=\varphi(m)\) (not the logarithm \(L\) in section 1).
The normalized primitive score is
\(R(j)=L_c^{-1}\sum_{a\in C}e(aj/m)\), real because \(C=-C\).
Its sixth power expands as
\[
 R(j)^6=\sum_{t\bmod m} w_m(t)e(tj/m),\qquad
 w_m(t)=L_c^{-6}\#\{a_1+\cdots+a_6=t\bmod m: a_i\in C\}.
\]
Thus all Fourier weights are nonnegative and sum to 1.
They can be computed exactly. For each prime power \(\ell^a\mid m\)
the count of six nonzero residues of \(\mathbb Z/\ell\) having a
prescribed target is
\[
 \begin{cases}
 ((\ell-1)^6+(\ell-1))/\ell,&t=0\bmod\ell,\\
 ((\ell-1)^6-1)/\ell,&t\ne0\bmod\ell .
 \end{cases}
\]
For a proof let \(a_j,b_j\) be the number of j-tuples with respective
zero target or a given nonzero target. Multiplication by a nonzero
residue permutes the tuples, so the latter count is independent
of the target. Splitting on the last entry gives
\(a_{j+1}=(\ell-1)b_j,\ b_{j+1}=a_j+(\ell-2)b_j\),
with \(a_0=1,b_0=0\). Then
\(a_j+(\ell-1)b_j=(\ell-1)^j,\ a_j-b_j=(-1)^j\).
These give the displayed formulas without an estimate.
Each tuple mod \(\ell\) has \(\ell^{5(a-1)}\) lifts with the
prescribed sum mod \(\ell^a\): choose five lifts freely and the
last is forced. CRT now gives the exact normalized weight
\[
 w_m(t)=\frac1m\prod_{\ell\mid m}
       \bigl(1+(\ell-1)^{-6}c_\ell(t)\bigr),\qquad
 c_\ell(t)=
    \begin{cases}\ell-1&\ell\mid t,\\-1&\ell\nmid t.\end{cases}
\]
The possible CRT unit relabelings do not affect whether \(\ell\mid t\).
It follows that \(w_m(t)=m^{-1}(1+O(X^{-5\theta}))\)
uniformly for the rough moduli, since at most four factors occur.
The principal contribution to the actual sixth moment is therefore
\[
 M_6=\sum_q |{\cal K}_q|w_m(0)
     =\sum_q |{\cal K}_q|m^{-1}
           \prod_{\ell\mid m}(1+(\ell-1)^{-5})
     \gg H/\log^4 X.
\]
The remaining exact target is the **signed nonprincipal sum**
\[
 U_6-M_6=
 \sum_q\sum_{t\ne0}w_m(t)
       \sum_{k\in{\cal K}_q}\chi_t(A_k/2^k).
\]
Its lower bound greater than or equal to \(-M_6+X^{1/400}\)
would suffice. Positivity of the moment or of the Fourier weights
alone does not prove this inequality.

Finally, in \(|R|^6\) the principal resonance means equality of
the **sums of three character exponents** on the two sides,
not merely equality of the three individual characters up to
permutation. The latter diagonal has at most \(6L_c^3\) tuples
out of \(L_c^6\); its normalized mass is \(O(m^{-3})\) here.
But the full principal resonance has mass \(w_m(0)\asymp m^{-1}\),
two powers larger. Thus a diagonal-only argument would miss almost
all of the principal mass. Non-permutation exact resonances must
be grouped by the exponent sums before estimating the actual
nonprincipal terms. The weights being nearly uniform also explains
why the sixth-moment problem still retains the exact fixed residue,
rather than being a generic cancellation estimate for large
individual characters.

## Verification and limits

The supplied Lean file checks the integer convolution recurrences,
the density-gap arithmetic, the optimized exponents and the uniqueness
of the nearest integer under an error below one half. The analytic
prime-supply theorem is cited, not reproved in Lean. The accompanying
audit checks the sixfold convolution exactly by integer arithmetic,
including nonsquarefree moduli. Neither of these finite checks
supplies a new factorial witness or an asymptotic lower bound.

The positive principal reference is a consequence of known prime-input
supply, not a proof that the actual sixth moment has that size.
The difficult remaining step is the signed aggregate of nonprincipal
character products evaluated at the actual short normalized odd
products. This addendum verifies a previously uncertain external input,
sharpens the permissible error to \(o(1)\), and identifies the needed
resonance grouping; it does not resolve Erdős #1073.
