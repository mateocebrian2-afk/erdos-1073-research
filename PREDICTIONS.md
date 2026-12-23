# Pre-registered predictions for $x=10^{15}$ and $10^{16}$

**23 December 2026.** Written before any count beyond $10^{14}$ exists, as far as we know. Anyone who extends the enumeration can test them.

## The numbers

Counts of two-prime terms $u=pq<x$ ($p<q$ distinct primes, $u\mid n!+1$ for some $n$). The standard deviation includes the clustering of terms by witness ([SECOND_MOMENT.md](SECOND_MOMENT.md)).

| $x$ | model mean of $A_2(x)$ | standard deviation | range $\pm2\sigma$ (about 95%) |
|---|---|---|---|
| $10^{15}$ | 574,380 | 966 | 572,450 – 576,310 |
| $10^{16}$ | 1,579,859 | 1,576 | 1,576,710 – 1,583,010 |

For the full count $A(x)$, add the terms with three or more prime factors and the prime squares.
* The model gives about 630 terms with $\Omega\ge3$ at $10^{14}$ (689 observed). Its value grows by a factor of about 1.7 per decade, so expect roughly 1,100–1,200 at $10^{15}$. These terms cluster strongly ($D\approx7$), so this part is uncertain by about $\pm200$.
* The prime squares known below $10^{14}$ are $5^2,11^2,13^2,47^2,71^2,563^2,613^2$. A new one below $10^{16}$ needs a new $p<10^8$ with $p^2\mid n!+1$. The model expects about 0.3 of them in total over $10^7<p<10^8$ ($\approx\frac94\sum1/p$ over that range).

**Prediction:** $A(10^{15})\approx575{,}500\pm2{,}000$ and $A(10^{16})\approx1{,}581{,}800\pm3{,}400$, at about 95%.

## How they were made

[predictions.py](predictions.py) ([log](predictions.log)) evaluates the finite random model with no free parameter:
* the mean is $\sum_{5\le p\le\sqrt x}|N_p|\,h_x(p)$, with $h_x(p)=\sum_{p<q<x/p}1/q$;
* the Mordell family adds $\sum_{q\in\mathcal Q_M}\sum_{(q-1)/2<p<\min(q,x/q)}1/p$;
* it uses the true $N_p$ for $p\le10^7$ and the true Mordell set up to $1.414\cdot10^7$ ([np_scan.c](np_scan.c));
* beyond these ranges it uses the model values $\mathbb E|N_p|=2+\frac12[p\equiv3\ (4)]-\frac2{p-1}$, and weight $\frac12$ for each $q\equiv3\pmod4$;
* the variance is the model's own, with dispersion $D=1.624$ at $10^{15}$ and $1.571$ at $10^{16}$.

The pure model, with the true sets replaced by their expectations everywhere, gives 574,570 and 1,580,147, within 0.03% of the conditioned values.

The same code, run where the counts are known:

| $x$ | model | observed | ratio | $z$ |
|---|---|---|---|---|
| $10^{12}$ | 29,667.9 | 29,758 | 1.0030 | +0.38 |
| $10^{13}$ | 78,570.0 | 78,370 | 0.9975 | −0.54 |
| $10^{14}$ | 211,086.8 | 210,892 | 0.9991 | −0.33 |

The three deviations are all within one standard deviation, which supports the error bars. A count outside the 95% range at $10^{15}$ would be evidence of a structure that the model does not have.

For comparison, the leading term $(16+2\sqrt2)\sqrt x/L^2$ gives only 499,100 at $10^{15}$. The series of [SECOND_ORDER.md](SECOND_ORDER.md) with two correction terms gives 570,170.
