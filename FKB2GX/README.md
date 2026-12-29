# Erdős 1073 · Review packet

Mateo Cebrián Fraile · 29 December 2026

> «Vamos a concentrarnos directamente en demostrar que existen suficientes índices $n$ para los que $n!+1$ posee dos factores primos distintos suficientemente pequeños.»
>
> — Mateo Cebrián Fraile

**Erdős Problem a Day · FKB2GX**  
This is the public GitHub copy of the supporting notes, certificates and verification programs. The reference identifies the original submission. Publication here does not imply a verdict from the site.

Start with [EXACT_1073.md](EXACT_1073.md). The main claim for review is the exact selection theorem in Section 1. Its application to simple divisors uses classical abc as stated in Section 5. The 937-triple certificate in Section 7 is independent of abc. The research question about the growth of A is open in this work.

The project was directed by Mateo Cebrián Fraile. OpenAI GPT-6 (Codex) developed the mathematical arguments, wrote this technical material and executed the checks. No independent human review or claim of priority.

## Integrity check

From this directory run

    sha256sum -c SHA256SUMS

## Reproduce the finite result

Use Python 3.10 or later, from this directory, with assertions enabled. To check the stored certificates without solving the optimization problem run

    python3 independent.py

It computes the full integer factorials incrementally, tests prime divisibility and multiplicities, checks disjointness and the upper certificate, and computes the minimum window fraction from the jump points. To regenerate the packing and cover on a working copy run

    python3 triples.py
    python3 independent.py

The second method used for the arithmetic in triples.py is modular multiplication. It recomputes divisibility on two-sided rows. It connects rows whenever they can share a prime, even in different roles, then enumerates choices in each connected component. The largest component contains four rows. The resulting 937-element cover meets every candidate. The scripts use only the standard library. The files with the same base names and a .log extension record the outputs.

| File | Meaning |
| --- | --- |
| [testigos.tsv](testigos.tsv) | p, q and the residue of the integer F_p / q modulo q |
| [triples.tsv](triples.tsv) | The three distinct primes in each of 937 pairwise disjoint triples |
| [cover.txt](cover.txt) | One covering prime per line |
| [pares.tsv](pares.tsv) | Input pairs for the modular C++ check |
| [chain/cadena.tsv](chain/cadena.tsv) | Earlier certificate with 24 small differences |

The optional C++ validator uses GCC with 128-bit unsigned integers. In a working copy run

    g++ -O3 -std=c++17 -fopenmp validar.cpp -o validar
    ./validar

This regenerates testigos.tsv from pares.tsv. The optional search program needs AVX-512 and FMA. It produces candidates only. The proof of the lower bound is independent of search completeness.

    g++ -O3 -std=c++17 -fopenmp -march=native buscar.cpp -o buscar
    OMP_NUM_THREADS=8 ./buscar 17 30 > candidates.tsv
    cmp candidates.tsv pares.tsv

For the earlier finite chain, run

    python3 chain/verificar.py

It checks the primes and the factorial of each difference d=q-p. Wilson gives q dividing (p-1)!+1 exactly when d! is 1 modulo q. The intervals [q/2,p) cover every real P from 4096 through 2^35. This is a finite statement.

## Lean

In a project with Lean and Mathlib 4.24.0, use

    lake env sh check.sh

This compiles the four files in this directory. The log is [lean.log](lean.log). Hall1073.lean proves minimal deficiency, repeated neighbors, the reduced Hall criterion and a weighted criterion. HallWindow1073.lean proves a version with varying row weights. The input estimates are explicit hypotheses. Criterio1073.lean and Radical1073.lean contain earlier arithmetic and counting lemmas. The two optional files in chain are earlier work and are outside check.sh. The analytic proof, the numerical search and the entire abc application were not formalized here.

## Earlier stages

The 19 Spanish notes in [history](history/) are supporting research drafts. The results requested for checking in this update are stated in EXACT_1073.md. The earlier texts retain their own notation, evidence limits and references to separate source packages. Historical sending-status sentences have been omitted. The key dependencies are restated in the new proof.

- ORDEN_ALTO, CRUZADOS, SESGO_EXACTO, COCIENTE and DIVISORES_WILSON treat character projections, diagonal cancellation and exceptional divisors.
- TOTIENTE, IDENTIDAD_EXACTA, DIFERENCIAS, RESIDUO_UNO, POTENCIAS and MOMENTOS treat the totient, counts of coincidences and the special residue.
- REFLEXION, TAMANOS and CONJUNTA treat reflection, the products of odd integers and the prime endpoint with negative sign.
- FILAS, ESCAPE and UMBRAL study size cutoffs, moment tails and coverage on finite intervals.
- EMPAREJAMIENTO and RADICAL give the preceding fixed-family matching results. The new lists may change with the window.

Earlier semiprime reductions, short recurrence and finite computations are available in the [project repository](https://github.com/mateocebrian2-afk/erdos-1073-research/blob/main/README.md). These are context for this update.
