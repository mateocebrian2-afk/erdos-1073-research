"""Pigeonhole criterion: I(N,Q) = #{(n,q): n<=N, n<q<=Q, q | n!+1}.  If I(N,Q) > N then
some n<=N has two prime factors <= Q, giving composite u <= Q^2.  Compare I with N and with
the model 2.25*pi(N) + (pi(2N)-pi(N))/4 + N*log(log Q/log N), and count distinct composites q*q' obtained."""
import sys, math
from collections import defaultdict
import numpy as np
f = sys.argv[1]; Nmax = int(sys.argv[2]); Qmax = int(sys.argv[3])
inc = [tuple(map(int, l.split())) for l in open(f)]
LIM = 10**6
sv = np.ones(LIM + 1, bool); sv[:2] = False
for i in range(2, 1001):
    if sv[i]: sv[i*i::i] = False
pc = np.cumsum(sv)
print(f"{'N':>6} {'K':>4} {'Q':>12} {'I(N,Q)':>8} {'I/N':>6} {'model/N':>8} {'n with >=2':>10} {'composites':>10}")
for N in [100, 300, 1000, 3000, 10000, 20000]:
    if N > Nmax: continue
    for K in [1.5, 2, 2.5, 3, 3.5, 4]:
        Q = int(N ** K)
        if Q > Qmax: continue
        by_n = defaultdict(list)
        for n, q in inc:
            if n <= N and q <= Q: by_n[n].append(q)
        I = sum(len(v) for v in by_n.values())
        coll = sum(1 for v in by_n.values() if len(v) >= 2)
        us = set()
        for v in by_n.values():
            v.sort()
            for i in range(len(v)):
                for j in range(i + 1, len(v)): us.add(v[i] * v[j])
        # q <= N+1: all ~9/4 solutions lie below q <= N+1; N+1 < q <= 2N+1: the middle solution (q-1)/2 <= N
        # (prob 1/2 for q = 3 mod 4) plus generic ones; q > N+1: generic solutions, ~1 per q, uniform on [1,q)
        model = 2.25 * pc[N + 1] + 0.25 * (pc[min(2 * N + 1, LIM)] - pc[N + 1]) + N * math.log(math.log(Q) / math.log(N + 1))
        print(f"{N:>6} {K:>4} {Q:>12} {I:>8} {I/N:>6.3f} {model/N:>8.3f} {coll:>10} {len(us):>10}")
