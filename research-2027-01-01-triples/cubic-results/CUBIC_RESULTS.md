# Completed exact cubic-cutoff scan (1 January 2027)

The 14 disjoint prime-range jobs and final assembly of
[GitHub Actions run 53145990802](https://github.com/mateocebrian2-afk/erdos-1073-research/actions/runs/53145990802)
all completed successfully. The assembly independently verified every prime
label by trial division and every positive incidence by direct modular
factorial multiplication. The older primorial-tree input was checked
against its pinned SHA256.

The new complementary interval is p=2^30+1,...,2^33, n<=2048.
It contains 339,215,778 primes, of which 166 distinct labels occur
in an n!+1 (166 total positive incidences). Combined with the exact
earlier scan of p<=2^30, this yields the full N=2048,Q=N^3=2^33 count:

- D=2,463 distinct prime labels; D-N=415.
- I=2,961 positive incidences.
- R=1,401 occupied least-witness rows; D-R=1,062 star products.
- 2,149 distinct squarefree semiprimes using all prime pairs sharing a row.

The output files and original SHA256SUMS are copied directly from the
verified artifact. Its ZIP SHA256
cadd3f1a1e935f8402d69970df2086e6b8adace2fbbc7d4185f9d76e3f48bd0c
was checked against the upload digest and all five file hashes matched.
This is a finite exact coverage result, not a proof of a surplus for
infinitely many N. The asymptotic conjecture remains open.
