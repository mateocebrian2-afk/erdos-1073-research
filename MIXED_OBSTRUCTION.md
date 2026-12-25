# What individual reciprocal frequency bounds allow

Erdős #1073 · 25 December 2026 · Companion to [FIXED_MODES.md, §3](FIXED_MODES.md)

Write $v=(q-p)!\bmod q$, $x=v-1$, $y=v^{-1}-1$ as in that note, with $n_q$ prime inputs. For a list $V$ of units put
$$
 T_V(h,k)=\sum_{v\in V} e_q(h(v-1)+k(v^{-1}-1)).
$$
The complete sum over all units is a constant phase times a Kloosterman sum. Removing $v=1$ subtracts **exactly one** at every frequency. Here is a version that keeps the prescribed number of inputs and works simultaneously at all frequencies.

**Claim.** For a prime $q\ge5$ and $1\le n\le q-2$ there are two sets $V_0,V_1$ of $n$ units, containing respectively zero and one copy of 1, with
$$
 |T_{V_i}(h,k)|\ll \sqrt{n\log q}\quad ((h,k)\ne(0,0)),\qquad
 |T_{V_0}(h,k)-T_{V_1}(h,k)|\le2
$$
for all frequencies modulo $q$. Each has multiplicity energy exactly $n$.

**Proof.** Sample $n$ units uniformly without replacement from the $q-2$ units other than 1. For a nonzero frequency the expectation of the sum has modulus at most
$$
 n(2\sqrt q+1)/(q-2)\ll\sqrt n.
$$
This follows from the [Weil bound for prime Kloosterman sums](https://sites.math.rutgers.edu/~chanillo/kloosterman-sums-notes.pdf) when $hk\ne0$. On either axis the complete sum over units has modulus 1.

Expose the sample one unit at a time. For the real or imaginary part of a fixed sum, the conditional expectation martingale has differences of modulus at most 2. Indeed alternative next draws can be coupled by transposing two units in the remaining permutation, changing at most one element of the final unordered set. Azuma's inequality bounds the probability of deviation beyond $8\sqrt{n\log q}$ by $2q^{-8}$. A union bound over both parts and all frequencies gives a choice $V_0$. Replace one element by 1 for $V_1$. This proves the claim.

**Implication for the mixed sum.** Assign the $n=n_q$ terms of each $V_0$ arbitrarily to the admissible primes $p$, taking the empty list when necessary. The strip estimates in [FIXED_MODES.md, (5)–(6)](FIXED_MODES.md) still apply. They only use the reciprocal relation, the input counts and the collision bound, which holds here with room to spare. The same proof of (4) therefore gives, for most of the allowed dilations,
$$
 \sum_{q,p} J_q(b_qx) J_q(c'_qy)=-M+o(M).
$$
A fixed positive margin above $-M$ cannot follow from these inputs together with the displayed individual bounds. By contrast $V_1$ has a hit at every nonempty modulus despite changing each sum by at most 2.

These are comparison sets. They do not model the recurrence between successive factorials. Cancellation across frequencies or a constraint using that recurrence could distinguish the true lists. No estimate for the actual mixed sum is asserted here.

Developed with OpenAI GPT-6 (Codex). Pending independent review.
