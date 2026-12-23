"""Check the explicit Stewart lemma (Lemma S of UPPER_BOUND.md) on the complete sets N_q:
in any window of l consecutive integers there are at most 3*l^(2/3)+2 solutions of n! = -1 (mod q).
Usage: zcat Np_1e7.txt.gz | python3 stewart_check.py      (lines 'F q |N_q| n1 n2 ...')"""
import sys
worst, arg, cnt = 0.0, None, 0
for line in sys.stdin:
    a = line.split()
    if not a or a[0] != 'F': continue
    q = int(a[1]); N = sorted(map(int, a[3:]))  # a[2] is |N_q|
    if q < 1000: continue
    cnt += 1
    for i in range(len(N)):
        for j in range(i, len(N)):
            l = N[j] - N[i] + 1; k = j - i + 1
            r = k / (3 * l ** (2 / 3) + 2)
            if r > worst: worst, arg = r, (q, N[i], N[j], k)
print("primes checked", cnt, " max k/(3 l^(2/3)+2) =", round(worst, 4), "at", arg)
