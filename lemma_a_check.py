"""Numerical check of Lemma A (Stewart on average over primes, short intervals):
  K(M,Q) = #{(n,q): 1<=n<=M, Q<q<=2Q prime, q | n!+1}
        <= 3.3 * pi^(2/3) * lam^(1/3) * M + lam*M + 4*pi,   lam = log(2M)/log Q, pi = #primes in (Q,2Q].
Compared with Stewart summed over q (pi*(3 M^(2/3)+2)) and the n-side bound sum_{n<=M} n log n/log Q.
Usage: zcat Np_1e7.txt.gz | python3 lemma_a_check.py"""
import sys, math, bisect
data = {}
for line in sys.stdin:
    a = line.split()
    if a and a[0] == 'F':
        data[int(a[1])] = sorted(map(int, a[3:]))  # a[2] is |N_q|
qs = sorted(data)
print("%9s %8s %8s %10s %12s %12s %12s" % ("Q", "M", "pi", "K", "LemmaA", "Stewart", "n-side"))
for Q in (2**17, 2**19, 2**21, 2**22):
    block = [q for q in qs if Q < q <= 2*Q]
    if not block or block[-1] < 2*Q*0.999: continue
    pi = len(block)
    for e in (0.3, 0.5, 0.67, 0.8, 1.0):
        M = int(Q**e)
        K = sum(bisect.bisect_right(data[q], M) for q in block)
        lam = math.log(2*M)/math.log(Q)
        A = 3.3*pi**(2/3)*lam**(1/3)*M + lam*M + 4*pi
        S = pi*(3*M**(2/3)+2)
        nside = sum(n*math.log(n)/math.log(Q) for n in range(2, M+1))
        print("%9d %8d %8d %10d %12.0f %12.0f %12.0f %s" % (Q, M, pi, K, A, S, nside, "OK" if K <= A else "FAIL"))
