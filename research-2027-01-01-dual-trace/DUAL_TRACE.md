# Exact signed dual trace on a linear prime family

Follow-up to PR #49. We enlarge both offsets to a positive
fraction of q and combine two classical algebraic trace
identities at different rational positions. In contrast to the
separate fourth-/sixth-root filters, the two coprime powers 3
and 4 recover the **actual signed factorial**, so there is no
remaining choice of a root of unity for a candidate. The
asymptotic lower bound for successful candidates is still open.

## 1. Two traces determine the phase exactly

Let q=12t+1 be prime. Use its unique representations
q=a²+b² with b positive even, and 4q=L²+27M² with L≡1 mod 3.
Here b, L are nonzero modulo q. The classical Gauss and Jacobi
binomial congruences (see PR #48 and Theorems 1,4 in Cosgrave–
Dilcher, Acta Arithmetica 142.2 (2010), 103–118,
[primary paper](https://www.impan.pl/shop/en/publication/transaction/download/product/83968))
and Wilson reflection yield, as previously proved,

    4b² ((3t)!)⁴ ≡ 1 (mod q),
    L ((4t)!)³ ≡ 1 (mod q).

For 3t≤n≤4t set

    P = prod_{3t<j≤n} j,     Q = prod_{n<j≤4t} j,
    C = 4b²,               y = n! mod q.

Then C y⁴=P⁴ and L(y Q)³=1. Since 4−3=1,

    C y = L P⁴ Q³ (mod q).                                (1)

Proof: L P⁴ Q³ = C y⁴ L Q³ = C y (L(y Q)³)=C y.
All the quantities needed for (1) are explicit norm coordinates
and two disjoint short products. In particular with T=P Q,
the anchor at the quarter index satisfies

    (3t)! ≡ L T³ / (4b²) (mod q).                         (2)

Thus (2) determines the signed quarter factorial using only
the inter-anchor product of t factors, not the factorial of
3t factors, nor a class-number sign or unresolved fourth root.
At an arbitrary n in [3t,4t], use the signed reconstructed
anchor and the recurrence y=(3t)! P. This is a new way to
access the exact phase from jointly available traces; it does
not supply a statistical lower bound by itself.

## 2. Two disjoint tests, no absolute-phase ambiguity

The negative and positive hits are characterized exactly by

    y = −1 iff P⁴=C and L Q³=−1 (mod q),                  (3)
    y = +1 iff P⁴=C and L Q³=+1 (mod q).

The forward implications follow from the two trace identities.
For the reverse use (1) and C≠0. Equivalently, the fourth-root
filter combined with the *signed* cube test is sufficient,
not merely necessary. The signs in (3) are computable directly
from the norm coordinates and the short products. In particular,
if both root filters hold with L Q³=±1 then y²=1.

Writing h=n−3t, g=4t−n, we have h+g=t and
p=n+1=4h+3g+1, q=12(h+g)+1. Thus the two primes are independent
linear forms in h,g; the two disjoint products, reduced mod q,
become explicit arithmetic progressions in h and g:

    P ≡ 4^(−h) prod_{j=1}^h(4j−1),
    Q ≡ (−1)^g 3^(−g) prod_{j=1}^g(3j−2).

No assumption on simultaneous quadratic prime values, root
orientation, class-number parity, or a Fourier phase occurs in
(3). The remaining problem is to count the joint divisibility
of these two actual interval products for the prime forms.

## 3. Abundant input prime pairs, the exact remaining lower bound

Let q be prime in [X,2X], q≡1 mod 12, and p be any prime with
3t≤p−1≤4t. These are all independent choices within the specified
range. The ordinary prime number theorem in arithmetic
progressions and partial summation give

    #{(q,p) eligible} ~ X²/(32 (log X)²).

Indeed each q has (1+o(1)) q/(12 log q) possible p uniformly
on the dyadic range, and the sum of q over q≡1 mod 12 primes in
[X,2X] is (3/8+o(1))X²/log X. This establishes abundance of
the **input primes**, not of either of the two trace tests.

When (3) holds, Wilson gives p|n!+1 and we get distinct
admissible squarefree products pq with pq<2X² for all large X.
Distinct pairs are distinct products by unique factorization
(q is the larger prime). It would suffice to prove that
at least X^δ of the eligible pairs satisfy both congruences
on unbounded scales, for any fixed δ>0. This would give
limsup log A(x)/log x≥δ/2. For δ=1/400 the exponent is
1/800. The asymptotic lower bound on the joint congruences
is the missing step, not the linear prime supply.

There is also a sign-free variant: if the prime r=q−n is
present as well as p=n+1, n and n'=q−1−n are even.
Wilson gives (n!)(n'!)≡−1 mod q. Thus when the two root
filters give y²=1, precisely one of the reflected factorials
is −1, yielding pq or rq. This replaces the negative
cube target by a union of two cube targets, but requires
the second prime anchor. Distinct n in the displayed interval
give disjoint pairs of anchors, since p<q/2<r.

## 4. A separate sign-free label test for the quarter norm

For comparison in the single-trace construction of PR #49
let s≡2b((m)!)²=±1 mod q. Each fourth-root candidate has
an explicit label e≡2bU/C=±1 from its norm congruence and
(n!)²=s e. With prime reflection anchors n+1,q−n and even n,
opposite labels among the candidates for one q therefore
force at least one product, regardless of s. More generally
with R₊ and R₋ distinct reflection pairs of each label, at
least min(R₊,R₋) different products are guaranteed.
For different q the products remain distinct.

This removes the absolute sign conditional on having both
labels; no lower bound for such q is known. A trial of
q≤10^6 and h≤min(m−1,ceil(8 sqrt(q))) found 97 labels
among 6,251,392 eligible reflected prime pairs, but no q with
both labels (diagnostic scan, not a proof of scarcity).
The dual trace in (1) is preferable when q≡1 mod 12 because
it directly resolves the root type without requiring two
distinct root candidates for the same modulus.

## 5. Exact computation and scope

The provided independent audit computes norm coordinates
and T, then checks the signed dual-trace formula on every
eligible anchor pair for q≤200000, q≡1 mod 12. It verifies
3,410,847 eligible prime pairs, 156 fourth-root tests, 137
negative cube tests, and 44 actual negative intersections.
The union of positive and negative cube tests intersecting
the fourth-root test has size 79. Seven additional products
are certified by reflecting +1 cases with the second prime
anchor, for 51 distinct products overall. One example with
substantial offsets is q=193597, p=61253, n=61252,
h=12853, g=3280, product 11,858,397,041. No new-to-catalogue
claim is made. Direct factorial verification covers all 51
products and 161,028 intermediate indices at small q.

Lean formalizes the exact reconstruction, anchor equation,
signed and square-root equivalences, reflection and mixed-label
lemmas in a field. The Gauss/Jacobi input and PNT count are
written mathematical deductions, not formalized inside Lean.
The finite audit is a check of the criterion, not proof of
an asymptotic rate. No solution is claimed.
