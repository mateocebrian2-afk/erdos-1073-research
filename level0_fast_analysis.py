"""Statistics of c(q) on level-0 primes q = (27 s^2 + 1)/4 (FAST_CR.md).

Data: level0_1e9.txt (s < 12200, c from the factorial directly) and level0_fast_*.txt
(s >= 12201, c from level0_fast.c).  c = 0 iff ((q-1)/3)! = 1 mod q.
pflag = 1 iff p = (9 s^2 + 1)/2 is prime as well (members of W x T need c = 0 and pflag = 1).
"""
import glob, math, random
from collections import Counter
from scipy.stats import chi2_contingency, binomtest

rows = {}
for l in open('level0_1e9.txt'):
    s, q, c, f = map(int, l.split())
    rows[s] = (q, c, f, None, None)
maxres = 0.0; disagree = 0; nfast = 0
pairs_only_s = set()   # files level0_fast_B*.txt contain only pairs (p prime too)
for fn in sorted(glob.glob('level0_fast_[AB]*.txt')):
    for l in open(fn):
        t = l.split()
        s, q, c, f = int(t[0]), int(t[1]), int(t[2]), int(t[3])
        res = float(t[6]); h = int(t[7]); agree = int(t[10])
        maxres = max(maxres, res); disagree += (agree != 1); nfast += 1
        rows[s] = (q, c, f, h, res)
        if '_B' in fn:
            pairs_only_s.add(s)
SALL = sorted(rows)
S = [s for s in SALL if s not in pairs_only_s]          # complete list of level-0 primes in its range
print(f"level-0 primes, complete range: {len(S)} (s from {S[0]} to {S[-1]}, q up to {rows[S[-1]][0]:.3e}); "
      f"plus {len(pairs_only_s)} W x T pairs beyond (s up to {max(SALL)}, q up to {rows[max(SALL)][0]:.3e}); "
      f"{nfast} from the fast algorithm (max residual {maxres:.1e}, theta-check disagreements {disagree})")

def summary(sel, label):
    n = len(sel); k = sum(1 for s in sel if rows[s][1] == 0)
    ci = binomtest(k, n).proportion_ci(0.95)
    print(f"{label}: c=0 for {k}/{n} = {k/n:.4f}  (95% CI {ci.low:.4f}-{ci.high:.4f}; "
          f"two-sided p vs 1/3: {binomtest(k, n, 1/3).pvalue:.3f})")
    return k, n

print("\n== all level-0 primes ==")
summary(S, "all")
pairs = [s for s in SALL if rows[s][2] == 1]
print("\n== W x T pairs (p and q both prime) ==")
summary(pairs, "pairs")
print(f"W x T members (pair and c = 0): {sum(1 for s in pairs if rows[s][1] == 0)}")

print("\n== by range of s ==")
edges = [1, 12200, 30000, 60000, 100000, 150000, 212001, 300001, 450001, 600001, 10**7]
for lo, hi in zip(edges, edges[1:]):
    sel = [s for s in S if lo <= s < hi]
    sp = [s for s in SALL if lo <= s < hi and rows[s][2] == 1]
    if not sp:
        continue
    if not sel:
        kp = sum(1 for s in sp if rows[s][1] == 0)
        print(f"  {lo:>7} <= s < {hi:<8}: all  (not computed)              pairs {kp:4d}/{len(sp):<5d} = {kp/len(sp):.4f}")
        continue
    k = sum(1 for s in sel if rows[s][1] == 0)
    kp = sum(1 for s in sp if rows[s][1] == 0)
    print(f"  {lo:>7} <= s < {hi:<8}: all {k:5d}/{len(sel):<6d} = {k/len(sel):.4f}   pairs {kp:4d}/{len(sp):<5d} = {kp/max(1,len(sp)):.4f}")

# trend: correlation of [c = 0] with log s (linear probability model, slope and its standard error)
xs = [math.log(s) for s in S]; ys = [1.0 if rows[s][1] == 0 else 0.0 for s in S]
mx = sum(xs) / len(xs); my = sum(ys) / len(ys)
sxx = sum((x - mx) ** 2 for x in xs); sxy = sum((x - mx) * (y - my) for x, y in zip(xs, ys))
slope = sxy / sxx; se = math.sqrt(my * (1 - my) / sxx)
print(f"\ntrend in log s: slope {slope:+.4f} per unit of log s (s.e. {se:.4f})")

def perm_test(labels, ys, reps=2000, seed=1):
    table = lambda lab: [[sum(1 for l, y in zip(lab, ys) if l == k and y == z) for k in sorted(set(lab))] for z in (0, 1)]
    obs = chi2_contingency(table(labels))[0]
    rnd = random.Random(seed); lab = list(labels); cnt = 0
    for _ in range(reps):
        rnd.shuffle(lab)
        if chi2_contingency(table(lab))[0] >= obs:
            cnt += 1
    return obs, (cnt + 1) / (reps + 1)

print("\n== dependence of [c = 0] on congruences of s (chi-square statistic, permutation p-value) ==")
yv = [1 if rows[s][1] == 0 else 0 for s in S]
for n in (3, 9, 27, 81, 5, 7, 8, 11, 13):
    obs, pv = perm_test([s % n for s in S], yv, reps=500)
    print(f"  s mod {n:2d}: chi2 = {obs:7.2f}, permutation p = {pv:.3f}")

hs = [s for s in S if rows[s][3] is not None]
if hs:
    print("\n== class-number element: N(gamma') (= h_q if k = 1) ==")
    print("  N(gamma') mod 3 values:", dict(Counter(rows[s][3] % 3 for s in hs)))
    obs, pv = perm_test([rows[s][3] % 9 for s in hs], [1 if rows[s][1] == 0 else 0 for s in hs], reps=500)
    print(f"  [c=0] against N(gamma') mod 9: chi2 = {obs:.2f}, permutation p = {pv:.3f}")
    tab = Counter((rows[s][3] % 9, rows[s][1] == 0) for s in hs)
    print("  counts (N mod 9, c==0):", dict(sorted(tab.items())))
