"""Pre-registered predictions for the two-prime terms at x = 1e15 and 1e16 (PREDICTIONS.md).

Two versions of the model mean of A_2(x) (composite u = pq < x, p < q, with a witness):
  (a) pure model: sum_{5<=p<=sqrt x} e_p h_x(p) + Mordell term, e_p = 2 + [p=3 mod 4]/2 - 2/(p-1);
  (b) conditioned on the true N_p for p <= 1e7 and the true Mordell set up to 1.414e7
      (np_scan.c output), with model values beyond.
h_x(p) = sum_{p<q<x/p} 1/q; the Mordell term is sum over q in Q_M, q(q-1) < 2x, of
sum_{(q-1)/2 < p < min(q, x/q)} 1/p, with Q_M replaced by "q = 3 mod 4, weight 1/2" where unknown.
Standard deviation: sqrt(D x mean), with the dispersion D of second_moment.py computed in chunks.
Validation: the same code at 1e12, 1e13, 1e14 against the observed counts.
Usage: python3 predictions.py NP_FILE LIST_1e14
"""
import sys, math
import numpy as np

np_file, list_file = sys.argv[1], sys.argv[2]
N = {}; QMknown = set(); maxF = 0; maxH = 0
for l in open(np_file):
    t = l.split(); p = int(t[1])
    if t[0] == 'F':
        N[p] = int(t[2]); maxF = max(maxF, p)
        if p % 4 == 3 and str((p - 1) // 2) in t[3:]: QMknown.add(p)
    else:
        maxH = max(maxH, p)
        if int(t[2]) == 1 and p % 4 == 3: QMknown.add(p)

T = 210_000_000
sv = np.ones(T + 1, bool); sv[:2] = False
for i in range(2, int(T**.5) + 1):
    if sv[i]: sv[i*i::i] = False
P = np.nonzero(sv)[0]; del sv
cum = np.concatenate([[0.0], np.cumsum(1.0 / P)]); MM = 0.2614972128476428
def S(t):
    t = np.asarray(t, dtype=float); out = np.empty_like(t); small = t <= T
    out[small] = cum[np.searchsorted(P, t[small], side='right')]
    out[~small] = np.log(np.log(t[~small])) + MM
    return out

def mean_two_prime(x, conditioned):
    ps = P[(P >= 5) & (P <= math.isqrt(int(x)))]
    h = S((x - 1) / ps) - S(ps)
    e = 2.0 + 0.5 * (ps % 4 == 3) - 2.0 / (ps - 1)
    if conditioned:
        known = ps <= maxF
        e[known] = np.array([N[int(p)] for p in ps[known]], dtype=float)
    qs = P[(P >= 7) & (P.astype(float) * (P - 1) < 2 * x) & (P % 4 == 3)].astype(float)
    if conditioned:
        w = np.array([1.0 if int(q) in QMknown else 0.0 for q in qs[qs <= maxH]] + [0.5] * int(np.sum(qs > maxH)))
    else:
        w = np.full(len(qs), 0.5)
    upper = np.minimum(qs - 1, np.floor((x - 1) / qs)); lower = np.floor((qs - 1) / 2)
    mB = float(np.sum(w * np.clip(S(upper) - S(lower), 0, None)))
    return float(np.sum(e * h)), mB

def dispersion(x, grid=1500, nq=600, chunk=10_000_000):
    L = math.log(x); nmax = int(math.sqrt(x)) + 1
    tg = np.linspace(math.log(2), L / 2, grid)
    out = {k: np.zeros(grid) for k in ['E0', 'EW', 'EM', 'EWM', 'Q0', 'QW', 'QM', 'QWM']}
    for gi, a in enumerate(tg):
        if L - a <= a: continue
        t = np.linspace(a, L - a, nq); F = np.log((L - t) / a)
        dt = t[1] - t[0]; wq = np.full(nq, dt); wq[0] = wq[-1] = dt / 2; wq = wq / t
        GG = 0.5 * np.sum(wq * F); FW = math.log((L - a) / a)
        a1 = a + math.log(2); FM = math.log((L - a1) / a) if L - a1 > a else 0.0
        WMpair = 1.0 if 2 * a + math.log(2) < L else 0.0
        ind1 = (t < L - a).astype(float); ind2 = (t < L - a1).astype(float)
        for Wf in (0, 1):
            for Mf in (0, 1):
                ET = Wf * (Mf * 0.5 * WMpair + FW) + Mf * 0.5 * FM + GG
                B = Wf * ind1 + 0.5 * Mf * ind2 + F; C = Wf * ind1 + 0.25 * Mf * ind2
                var = ET - Wf * Mf * WMpair / 4
                if Mf: var += 0.25 * ((Wf * WMpair + FM) ** 2 - Wf * WMpair)
                var += np.sum(wq * (B ** 2 - C))
                key = {(0, 0): '0', (1, 0): 'W', (0, 1): 'M', (1, 1): 'WM'}[(Wf, Mf)]
                out['E' + key][gi] = ET; out['Q' + key][gi] = var + ET ** 2
    S1 = S2 = 0.0
    for lo in range(2, nmax + 1, chunk):
        n = np.arange(lo, min(lo + chunk, nmax + 1))
        W = (n + 1 <= T) & sv_lookup(n + 1); M = sv_lookup(2 * n + 1) & (n % 2 == 1)
        W = W.astype(float); M = M.astype(float); a_n = np.log(n)
        for pref in ('E', 'Q'):
            f = lambda k: np.interp(a_n, tg, out[pref + k])
            val = float(np.sum((1 - W) * (1 - M) * f('0') + W * (1 - M) * f('W') + (1 - W) * M * f('M') + W * M * f('WM')))
            if pref == 'E': S1 += val
            else: S2 += val
    return S2 / S1

def sv_lookup(m):
    idx = np.searchsorted(P, m)
    idx = np.minimum(idx, len(P) - 1)
    return P[idx] == m

obs = {k: 0 for k in (12, 13, 14)}
for line in open(list_file):
    if line[0] == '#': continue
    parts = line.split(); u = int(parts[0]); fac = parts[-1]
    if fac.count('*') == 1 and '^' not in fac:
        for k in obs:
            if u < 10**k: obs[k] += 1

print("x      pure model  conditioned  dispersion D  sd      observed (ratio to conditioned)")
for k in (12, 13, 14, 15, 16):
    x = 10.0**k
    a1, b1 = mean_two_prime(x, False); a2, b2 = mean_two_prime(x, True)
    m1, m2 = a1 + b1, a2 + b2
    D = dispersion(x); sd = math.sqrt(D * m2)
    o = f"{obs[k]} ({obs[k]/m2:.4f}, z={(obs[k]-m2)/sd:+.2f})" if k in obs else "prediction"
    print(f"1e{k}  {m1:11.1f}  {m2:11.1f}  {D:.4f}  {sd:7.1f}  {o}")
