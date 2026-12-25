# Conditioning both readings and recovering the original phase by parity

Erdős #1073 · 25 December 2026 · Partial results for independent review

Let $s>1$ be odd, $q=(27s^2+1)/4$ prime, $m=(q-1)/3$, $n=m/2$ and $p=2m+1$. Use the [primary cubic character](CANCELLATION.md) $\chi$ modulo $q$, with $z=\chi(m!)$ and $b=\chi(2)$. We require $p$ prime only for the application to composite divisors. We write $\mu_3=\{1,\omega,\omega^2\}$.

**Main result.** For any integer $0\le L\le n$, put $I=[n-L,n+L]$ and $H=2L+1$. For $a\in\mu_3$ let
$$
N_q(a;I)=\#\{t\in I:\ \chi((3t)!)=1,\quad \chi(2\cdot t!\cdot(m-t)!)=a\}.
$$
Then
$$
\boxed{N_q(a;I)\equiv [a=z]\pmod2,\qquad
N_q(a;I)=H/9+O(H^{3/4}q^{1/8}).} \tag{1}
$$
The parity formula includes $L=0$. The asymptotic is informative when $H/\sqrt q\to\infty$. Taking $L=n-1$ excludes both endpoints 0 and $m$. In particular, when $p$ is also prime, the [factorial criterion](CR_CERTIFIED.md) becomes
$$
pq\mid(p-1)!+1\quad\Longleftrightarrow\quad N_q(1;[1,m-1])\text{ is odd}.
$$
Both tests in this last count are cube tests without a choice of orientation. The proof of the parity statement also shows that this formulation retains the original difficulty at a single fixed point.

## 1. Reflection of the two readings

Use $F(x)=\chi(x!)$ for $0\le x<q$, extended periodically with period $q$. By Wilson and evenness,
$$F(-1-x)=1/F(x),\qquad F(x)/F(x-1)=\chi^*(x),$$
where $\chi^*(0)=1$ and $\chi^*=\chi$ elsewhere. In particular $F(2m)=z^{-1}$ and $F(3n)=1$. For the two evaluations in [CUTS91.md](CUTS91.md), write
$$
U(t)=Z_+(t)=\frac{F(t)}{F(t+2m)},\qquad
V(t)=Z_-(t)=\frac{F(t+2m)}{F(t+m)}. \tag{2}
$$
Indeed at zero both equal $z$. The successive ratios on the right are $\chi^*(t)/\chi^*(t+2m)$ and $\chi^*(t+2m)/\chi^*(t+m)$. These are exactly the step laws in (4) of that note since $m=-1/3\bmod q$. For $0\le t\le m$ we obtain
$$U(t)=F(t)F(m-t),\qquad U(t)/V(t)=F(3t).$$
For the second identity multiply the step ratios. Each triple contributes $\chi((3t)(3t-1)(3t-2)/27)$.

Reflection $R(t)=m-t\bmod q$ sends the triple of $F$ values at $t,t+m,t+2m$ to the reversed inverse triple. Hence
$$
U(Rt)=U(t),\qquad V(Rt)=1/(U(t)V(t)).
$$
The agreement set $U=V$ is invariant and its common value is constant on each orbit. The only fixed point modulo $q$ is $n$, at which the readings agree since $F(3n)=1$.

To compute the fixed value, separate the even and odd factors of $(2n)!$. The odd factors $2j-1$ are congruent to $-2(3n+1-j)$ modulo $q$, for $1\le j\le n$. Therefore
$$z=b^{2n}F(n)F(3n)/F(2n)=b^m F(n)/z.$$
Since $m\equiv2\bmod3$, this gives $bU(n)=bF(n)^2=z$. Every two-element orbit adds an even number to each count, proving (1) modulo two. More generally the same parity statement holds for counts of $U=V$, $bU=a$ on any reflection-invariant set of residues containing $n$, including a full period. Removing $n$ makes every count even.

## 2. Short intervals with agreement

We prove for **any** interval $J$ of $H\le q$ consecutive residues and any $u,v\in\mu_3$ that
$$
\#\{t\in J: U(t)=u,\ V(t)=v\}=H/9+O(H^{3/4}q^{1/8}). \tag{3}
$$
Taking $u=v=a/b$ gives the estimate in (1). We include details to avoid a logarithmic loss from completing the sharp interval.

