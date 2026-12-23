"""Barrier for the triple method (UPPER_BOUND.md, Proposition B).
Builds, for the primes p in (Q,2Q], 'fake' point sets S_p in [0,p-1] whose consecutive gaps are <= H and whose
gap pairs (g_i,g_{i+1}) run through all pairs in (H/2,H]^2 evenly (a de Bruijn-type cycle of order 2), on as many
primes as the resultant budget allows.  It checks that the sets satisfy every inequality used in the proof of
Theorem T -- for each pattern (h,h'),  sum_p c_p(h,h') * log p  <=  h*(h'*log(2h+h'+2)+1)  (the proved bound for
log|R_{h,h'}|) -- and reports sum_p |S_p| against Q^{8/5}.
Usage: python3 barrier_construction.py"""
import math
from sympy import primerange
def run(Q):
    primes = list(primerange(Q + 1, 2 * Q + 1))
    L = math.log(Q)
    best = None
    for H in range(8, int(Q ** 0.5), 2):
        A = list(range(H // 2 + 1, H + 1)); a = len(A)
        npat = a * a
        # per-pattern budget in 'triples', using the smallest budget among patterns (the bound grows with h,h')
        budget = min(h * (h2 * math.log(2 * h + h2 + 2) + 1) for h in A for h2 in A) / math.log(2 * Q)
        trip_per_prime = (Q - 1) // H - 2          # a gap sequence of length about Q/H fits in [0, p-1]
        if trip_per_prime <= 0: continue
        # spread each prime's triples over all patterns evenly: pattern load per prime = trip_per_prime/npat
        max_primes = int(budget * npat / trip_per_prime)
        nb = min(len(primes), max_primes)
        pts = nb * (trip_per_prime + 2)
        if best is None or pts > best[0]: best = (pts, H, nb, trip_per_prime)
    pts, H, nb, t = best
    # explicit check for the best H: build the cyclic gap sequence and count pattern loads exactly
    A = list(range(H // 2 + 1, H + 1)); a = len(A)
    seq = []
    for i in range(a):                      # Eulerian cycle on the complete digraph with loops: consecutive pairs cover all a^2 pairs
        for j in range(a): seq += [A[i], A[j]]
    load = {}
    pos = 0
    for _ in range(nb):
        gaps = [seq[(pos + k) % len(seq)] for k in range(t + 1)]; pos = (pos + t + 1) % len(seq)
        assert sum(gaps) <= Q - 1
        for k in range(t):
            load[(gaps[k], gaps[k + 1])] = load.get((gaps[k], gaps[k + 1]), 0) + 1
    ok = all(c * math.log(2 * Q) <= h * (h2 * math.log(2 * h + h2 + 2) + 1) + 1e-9 for (h, h2), c in load.items())
    print("Q=%d: H=%d, %d of %d primes used, %d points each; sum|S_p| = %d = %.3f * Q^{8/5}/(log Q)^{4/5}; budget respected: %s"
          % (Q, H, nb, len(primes), t + 2, pts, pts / (Q ** 1.6 / L ** 0.8), ok))
for Q in (10 ** 5, 10 ** 6):
    run(Q)
