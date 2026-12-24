"""Is c(q) = 0 (i.e. ((q-1)/3)! = 1 mod q) biased by s modulo 3^k?  Data: level0_1e9.txt (columns s q c pflag;
pflag = 1 if p = (9 s^2 + 1)/2 is prime).  Chi-square test of independence of [c = 0] and s mod n."""
from scipy.stats import chi2_contingency
rows = [tuple(map(int, l.split())) for l in open('level0_1e9.txt')]
print(f"{len(rows)} level-0 primes q < 1.005e9 (all odd s < 12200 with q prime); c=0 for {sum(r[2]==0 for r in rows)}")
pairs = [r for r in rows if r[3] == 1]
print(f"of which {len(pairs)} with p = (9s^2+1)/2 also prime; c=0 for {sum(r[2]==0 for r in pairs)} of these")
for n in (3, 9, 27, 81):
    classes = sorted({r[0] % n for r in rows})
    table = [[sum(1 for r in rows if r[0] % n == k and (r[2] == 0) == z) for k in classes] for z in (True, False)]
    chi2, pv, dof, _ = chi2_contingency(table)
    print(f"s mod {n:2d}: chi2 = {chi2:6.2f}, dof = {dof:2d}, p = {pv:.2f}")
