"""Second moment of the two-prime terms: clustering by witness.

Data: the observed dispersion D = sum_n c_n^2 / sum_n c_n, where c_n is the number of
two-prime terms u = pq < x with least witness n (list of J. Rusakiewicz to 1e14,
github.com/AshSparkSoftware/erdos-1073, data/list_100000000000000.txt).

Model (RANDOM_MODEL.md): for a witness n the set S_n of primes r > n with n in N_r* has
  - r = n+1 with probability 1 if n+1 is prime (Wilson),
  - r = 2n+1 with probability 1/2 if 2n+1 is a prime = 3 mod 4 (Mordell),
  - every other prime r with probability ~ 1/r, independently.
T_n = #{r < r' in S_n : r r' < x}. We compute E T_n and E T_n^2 exactly in this
representation (prime sums replaced by their Mertens integrals) and report
sum E T_n^2 / sum E T_n, the model's prediction of D.
Usage: python3 second_moment.py LIST_FILE
"""
import sys, math
import numpy as np
from collections import Counter

def observed(path):
    c = {12: Counter(), 14: Counter()}
    for l in open(path):
        if l[0] == '#': continue
        parts = l.split(); u = int(parts[0]); n = int(parts[1]); fac = parts[-1]
        if fac.count('*') == 1 and '^' not in fac:
            c[14][n] += 1
            if u < 10**12: c[12][n] += 1
    res = {}
    for k, cc in c.items():
        v = list(cc.values()); res[k] = (sum(v), sum(x * x for x in v) / sum(v), len(v), max(v))
    return res

def sieve(N):
    s = np.ones(N + 1, bool); s[:2] = False
    for i in range(2, int(N ** .5) + 1):
        if s[i]: s[i * i::i] = False
    return s

def model(x, grid=1500, nq=600):
    L = math.log(x); nmax = int(math.sqrt(x)) + 1
    pr = sieve(2 * nmax + 3)
    n = np.arange(2, nmax + 1)
    W = pr[n + 1].astype(float); M = (pr[2 * n + 1] & (n % 2 == 1)).astype(float)
    tg = np.linspace(math.log(2), L / 2, grid)
    out = {k: np.zeros(grid) for k in ['E0', 'EW', 'EM', 'EWM', 'Q0', 'QW', 'QM', 'QWM']}
    for gi, a in enumerate(tg):
        if L - a <= a: continue
        t = np.linspace(a, L - a, nq); F = np.log((L - t) / a)
        dt = t[1] - t[0]; wq = np.full(nq, dt); wq[0] = wq[-1] = dt / 2; wq = wq / t
        GG = 0.5 * np.sum(wq * F)
        FW = math.log((L - a) / a)
        a1 = a + math.log(2); FM = math.log((L - a1) / a) if L - a1 > a else 0.0
        WMpair = 1.0 if 2 * a + math.log(2) < L else 0.0
        ind1 = (t < L - a).astype(float); ind2 = (t < L - a1).astype(float)
        for Wf in (0, 1):
            for Mf in (0, 1):
                ET = Wf * (Mf * 0.5 * WMpair + FW) + Mf * 0.5 * FM + GG
                B = Wf * ind1 + 0.5 * Mf * ind2 + F; C = Wf * ind1 + 0.25 * Mf * ind2
                var = ET - Wf * Mf * WMpair / 4
                if Mf:
                    BM = Wf * WMpair + FM; var += 0.25 * (BM ** 2 - Wf * WMpair)
                var += np.sum(wq * (B ** 2 - C))
                key = {(0, 0): '0', (1, 0): 'W', (0, 1): 'M', (1, 1): 'WM'}[(Wf, Mf)]
                out['E' + key][gi] = ET; out['Q' + key][gi] = var + ET ** 2
    a_n = np.log(n)
    def tot(pref):
        f = lambda k: np.interp(a_n, tg, out[pref + k])
        return float(np.sum((1 - W) * (1 - M) * f('0') + W * (1 - M) * f('W') + (1 - W) * M * f('M') + W * M * f('WM')))
    S1 = tot('E'); S2 = tot('Q'); return S1, S2 / S1

if __name__ == '__main__':
    obs = observed(sys.argv[1])
    E2 = {12: 29632.62, 14: 211127.10}   # truncated model means (Rusakiewicz, data/model_1e14.txt)
    for k in (12, 14):
        S1, D = model(10.0 ** k)
        n_obs, d_obs, nw, mx = obs[k]
        print(f"x=1e{k}: two-prime terms {n_obs}, witnesses {nw}, largest cluster {mx}")
        print(f"   dispersion observed {d_obs:.4f}, model {D:.4f}; model mean (Mertens approx.) {S1:.0f}")
        print(f"   z against E2={E2[k]:.1f}: Poisson {(n_obs-E2[k])/math.sqrt(E2[k]):+.2f}, with model dispersion {(n_obs-E2[k])/math.sqrt(E2[k]*D):+.2f}")
