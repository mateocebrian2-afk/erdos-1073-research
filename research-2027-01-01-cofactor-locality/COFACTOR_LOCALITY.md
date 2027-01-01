# Wilson cofactors: a local-information obstruction

This is a diagnostic for a change of strategy after PR #40, not a proof of
Erdős #1073 or a claim that the actual Wilson cofactors are random.

Let p be prime, F=(p-1)!, W=(F+1)/p, and let C>1 be fixed.
Write Q_p={q prime : p<q<=p^C} and Z_p(m)=sum_{q∈Q_p}1_{q|m}.
A lower bound for sufficiently many actual W with Z_p(W)>0 would
give admissible products p q below p^(C+1).

## Proposition (indistinguishable local models)
Fix 0<gamma<alpha<1. Set
D=prod_{ell<p prime} ell^floor(gamma*v_ell(F)).
For L=floor(W^alpha/D), consider the integers
m_t=W+D t (1<=t<=L).

For every prime p sufficiently large, these integers all satisfy:
* p m_t ≡ 1 (mod D), the exact known factorial congruence;
* 0<m_t-W<=W^alpha (thus extremely high relative precision);
* m_t≡W modulo every prime power dividing D. In particular for
  every fixed prime ell< p the matched power tends to infinity.

Among these integers the fraction with Z_p=0 tends to 1/C,
and with Z_p>0 tends to 1-1/C, as p→∞ through primes.
The same assertions hold for any translate of the t-interval of length L;
the size/precision condition holds for the specific window defined above.

### Proof
D<=F^gamma and log W=(1+o(1))log F by Stirling. Thus
L=p^{omega(1)}, i.e. L grows faster than every fixed power of p.
All primes q in Q_p are coprime to D. For any r distinct such primes,
the simultaneous congruences q|W+Dt select precisely one residue
class of t modulo their product, by CRT. Its count in any interval of
length L differs from L/prod q by at most 1.

Consequently, for each fixed integer r>=0,
E_t binom(Z_p(m_t),r) =
sum_{q1<...<qr in Q_p} 1/(q1...qr) + O(|Q_p|^r/L).
The error tends to zero; for r=0 the identity is exact.
Mertens' theorem for prime reciprocals gives
lambda_p=sum_{q∈Q_p}1/q = log C + o(1).
The difference between lambda_p^r/r! and the sum over distinct
primes is O_r((1+lambda_p)^r sum_{q>p}1/q^2)=o(1), so the
factorial moments tend to (log C)^r/r!.

For every fixed integer s>=0, the elementary Bonferroni inequalities
give
sum_{r=0}^{2s+1} (-1)^r E binom(Z_p,r)
<= Pr_t[Z_p=0] <=
sum_{r=0}^{2s} (-1)^r E binom(Z_p,r).
First let p→∞, keeping s fixed, then let s→∞. Both sides
converge to exp(-log C)=1/C. This proves the claimed proportions.
The underlying inequalities are pointwise binomial identities, not
an independence assumption.

For C=3/2, in particular, two thirds of the nearby congruent
integers escape the band and one third have a prime factor there.
Both types exist for every sufficiently large p. If desired one
can preserve any other small-prime congruences by replacing D with
a p-smooth modulus of size <= W^gamma and adjusting its residue
to W; the CRT proof is unchanged. The requirement log D<=gamma log F
is important.

## Stronger corollary: retain the entire odd part of the factorial

The fixed-fraction modulus above can be drastically strengthened.
Let j=ceil(log_2 p)^2 (the square of the ceiling), and use
D'=F/2^j. For all sufficiently large p, j<=v_2(F), since
v_2(F)>=floor((p-1)/2). Use L'=2^floor(j/2).
Then D' contains **every odd prime power in F, and all but j
factors of 2**. In particular log D'=log F-O((log p)^2), and
D' divides F. For 1<=t<=L' the modified values W+D't satisfy
the exact factorial congruence p(W+D't)≡1 (mod D'), and
0 < (D't)/W < p 2^(-ceil(j/2)).
This relative difference decreases faster than any power of p.
All primes in Q_p are again coprime to D'. The interval length
L'=p^{omega(1)}, so the exact same factorial-moment/CRT proof applies.
We obtain the identical 1/C and 1-1/C proportions despite retaining
all the original congruences except O(log² p) bits at the prime 2.

This version is especially useful as a barrier: retaining nearly
the full factorial congruence modulus AND arbitrarily high polynomial
relative precision does not determine the desired prime-divisor event.
If one retained the *entire* F modulus and 0<m<F, then p m≡1
mod F determines W uniquely. The missing 2-adic digits are thus a
real information loss, not an actual change to W_p.

### Exact position of the true Wilson cofactor

There is no free randomness in the missing digits. Set 2^j=p t+h
with 0<=h<p. Because F=2^j D' and F≡-1 mod p, we have
D' h+1≡0 mod p. If D'>1, then
a=(D' h+1)/p is an integer in [0,D'), and
W = D' floor(2^j/p) + a.
Thus the canonical position in the congruence progression is exactly
floor(2^j/p), with the residue a correspondingly correlated to it.
Varying j does not create independent trials of the prime-divisor event:
the exact equality pW=F+1 persists. A transfer of the local model to
this canonical position needs new information about the exact factorial
products across p.

### Implication and limitation
Neither the size of the Wilson quotient (even to relative error
W^(alpha-1)) nor a large system of genuine factorial prime-power
congruences suffices by itself to force a factor in the target band.
The constructed m_t are **not** Wilson cofactors: their exact numerator
is F+1+pDt. In particular the proposition gives no lower bound for
Z_p(W), the single value t=0. It is an obstruction to arguments that
retain only these congruences and precision, not an obstruction to
proofs using the exact factorial identity.

If the conjecture A(x)=x^{o(1)} holds then, for C fixed, the fraction
of actual prime anchors p∈(P,2P] with Z_p(W)>0 tends to zero: each
such anchor yields a distinct product p q (p<q) below (2P)^(C+1).
This would differ by 1-1/C from the reference fraction above.
Conversely a positive lower density of actual hits would refute the
conjecture. No bound on this discrepancy is established here.

This diagnostic argues against investing in progressively higher
small-prime congruences alone. The target is a correlation in the
exact values W_p across prime p, not just strengthening CRT data.

## Verification scope
The accompanying Lean file certifies the first two pointwise
Bonferroni bounds and their finite sums using the kernel. The general
CRT/Mertens limiting argument above is a written proof, not a Lean
proof. The integer audits verify exact residue-class counts and
two-term inclusion-exclusion bounds for both versions. The sharp audit
checks 4,972 individual residue counts, 515,627 pair CRT classes and
constructs both types of nearby values for every tested p for which
2^j divides F. All
conclusions about m_t are distinct from claims about W itself.

Standard analytic input: Mertens' theorem
sum_{q<=x} 1/q=log log x+B+o(1); Stirling's formula.
Related previous work: PR #25 (direct Wilson cofactor cutoff) and
PR #37 (phase models), PR #40 (collision parity).
