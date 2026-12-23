"""Aggregate check of Theorem T on the complete N_p, p < 1e7.
For dyadic blocks (Q,2Q]: T_obs(H) = number of consecutive triples in N_p with both gaps <= H, summed over
p in the block, against the proved bound B(H) = sum_{h,h'<=H} h(h' log(2h+h'+2)+1) / log Q.
Also sum_p |N_p| against the full bound 2 pi_Q + 2*2Q*pi_Q/(H+1) + B(H), minimised over H.
Usage: python3 triple_aggregate.py"""
import gzip, math
from collections import defaultdict
def logR(h, h2): return h * (h2 * math.log(2 * h + h2 + 2) + 1)
blocks = defaultdict(lambda: {"pi": 0, "S": 0, "trip": defaultdict(int)})
HS = (5, 20, 100)
with gzip.open("Np_1e7.txt.gz", "rt") as f:
    for line in f:
        a = line.split(); p = int(a[1])
        if p < 2 ** 10: continue
        Q = 2 ** (p.bit_length() - 1)
        if 2 * Q > 10 ** 7: continue
        S = sorted(int(t) for t in a[3:]); b = blocks[Q]
        b["pi"] += 1; b["S"] += len(S)
        for i in range(len(S) - 2):
            m = max(S[i + 1] - S[i], S[i + 2] - S[i + 1])
            for H in HS:
                if m <= H: b["trip"][H] += 1
print("%9s %7s %9s | %s | %12s %12s" % ("Q", "pi_Q", "sum|N_p|", "  ".join("trip<=%d / bound" % H for H in HS), "full bound", "best H"))
for Q in sorted(blocks):
    b = blocks[Q]; L = math.log(Q)
    cols = []
    for H in HS:
        B = sum(logR(h, h2) for h in range(1, H + 1) for h2 in range(1, H + 1)) / L
        cols.append("%5d / %9.1f" % (b["trip"][H], B))
    best = None
    cum = 0.0
    # incremental B(H)
    Bh = 0.0
    for H in range(1, 2000):
        Bh += (sum(logR(H, h2) for h2 in range(1, H)) + sum(logR(h, H) for h in range(1, H + 1))) / L
        val = 2 * b["pi"] + 2 * (2 * Q) * b["pi"] / (H + 1) + Bh
        if best is None or val < best[0]: best = (val, H)
    print("%9d %7d %9d | %s | %12.0f %12d" % (Q, b["pi"], b["S"], "  ".join(cols), best[0], best[1]))
