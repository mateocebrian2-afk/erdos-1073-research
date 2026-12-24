"""W x T family: observed pairs (p, q prime) and members (pair with ((q-1)/3)! = 1 mod q) against
Bateman-Horn (constant as in jacobi_bh.py) and BH/3, for s up to 7e5 (FAST_CR.md)."""
import math, glob
N = 2 * 10**6
sieve = bytearray([1]) * (N + 1); sieve[0] = sieve[1] = 0
for i in range(2, int(N ** .5) + 1):
    if sieve[i]: sieve[i*i::i] = bytearray(len(sieve[i*i::i]))
primes = [i for i in range(N + 1) if sieve[i]]
chi4 = lambda l: 0 if l % 2 == 0 else (1 if l % 4 == 1 else -1)
chi3 = lambda l: 0 if l % 3 == 0 else (1 if l % 3 == 1 else -1)
omega = lambda l: 0 if l in (2, 3) else 2 + chi4(l) + chi3(l)
C = 1 / ((math.pi / 4) * (math.pi / (3 * math.sqrt(3))))
for l in primes:
    C *= (1 - omega(l) / l) / (1 - 1 / l) ** 2 / ((1 - chi4(l) / l) * (1 - chi3(l) / l))
pairs = {}
for l in open('level0_1e9.txt'):
    s, q, c, f = map(int, l.split())
    if f == 1: pairs[s] = c
for fn in glob.glob('level0_fast_[AB]*.txt'):
    for l in open(fn):
        t = l.split()
        if t[3] == '1': pairs[int(t[0])] = int(t[2])
print(f"Bateman-Horn constant C = {C:.5f}")
cum = 0.0; t = 0
for S in (12199, 50000, 100000, 200000, 300000, 450000, 600000, 699997):
    while 2 * t + 1 <= S:
        cum += C / (math.log(18*t*t + 18*t + 5) * math.log(27*t*t + 27*t + 7)); t += 1
    obs = sum(1 for s in pairs if s <= S); mem = sum(1 for s, c in pairs.items() if s <= S and c == 0)
    x = (9*S*S + 1) // 2 * ((27*S*S + 1) // 4)
    print(f"s <= {S:6d} (pq up to {x:.2e}): pairs obs {obs:5d}, BH {cum:8.1f}, ratio {obs/cum:.3f} | members obs {mem:5d}, BH/3 {cum/3:7.1f}, ratio {mem/(cum/3):.3f}")
