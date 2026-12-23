"""Tests that use the complete sets N_p for p <= 1e7 and the Mordell set Q_M up to 1.414e7
(computed by np_scan.c).

1. D*  : mean of |N_p| - 1 (model 5/4), and its parts.
   D_M*: share of primes q <= t in Q_M = {q = 3 mod 4 : ((q-1)/2)! = -1 mod q} (model 1/4).
2. Consistency: every witness in J. Rusakiewicz's list to 1e14 lies in N_p and N_q.
3. Hypotheses W*, A*, B* of CONDITIONAL.md section 4 at x = 1e12, 1e13, 1e14:
   observed W/A/B counts of two-prime terms against the model sums.
4. Problem #1072: f(p) = min N_p for p <= 1e7 against the model's limiting law.
Usage: python3 np_analysis.py NP_FILE LIST_DIR
  NP_FILE : merged np_scan output (lines 'F p k n_1..n_k' and 'H q bit')
  LIST_DIR: directory with list_<x>.txt from github.com/AshSparkSoftware/erdos-1073/data
"""
import sys, math
import numpy as np

np_file, list_dir = sys.argv[1], sys.argv[2]
N = {}; Hbit = {}
for l in open(np_file):
    t = l.split()
    if t[0] == 'F':
        p = int(t[1]); s = list(map(int, t[3:])); assert len(s) == int(t[2]); N[p] = s
    else:
        Hbit[int(t[1])] = int(t[2])
PF = max(N); PH = max(Hbit)
print(f"N_p complete for {len(N)} primes 5..{PF}; Mordell bit for {len(Hbit)} further primes up to {PH}")

# ---- 1. D* and D_M*
ps = np.array(sorted(N)); size = np.array([len(N[p]) for p in ps])
mid = np.array([((p - 1) // 2) in N[p] for p in ps])
mod4 = ps % 4
print("\n1. Mean sizes")
for lo, hi in [(3e4, 1e6), (1e6, 3e6), (3e6, 1e7)]:
    sel = (ps >= lo) & (ps < hi)
    gen = size[sel] - 1 - mid[sel]
    print(f"  {lo:.0e} <= p < {hi:.0e}: primes {sel.sum()}, mean |N_p|-1 = {np.mean(size[sel]-1):.4f} (model 1.25), "
          f"generic {np.mean(gen):.4f} (model 1), P(mid | p=3 mod 4) = {np.mean(mid[sel & (mod4 == 3)]):.4f} (model 0.5)")
QM = set(int(p) for p, m in zip(ps, mid) if m and p % 4 == 3) | {q for q, b in Hbit.items() if b and q % 4 == 3}
allp = np.array(sorted(list(N) + list(Hbit)))
for t in (1e6, 1e7, PH):
    tot = int(np.sum(allp <= t)); qm = sum(1 for q in QM if q <= t)
    print(f"  share of primes <= {t:.3g} in Q_M: {qm/tot:.4f} (model 0.25); among q = 3 mod 4: "
          f"{qm/int(np.sum((allp<=t)&(allp%4==3))):.4f} (model 0.5)")
assert all(b == 0 for q, b in Hbit.items() if q % 4 == 1)   # ((q-1)/2)!^2 = -1 there

# ---- prime reciprocal sums
T = 2 * 10**7
sv = np.ones(T + 1, bool); sv[:2] = False
for i in range(2, int(T**.5) + 1):
    if sv[i]: sv[i*i::i] = False
P = np.nonzero(sv)[0]; cum = np.concatenate([[0.0], np.cumsum(1.0 / P)]); MM = 0.2614972128476428
def S(t):
    t = np.asarray(t, dtype=float)
    out = np.empty_like(t); small = t <= T
    out[small] = cum[np.searchsorted(P, t[small], side='right')]
    out[~small] = np.log(np.log(t[~small])) + MM
    return out

# ---- 2 and 3. lists
print("\n2-3. Two-prime terms by mechanism, and consistency with N_p")
for k in (12, 13, 14):
    x = 10.0**k; W = A = B = 0; checked = bad = 0
    for l in open(f'{list_dir}/list_{10**k}.txt'):
        if l[0] == '#': continue
        parts = l.split(); n = int(parts[1]); fac = parts[-1]
        if fac.count('*') != 1 or '^' in fac: continue
        p, q = sorted(map(int, fac.split('*')))
        if n == p - 1: W += 1
        elif 2 * n + 1 == q: B += 1
        else: A += 1
        for r in (p, q):
            if r in N:
                checked += 1
                if n not in N[r]: bad += 1
    pp = ps[ps <= math.isqrt(int(x))]
    h = S((x - 1) / pp) - S(pp)
    mW = float(np.sum(h)); sz = np.array([len(N[int(p)]) for p in pp])
    mA = float(np.sum((sz - 1) * h))
    qs = np.array(sorted(q for q in QM if q * (q - 1) < 2 * x), dtype=float)
    upper = np.minimum(qs - 1, np.floor((x - 1) / qs)); lower = np.floor((qs - 1) / 2)
    mB = float(np.sum(np.clip(S(upper) - S(lower), 0, None)))
    print(f"  x=1e{k}: W {W} / {mW:.1f} = {W/mW:.4f};  A {A} / {mA:.1f} = {A/mA:.4f};  B {B} / {mB:.1f} = {B/mB:.4f};"
          f"  total {W+A+B} / {mW+mA+mB:.1f} = {(W+A+B)/(mW+mA+mB):.4f}")
    print(f"           witness checks against N_p: {checked}, failures {bad}")

# ---- 4. #1072
print("\n4. Problem #1072: f(p) = min N_p")
f = np.array([min(N[int(p)]) for p in ps])
for lo, hi in [(1e5, 1e6), (1e6, 1e7)]:
    for c in (1, 3):
        sel = (ps >= lo) & (ps < hi) & (mod4 == c)
        cp = 1.0 if c == 1 else 0.5
        dens = np.mean(f[sel] == ps[sel] - 1)
        row = []
        for tt in (0.1, 0.3, 0.5, 0.7, 0.9):
            emp = np.mean(f[sel] > tt * ps[sel])
            mod = math.exp(-tt) if tt < 0.5 else cp * math.exp(-0.25 - tt / 2)
            row.append(f"{tt}:{emp:.4f}/{mod:.4f}")
        print(f"  {lo:.0e}-{hi:.0e}, p={c} mod 4 ({sel.sum()} primes): P(f=p-1) {dens:.4f} (model {cp*math.exp(-0.75):.4f});"
              f" P(f>tp) obs/model " + " ".join(row))
sel = (ps >= 1e6)
print(f"  all p in [1e6,1e7): P(f=p-1) = {np.mean(f[sel]==ps[sel]-1):.4f} (model 3/4 e^(-3/4) = {0.75*math.exp(-0.75):.4f})")