By character orthogonality it suffices to bound the sum over $J$ of $f=U^c V^d$ for $(c,d)\ne(0,0)$ in $\mathbb F_3^2$. For $1\le h<m$, the ratio $f(t+h)\overline{f(t)}$ is a product over $1\le j\le h$ of powers of $\chi^*$ at
$$t+j,\quad t+m+j,\quad t+2m+j$$
with respective exponents $c,-d,d-c$. The roots are distinct and some exponent is nonzero. Its complete additive Fourier sums are $O(h\sqrt q)$ uniformly in the frequency. This follows from the [mixed character bound, Bourgain, Garaev, Konyagin and Shparlinski, Lemma 17](https://www.ias.edu/sites/default/files/math/csdm/11-12/jbourgain_on_the_hidden_shifted_power_problem.pdf#page=10) with a linear additive phase, omitting zero exponents and correcting at most $3h$ inputs for our convention at zero.

For $H\le\sqrt q$ use the trivial bound. Otherwise take $K=\lfloor(H/\sqrt q)^{1/2}\rfloor$, so $1\le K<m$. Set $g(t)=K^{-1}\sum_{j=0}^{K-1}f(t+j)$. Replacing $f$ by $g$ costs at most $2K$ in the interval sum. Choose a nonnegative weight $w\ge1$ on $J$ with
$$\sum_t w(t)\ll H,\qquad \sum_{r\bmod q}|\widehat w(r)|\ll 1,$$
where Fourier coefficients are normalized by $1/q$. For $2H\ge q$ use $w=1$. Otherwise translate $H^{-1}(1_B*1_{-B})$ to the first point of $J$, with ordinary counting convolution and $B=\{0,\ldots,2H-1\}$. This majorizes the interval by overlap. Its mass is $4H$ and its Fourier norm is 2 by positivity before translation and evaluation at zero.

Cauchy–Schwarz and expansion now give
$$
\left|\sum_{t\in J}g(t)\right|^2
\le H\sum_{t\bmod q} w(t)|g(t)|^2
\ll H(H/K+K\sqrt q).
$$
The equal shifts give the first term. Each unequal pair costs $O(K\sqrt q)$ after Fourier expansion of the weight by the complete bound above. This proves (3), including the translation error.

## 3. Conditioning on agreement at every position

Take distinct prime conductors $q_i$ from a block of $M\ge5$ parameters, with symmetric intervals $I_i$ as in (1). Choose a common $t$ uniformly modulo $Q=\prod_i q_i$ conditional on
$$t\bmod q_i\in I_i,\qquad U_i(t)=V_i(t)\quad\text{for every }i.$$
The event is nonempty by the simultaneous fixed point. Put $Y_i=b_i U_i(t)$. The Chinese remainder theorem gives exact independence under this conditioning. For **every** prescribed list $(a_i)$ the number of accepted residues with $Y_i=a_i$ for all $i$ is
$$\prod_i N_{q_i}(a_i;I_i).$$
Consequently the canonical list $(z_i)$ is the unique list of **odd multiplicity**. Even the number of canonical successes can be read from one generating polynomial,
$$
\prod_i \left(N_{q_i}(\omega;I_i)+N_{q_i}(\omega^2;I_i)+xN_{q_i}(1;I_i)\right)
\equiv x^{\#\{i:z_i=1\}}\pmod 2.
$$

Put $\epsilon=\max_i(\sqrt{q_i}/|I_i|)^{1/4}$. As $\epsilon\to0$, each conditional phase probability is $1/3+O(\epsilon)$ by (1). For $G=S,C$ as in [CUTS91.md](CUTS91.md), count incidences of unequal $Y$ within five-term windows. Then
$$
\mathbb E(D_G/|G|)=2/3+O(\epsilon^2),\qquad
\operatorname{Var}(D_G/|G|)\ll1/|G| \quad(|G|>0).
$$
Indeed the linear errors cancel in the dot product of two probability vectors. Each incidence shares a vertex with at most 40 incidences including itself, and all others are independent of it. The same proof applies to all ten incidences per window together, or to the uncorrected common values.

Thus both 61% tests hold with conditional probability tending to one if both group sizes grow and $\epsilon\to0$. For $M\to\infty$ and $\epsilon\to0$ the conditional mean energy per window converges in probability to 5 even without separate size assumptions. This is a complete-period statement. The period $Q$ can be very large. It gives no such estimate over short common ranges after conditioning at every position.

**Limit of this method.** When $\epsilon$ is small, every list occurs, including the constant lists of energy 25 per window. For any one list its conditional probability is at most $(1/3+O(\epsilon))^M$. The unique odd list has this same upper bound. An estimate for typical agreeing shifts therefore does not select the original list. Even changing two counts by $+1,-1$ can exchange the odd label while preserving their sum and the size estimates. This last observation concerns what the estimates imply, not a way of changing actual characters.

## 4. A weaker sufficient target and finite checks

One can dispense with a uniform energy gap. It suffices on arbitrarily large $(X,2X]$ to find $\gg X^\delta$ disjoint groups of parameters with both primes, each having an odd sum of $N_q(1;[1,m-1])$, for some fixed $\delta>0$. Each group gives at least one distinct product below $561X^4$. This criterion still requires a polynomial supply of simultaneous primes. The parity condition is equivalent to an odd number of successes within the group.

On the [certified sample](CR_CERTIFIED.md) of 4,835 pairs with $s>1$, 1,106 of the 2,417 consecutive disjoint pairs of rows starting at the first row have odd sums, leaving the last row unused. There are also 818 disjoint four-term windows containing all three phases. These checks use the certified labels through the parity identity, not a full scan of all shifts at the large conductors.

[agreement91.py](agreement91.py) checks (2) against both original step laws, reflection and the parity counts on every residue for the first 15 pairs with $s>1$, covering 14,249,679 shifts. For $q=61$ the corrected full-period counts are $(10,1,10)$. The least frequent label is the correct one. For each of two five-prime groups the script computes the exact multiplicities of all 243 lists for three interval choices by CRT. See [agreement91.log](agreement91.log).

~~~bash
python3 agreement91.py > check_agreement91.log
diff -u agreement91.log check_agreement91.log
~~~

Python 3.10+ and NumPy, with assertions enabled. Developed with OpenAI GPT-6 (Codex). No claim of priority or independent review.
