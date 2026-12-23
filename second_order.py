"""Second-order behaviour of the model mean (SECOND_ORDER.md).

In the random model (RANDOM_MODEL.md) the mean number of two-prime terms is, up to an
error O(sqrt(x) exp(-c sqrt(log x))), sqrt(x)/L^2 * (F_W(L) + F_M(L)) with L = log x and
  F_W(L) = (9/4) L^2 int_0^{L/2-log 2} log((L/2+w)/(L/2-w)) e^{-w}/(L/2-w) dw,
  F_M(L) = (1/4) L^2 [ int_0^{L/2-log 7} log((L/2-w)/(L/2-w-log 2)) e^{-w}/(L/2-w) dw
                      + int_0^{log 2/2} log((L/2-v)/(L/2+v-log 2)) e^{v}/(L/2+v) dv ].
F_W ~ 18 (1 + 4/L + 32/L^2 + 256/L^3 + ...)   (exact, Watson's lemma)
F_M ~ (2 sqrt 2 - 2)(1 + 4/L + c_M/L^2 + ...)  (c_M computed below).
The script prints the coefficients and compares the two-prime counts of J. Rusakiewicz's
list to 1e14 with the successive approximations.
Usage: python3 second_order.py LIST_1e14
"""
import sys, math
from fractions import Fraction as Fr
import numpy as np
trap = getattr(np, 'trapezoid', None) or np.trapz

l = math.log(2); a = l / 2; CM = 2 * math.sqrt(2) - 2; CW = 18.0; C = CW + CM

# Mordell part by Watson's lemma (region q <= sqrt x gives the l-terms, region above the J-terms)
v = np.linspace(0, a, 400001); e = np.exp(v)
g1 = l - 2 * v; g2 = (l * l - 2 * l * v) / 2; g3 = -(v**3 + (v - l)**3) / 3
I0 = trap(e * g1, v); J1 = trap(e * (g2 - v * g1), v); J2 = trap(e * (g3 - v * g2 + v * v * g1), v)
cM1 = 2 * (2 * l + l * l / 2 + J1) / CM
cM2 = 4 * (6 * l + 1.5 * l * l + l**3 / 3 + J2) / CM
print(f"Mordell part: leading {l + I0:.10f} (2 sqrt2 - 2 = {CM:.10f}); 1/L coefficient {cM1:.10f}; 1/L^2 coefficient {cM2:.6f}")

# W/A part: coefficients of log((lam+w)/(lam-w))/(lam-w) times k! (lam = L/2)
coef = {}
for i, ci in [(1, Fr(2)), (3, Fr(2, 3)), (5, Fr(2, 5))]:
    for j in range(0, 6): coef[i + j] = coef.get(i + j, 0) + ci
base = coef[1] * 1
cw = [float(coef[k] * math.factorial(k) / base) * 2**(k - 1) for k in range(2, 6)]
print("W/A part: 1 + " + " + ".join(f"{c:.0f}/L^{k}" for k, c in zip(range(1, 5), cw)))
c2 = (CW * cw[1] + CM * cM2) / C
print(f"whole model: (16+2 sqrt2)(1 + 4/L + {c2:.3f}/L^2 + ...)")

def FW(L, n=400001):
    lam = L / 2; w = np.linspace(0, lam - math.log(2), n)
    return 2.25 * L * L * trap(np.log((lam + w) / (lam - w)) * np.exp(-w) / (lam - w), w)
def FM(L, n=400001):
    lam = L / 2; w = np.linspace(0, lam - math.log(7), n); vv = np.linspace(0, l / 2, 20001)
    return 0.25 * L * L * (trap(np.log((lam - w) / (lam - w - l)) * np.exp(-w) / (lam - w), w)
                           + trap(np.log((lam - vv) / (lam + vv - l)) * np.exp(vv) / (lam + vv), vv))

obs = {k: 0 for k in range(9, 15)}
for line in open(sys.argv[1]):
    if line[0] == '#': continue
    parts = line.split(); u = int(parts[0]); fac = parts[-1]
    if fac.count('*') == 1 and '^' not in fac:
        for k in range(9, 15):
            if u < 10**k: obs[k] += 1
U2 = {9: 1783.625407, 10: 4458.515668, 11: 11389.048839, 12: 29663.765975, 13: 78575.030442, 14: 211164.934355}
print("\nratio observed two-prime count / prediction")
print("x      observed  leading  1+4/L   +c2/L^2  integral  finite model U2")
for k in range(9, 15):
    x = 10.0**k; L = math.log(x); b = math.sqrt(x) / L**2
    p0 = C * b; p1 = p0 * (1 + 4 / L); p2 = p0 * (1 + 4 / L + c2 / L**2); pi = b * (FW(L) + FM(L)); o = obs[k]
    print(f"1e{k}  {o:8d}  {o/p0:.4f}  {o/p1:.4f}  {o/p2:.4f}  {o/pi:.4f}  {o/U2[k]:.4f}")
print("\neffective exponent log A2 / log x, observed and from the expansion")
for k in (9, 12, 14):
    L = k * math.log(10)
    print(f"1e{k}: {math.log(obs[k])/L:.4f}  {0.5 - 2*math.log(L)/L + math.log(C*(1+4/L+c2/L**2))/L:.4f}")
for L in (100, 140, 200, 1000):
    print(f"L = {L} (x = 10^{L/math.log(10):.0f}): predicted exponent {0.5 - 2*math.log(L)/L + math.log(C*(1+4/L+c2/L**2))/L:.4f}")
