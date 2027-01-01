# Cancellation of crossed terms in the high-prime band

1 January 2027. Partial result for Erdős [#1073](https://www.erdosproblems.com/1073).
We establish a mean-square cancellation estimate for the weighted
[low-prime anchor](../research-2027-01-01-anchors/ANCHOR_COVERAGE_1073.md)
count, including an explicit small-margin test using sparse Wilson
anchors. We **do not** prove the requisite one-sided margin on
unbounded scales. The conjecture remains open.

## 1. An exact integer nonvanishing lemma

Write F_n=n!+1. If m>n>=1 and r=m!/n!>=2, then F_m=r(F_n-1)+1.
If positive integers s,t satisfy s F_m=t F_n, put A=F_n. Rearrangement
gives

    A divides s(r-1),    u=s(r-1)/A >= 1,
    t=s+(A-1)u >= A.

In particular, for nonzero signed integers s and |t|<F_n,
s F_m-t F_n cannot be zero: if equality held, the signs must agree
and the positive lemma applies to the magnitudes. This is stronger
than requiring F_n to exceed the square of a frequency bound.

The three theorems in RatioNonvanishing1073.lean prove the algebraic
ratio bound, its factorial instance and its signed nonvanishing
instance. PrimeMass1073.lean proves a finite set of distinct prime
divisors of M has product dividing M, and for primes all >=L with
M>0, L^card<=M. Both files compiled on Lean/mathlib v4.24.0, using
only propext, Classical.choice and Quot.sound. These are the exact
arithmetic ingredients, not a claim that the analytic large sieve
is formalized.

## 2. Kernel and the weighted first moment

Let N tend to infinity. Choose arbitrary nonnegative real weights
a_n supported on sqrt(N)<=n<=N. For application the a_n count distinct
assigned low-prime anchors; taking only Wilson rows is allowed.
Use

    A0=sum_n a_n,  B0=sum_n a_n^2,
    L=N^(5/2), Q=N^3,
    P={prime q : L<q<=Q}, R=(log N)^2,
    J_q=sum_{n: q divides F_n} a_n,
    J=sum_q J_q,
    mu=A0 sum_{q in P} 1/q.

Mertens' prime sum gives mu=(log(6/5)+o(1))A0. Compared to the
earlier band Y=N^(3/2) to Q, we restrict to its upper sub-band
to gain cancellation. There is still a nonzero limiting main-term
constant. The weights may be fixed without examining the upper band.

Let M_q=floor(q/(16R)), t_q=floor(q/4), and for large N put

    W_q(s) = (1/M_q^2) sum_{i,j=0}^{M_q-1}
                           e_q((t_q+i+j)s),
    e_q(z)=exp(2*pi*i*z/q).
    S(b)=sum_{q in P}sum_n a_n W_q(b F_n),
    T(b)=Re S(b)+mu-A0 sum_{q in P:q|b} 1.

All frequencies t_q+i+j lie strictly between 0 and q.
The subtraction corrects the spike when q divides the common
multiplier b. A permitted b is one divisible by no q in P.
On permitted b, T(b)=Re S(b)+mu. The mean of each local summand
T_q over b mod q equals J_q, exactly.

## 3. Absolute cancellation of local crossed terms

For q> L with F_n nonzero mod q, define U_{q,n}(b)=Re W_q(bF_n)
if q does not divide b, and zero otherwise. For a hit set U=0.
For nonhits the local mean is -1/q, because the mean of W over a
full period is zero and W_q(0)=1.

If |s|<=q/2 is a centered representative, two geometric sums give
a common majorant independent of q:

    |W_q(s)| <= w(s) = min(1,(16 R / |s|)^2)  (s!=0),
    w(0)=1,  sum_{s in Z} w(s) << R.

Indeed M_q>=q/(32R) for sufficiently large N and the geometric
sum bound follows from |sin(pi s/q)|>=2|s|/q. The mass statement
follows by summing the inverse-square tail.

For distinct n<m, two nonzero residues s=bF_n and t=bF_m
require q | (s F_m-t F_n). Since |t|<=Q/2 and F_n>Q for
n>=sqrt(N) and large N, the integer in parentheses is nonzero
by section 1. Its log magnitude is O(N log N). It has at most
O(N) prime divisors above L, by the distinct-prime product bound.
For each such q, one nonzero s determines b uniquely modulo q.
Summing the common majorants and dividing by q>L proves

    sum_{q in P} E_q |U_{q,n} U_{q,m}| << N R^2 / L.       (1)

Here E_q is the exact uniform mean over b mod q. This is an upper
bound on the **absolute** crossed terms after summing primes, not a
claim that the pointwise Fourier error E(N) of the incidence formula
is small.

By Cauchy, A0^2<=N B0, so the entire weighted off-diagonal mass is

    sum_{n!=m} a_n a_m sum_q E_q |U_{q,n}U_{q,m}|
           << N R^2 A0^2/L
           <= B0 R^2 / sqrt(N)
           = o(R B0).                                      (2)

The power saving comes specifically from the high interval q>N^(5/2)
and does not require independence of factorial residues.

### 3.1. Almost minimal ordinary Fourier second moment

There is also a simple unconditional estimate without truncating
frequencies. Let C_q=sum_{n!=m} a_n a_m [F_n=F_m mod q].
For each unequal pair, the nonzero integer F_n-F_m has log size
O(N log N), and hence O(N) prime divisors >L. Consequently
sum_q C_q << N A0². The number of primes in (L,Q] is
asy N³/log N by the prime number theorem. Thus

    mean_{q in P} C_q << A0² log N/N²
                         <= B0 log N/N.

Parseval gives exactly

    (1/q) sum_{h=0}^{q-1} |sum_n a_n e_q(h F_n)|² = B0 + C_q.

By Markov, except for O(sqrt(log N/N)) of the primes in P
(as a proportion), this ordinary Fourier energy equals B0
times 1+O(sqrt(log N/N)). No independence assumption is
involved. In particular almost every high modulus has nearly
minimal weighted collision energy. Nevertheless an injective
residue set can avoid zero. Even the magnitudes of *all* additive
Fourier coefficients are unchanged if all residues at that prime
are translated by a residue making zero absent (there are fewer
than q represented residues). Such translations generally break
the actual factorial recurrence. This explicitly identifies the
information lost by a magnitude-only argument.

## 4. Mean-square theorem

The triangular nonzero-frequency weights defining W_q have each
weight <=1/M_q, sum 1, and support size 2M_q-1. Thus their squared
mass is comparable to R/q; the real part retains at least half the
squared mass by nonnegativity of symmetrized coefficients. Removing
b=0 costs exactly 1/q. For nonhits,

    E_q U_{q,n}^2 asy R/q

as R tends to infinity. These are local uniform averages.

For each n, at most O(N) primes in the high band divide F_n, since
log F_n=O(N log N). So omitting hits loses at most O(N/L) from
the sum of reciprocals per n. By Mertens, diagonal energy after
summing primes and weights is comparable to R B0. Equation (2)
shows cross energy is negligible. Centering costs at most

    A0^2 sum_q 1/q^2 << A0^2/L <= B0 N/L.

The full local centered sum has the identity

    T_q-J_q = sum_{n nonhit} a_n (U_{q,n}+1/q)
                       + J_q (1/q-[q|b]).

Hit-spike correction has energy sum_q J_q^2/q
<= A0 J/L << A0^2 N/L <= B0 N^2/L=o(R B0).
Using the direct sum of local L² spaces and the triangle inequality,

    sum_q E_q |T_q-J_q|² asy R B0.                          (3)

Assume nonzero weights for the lower comparison. This result is
unconditional. The upper bound does not require the conjecture.

Expand each centered T_q-J_q in nonconstant reduced frequencies
h/q. Their circular spacing across all q<=Q is at least Q^(-2).
Parseval and the classical dual large-sieve inequality of
[Montgomery and Vaughan](https://doi.org/10.1112/S0025579300004708)
give for every integer H>=Q²,

    sum_{1<=b<=H} |T(b)-J|² << (H+Q²) R B0 << H R B0.       (4)

There is also a matching order of magnitude for a long polynomial
interval: each local centered Fourier expansion has l1 norm <=2A0
(nonnegative kernel weights and one spike), so the sum of all l1
norms is O(A0 Q). By geometric-series orthogonality the error in
the normalized full mean square relative to the sum of local energies
is O(A0² Q^4/H). At H=ceil(N^14) this is O(B0/N)
by A0²<=N B0. Thus the local variance scale R B0 is genuine over
a sufficiently long common multiplier interval.

For the full weighted anchors from the earlier note (discarding rows
n<sqrt N), B0 is additionally constrained if the conjecture were
true: sum_n binom(a_n,2) distinct low-low products are valid, hence
B0-A0<=2 A(Y_low²+1), where Y_low=floor(N^(3/2)).
Likewise A0<=N+A(Y_low²+1). These imply B0<=N+N^{o(1)} under the
positive conjecture. This is not assumed in (1)–(4).

## 5. A small-margin sufficient condition using sparse anchors

Choose K=floor(N^(1/125)) distinct primes p in [N/2,N],
for example the first K. The prime number theorem ensures enough.
Set a_{p-1}=1 and all other weights zero. These are genuine Wilson
anchors. They are fixed using only the ordinary primes. Then
A0=B0=K, and every hit q | (p-1)!+1 yields the distinct composite
pq<=N^4, since p<=N<q. As in the weighted-anchor theorem, A(N^4+1)>=J.

Take H=ceil(4Q²), margin M=N^(1/200).
By (4), the number of b with |T(b)-J|>=M/2 is

    O(H K R / M²)
    = O(H N^(-1/500) (log N)^2)
    = o(H N^(-1/1000)).

Consequently, the following condition suffices to refute #1073:

    For arbitrarily large N, at least H N^(-1/1000)
    permitted b in [1,H] satisfy
    Re S(b) >= -mu + N^(1/200).                            (5)

One such b is outside the exceptional set, giving J>=M/2.
Hence limsup log(1+A(x))/log x >= 1/800>0, exceeding the
0.001 goal. Note that the proposed margin is a small fraction
of the main normalization mu~log(6/5)*N^0.008.

The still-missing argument is **(5)**, not the control of crossed
terms in (1) or of multiplier mean square in (4). A smaller
variance alone cannot prove J>0 or the sign of the fixed-target
Fourier correction. In particular (3) says that even when J=0
the centered statistic can have nontrivial fluctuations of order
sqrt(R B0). Translation of residue values modulo q leaves all
collision counts and absolute Fourier magnitudes unchanged, but
can remove all zero hits because fewer than q residues are
represented. Such translations need not satisfy the factorial
recurrence; this explains why actual *phase information* or a
different arithmetic input is essential. No inference from mere
magnitude estimates to a positive incidence count is made.

The literature on products/sums of factorials modulo p (for
example [Garaev–Luca–Shparlinski](https://arxiv.org/abs/math/0403424))
bounds other distribution problems; it does not supply (5) for
the fixed weighted shifted-factorial target.

## 6. Exact finite check

high_kernel_check.py verifies the reduced-ratio numerator
inequality for all 8,128 pairs 1<=n<m<=128, and tests the signed
prime-mass bound on 640 finite cases. For deterministic Wilson
anchors in the upper half of N=32,64,128, it generates a specified
sample of primes q>N^(5/2), computes the triangular frequency
coefficients as integers and the complete local variances as
exact fractions. On small moduli it independently checks the
same squared coefficient sums by dense enumeration.

In these specific sample intervals every J is zero, yet the
measured local variance is nonzero and the crossed contribution
to variance is small, as the displayed exact-rational calculation
summaries illustrate. These are finite samples, not asymptotic
evidence of a positive sign margin. The same script checks actual
upper-band incidence counts on initial Wilson anchors in the
completed-cubic data for N=64,...,2048; sample K values are for
diagnostics and not the asymptotic floor(N^0.008) requirement.
At N=2048, the 137 upper-half Wilson anchors in the complete
cubic rectangle have 25 upper-band hits. The first 32 have 6.
All produce distinct composite products. The asymptotic choice
floor(N^0.008) is only 1 at these small scales, illustrating
why finite samples cannot settle (5).

Run `python3 high_kernel_check.py ../research-2027-01-01-coverage/incidences.tsv ../research-2027-01-01-triples/cubic-results/cubic_incidences.tsv`
from this directory. The data are the previously completed scans,
not newly claimed complete searches. Log and hashes included.
No claim of independent human review or priority; the rigorous
arithmetic, analytic estimates and finite tests are distinguished.
