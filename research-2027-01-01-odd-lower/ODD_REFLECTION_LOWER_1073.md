# An unconditional additive improvement to the logarithmic lower bound

1 January 2027 — partial work on [Erdős #1073](https://www.erdosproblems.com/1073).

The earlier direct Wilson investigation seeks a power lower bound
for the number A(x) of composite integers below x dividing at
least one n!+1. The preceding repeated-offset experiment provided
an upper cutoff conditional on two hits but no lower bound for
their occurrence. Here we give a different, unconditional lower
bound for A(x) itself. The improvement is additive and
logarithmic; it does not refute A(x)=x^{o(1)}.

## Exact finite statement

Suppose N and K are positive integers, K!<=N and N!+1<x.
Let

    S_K = {odd h : 3<=h<=K, h!-h>K}.

Then

    A(x) >= #{p prime : 5<=p<=N+1} + |S_K|.

In particular it improves the known exact Wilson construction
by an unbounded additive term. We do not claim priority for this
elementary use of the classical reflection identity.

### Proof

The ordinary Wilson construction gives one composite value
(p-1)!+1 for each prime p between 5 and N+1, all different,
all below x and all having an even factorial index p-1.
They are composite because p divides the value by Wilson
and the value exceeds p.

For odd h in S_K consider q=h!+1. If q is composite, take the
odd witness n(h)=h. If q is prime, take

    n(h)=q-1-h=h!-h.

In this second case n(h) is odd, n(h)>K>=h and n(h)<=K!.
The reflection identity
(Erdős and Stewart, 1976, eq. (5);
[paper](https://users.renyi.hu/~p_erdos/1976-27.pdf))

    (q-1-h)! h! = (-1)^(h+1) mod q

has right hand side 1 since h is odd. Since h!=-1 modulo q,
it follows that n(h)!=-1 modulo q. Thus q divides n(h)!+1;
the value exceeds q=h!+1, so it is composite. In both cases
the resulting odd witness is at most N and its composite
factorial value is below x.

The two branches are injectively separated by K: composite-case
witnesses are <=K and prime-case witnesses are >K. Within the first
branch h is the witness itself. Within the second, h!-h is strictly
increasing for h>=3. For example, if 3<=a<b then b!>=2b and
b!>=(a+1)!>=2a!, so b!-b>=a!>a!-a. Hence n(h) is injective.
Factorial is strictly increasing on positive indices; the odd
factorial values are distinct from each other and from the even
Wilson values. This proves the exact bound.

The Lean theorem lowerFinite in OddReflectionLower1073.lean
formalizes this entire finite statement for arbitrary finite
sets of eligible h and p. It imports the earlier proved Wilson
reflection identity; it uses only propext, Classical.choice
and Quot.sound, not sorryAx or native_decide.

## Asymptotic form and limitation

Take N to be the largest integer with N!+1<x and K the largest
integer with K!<=N. For h>=ceil(sqrt(K))+2, h!>=h(h-1), so
h!-h>=h(h-2)>K (for all sufficiently large K). Thus

    |S_K| >= K/2-O(sqrt(K)),

and the exact bound becomes

    A(x) >= pi(N+1)-2 + K/2-O(sqrt(K)).

By Stirling, N~log x/log log x and K~log N/log log N, hence
K~log log x/log log log x. The [EPaD working report](https://erdosproblemaday.com/report/1073)
uses the ordinary Wilson construction to obtain the leading
(1-o(1))log x/(log log x)^2 lower bound. Our additional term,
relative to the exact finite prime count pi(N+1)-2, is

    (1/2-o(1)) log log x/log log log x.

This is unbounded, but smaller order than the leading Wilson
term. In particular it remains completely compatible with the
positive conjecture.

The reason it does not reach a power of x is precise: in the
prime case we can force a composite factorial at reflected index
h!-h, but cannot yet force a second prime factor at polynomial
size relative to that index. Counting the whole reflected
factorial incurs a second factorial in the cutoff. The existence
of a proper divisor is not the existence of a moderately sized
composite divisor. Neither Stirling nor the reflection argument
removes this distinction.

The direct cofactor lower bound in PR #25, or the single-norm
prime-anchor target of PR #26, still requires a genuinely new
arithmetic lower estimate. No new finite semiprime count, no
human peer review, and no solution of #1073 are claimed here.

## Reproduce

Lean 4.24.0, mathlib v4.24.0. Compile HalfCenter1073.lean in
../research-2027-01-01-half-center to an olean, add that module
directory to LEAN_PATH, then run lean OddReflectionLower1073.lean.
The compiler log is included (all standard axioms only).
