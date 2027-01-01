# Even reflection: sign-free large semiprime certificates

## Result and scope

For distinct primes p>q and even a=p-q>0, Wilson reflection proves the exact equivalence
```
p*q divides (q-1)!+1   iff   p divides a!-1.
```
Indeed the reflection identity gives ((q-1)!a! \equiv (-1)^{a+1}=-1\pmod p). Since neither factorial vanishes modulo p, ((q-1)!\equiv-1\pmod p) iff (a!\equiv1\pmod p). Independently Wilson gives ((q-1)!\equiv-1\pmod q). Coprimality combines their congruences. This is the classical reflection identity (Erdős–Stewart 1976, equation (5), [original paper](https://www.renyi.hu/~p_erdos/1976-27.pdf)), applied as an efficient sign-free short-witness certificate. No half-factorial sign or class-number hypothesis.

Thus very large Wilson pairs can be obtained from the factorization of short factorials **minus** one. This is a complement to the odd factorial-plus reflection and midpoint techniques, not an asymptotic proof or a novel classical identity.

## Exact positive certificates

The published mathematical data are from [Hisanori Mishima's factorial-minus-one table](https://www.asahi-net.or.jp/~KC2H-MSM/mathland/matha1/matha105.htm). We checked that all 49 listed even-index factorizations (4 through 100) multiply to the exact integer a!-1. There are 164 distinct listed factor occurrences per row. Testing p and q=p-a gives 30 distinct certified squarefree semiprimes. All factors of these 30 products have recursively verified Lucas certificates (173 distinct prime nodes, no probabilistic reliance). The source is not an independent primality or exhaustive-factorization claim for the other listed values.

Seven products exceed the 10^14 cutoff of the [independent December 22 catalogue](https://github.com/jrusakie/erdos-1073/blob/d632a1d82390c5ff7001253f65447a0f57406ad8/data/list_100000000000000.txt). Six exceed the largest product from our recent PRs #29–#31; no global priority or completeness claim is made. Two unusually large examples:

| a | p | q | witnessed product p*q |
|---:|---:|---:|---:|
| 62 | 352600227238301502049958597925403 | 352600227238301502049958597925341 | 124326920248501856491300339817442214368244324524156983502481337423 |
| 86 | 4498990032296049864443764715000903587 | 4498990032296049864443764715000903501 | 20240911310699211802302542876921943294143906446436469178891300736391758087 |

The actual factorial witness is q-1 (33 or 37 decimal digits), **not** a=62 or 86. It is not necessary to compute that huge factorial: the exact small modular residue, primality, and the proved Wilson identity imply divisibility. All 30 proof inputs are in `reflected_pairs.json`. `verify.js` checks the source integer factorizations, recursive primality certificates, the small modular residues, and exact products without using Miller–Rabin or the generation code. Each Lucas certificate factors N-1 completely into previously certified primes; a base g with g^(N-1)=1 mod N and gcd(g^((N-1)/r)-1,N)=1 for every prime r|N-1 proves N prime. No unresolved cofactor appears in these certificates.

Lean source includes an exact general equivalence and concrete witness proofs for the 30 examples. The primality proofs use Mathlib's general Lucas theorem and a bit-list modular exponent computation, not a direct computation of the enormous factorial. Compilation status must be checked in CI.

## Asymptotic meaning and limitation

On a scale P<p<=2P, for even positive a<=H<P, let C(P,H) count p prime for which p-a is prime and p|a!-1, counting each (p,a). Each pair maps injectively to a distinct semiprime below 4P^2: since the ordered prime factors are recovered from their product, a=p-q is unique. If C(P,H)>=P^delta along an unbounded sequence, the Erdős counting exponent is at least delta/2. For the specific goal 0.001, a sufficient target is C(P,H)>=P^0.002 on unbounded scales (constant factors can be absorbed by an arbitrarily small exponent loss, or by stating the limsup exponent). This route is precisely the short-gap portion of the Wilson pair question and does not provide a bound for C.

There is a rigorous barrier for fixed short index or a polylogarithmic cutoff: each a!−1 has at most log(a!−1)/log P distinct prime factors above P, hence
```
C(P,H) <= sum_{2<=a<=H, a even} log(a!-1)/log P
       = O(H^2 log(2H)/log P).
```
Therefore the very large products obtained from bounded a do not prove positive growth exponent. For a target delta>0 the necessary scale H is at least P^(delta/2-o(1)); a polynomially growing a range and a uniform prime-completion lower bound are still needed.

A useful exact presieve for p|(a!-1): write k=(a!-1)/p. If q=p-a>a is prime then gcd(ak+1,a!)=1, because qk ≡ -(ak+1) modulo a!, while q and k are coprime to a!. This is necessary, not sufficient, for q to be prime. In the special case k=1, primality of a!−a−1 with a>=4 forces a+1 prime (if a+1 composite, it divides a! except the trivial exceptional 4, not occurring here).

## Prior work correction

The weighted triangle reduction in PR #32 was already mathematically established in our [PR #16](https://github.com/mateocebrian2-afk/erdos-1073-research/pull/16). PR #32 independently formalized its finite inequality, audited the larger catalogue, and consolidated it, rather than discovering a new reduction. This update records that attribution explicitly.

## Next step

Seek a uniform lower bound for short even factorial-minus prime completions (or a different asymptotic mechanism). We have eliminated class-number sign dependence on this branch and certified large finite examples; the general conjecture remains open.
