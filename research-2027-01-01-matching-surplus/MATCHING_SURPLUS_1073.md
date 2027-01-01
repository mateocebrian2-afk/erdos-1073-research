# Erdős 1073: row matching removes the generic multiplicity loss

**Status.** Unconditional finite combinatorial inequality and a stronger *conditional* power-growth criterion. The required supply of incidences at unbounded scales is not established; Erdős #1073 remains open.

## 1. Statement

Let an arbitrary finite collection of **actual, distinct** incidences (n,p) satisfy p prime, p<=Q, p|n!+1. Define I as its size, R as the number of occupied factorial rows, D as the number of distinct prime labels, and B as the number of distinct products pq of two *different* labels sharing a row. Unique factorization makes unordered pairs inject into integers, each pq divides n!+1, and B <= A(Q²+1).

Choose a **maximal** matching in the bipartite graph of rows and labels, of size M (a maximum matching can improve the bounds). Write L=R-M, U=D-M. The following holds without any assumption about the number of times a single prime or pair occurs:
```
D-M <= B,
I-R <= 2 B + (R-M) sqrt(2 B),
hence I-R <= 2 B + (B+R-D) sqrt(2 B).                 (1)
```
The coefficient B+R-D is necessarily nonnegative.

Proof:
1. Each unmatched label has a neighbor, and by maximality every such neighbor is matched. Choose one matched row per unmatched label and multiply the label by that row's matched prime. The two classes of labels are disjoint, so these U products are distinct. Hence U<=B.
2. On each matched row with k incident labels, form k-1 products using its anchor (matched prime) and each other prime. Each unordered pair is counted on at most two matched rows, since either of its two primes may be the anchor and each anchor is used once. Thus total excess on matched rows is <=2B.
3. An unmatched row of degree k forms a clique of binom(k,2) distinct pairs, so (k-1)^2<=2B. There are L unmatched rows, contributing excess at most L sqrt(2B). Add the two contributions: I-R=sum(k-1). Finally L=U+R-D<=B+R-D.

In fact the first two arguments give a sharper bound. For each of the U unmatched labels the product chosen in step 1 occurs exactly once among matched-row anchor occurrences (an unmatched prime can never be an anchor). The U products are distinct, so the matched-row excess is <=2B-U. All labels on an unmatched row are matched, so its clique uses none of the U products involving unmatched labels. Thus
```
I-R <= 2B-U+(R-M)sqrt(2(B-U)).                       (2)
```
Equation (1) is sufficient for the asymptotic result; (2) makes the finite bounds tighter. If all rows with degree at least 2 are matched, the unmatched excess vanishes, and I-R<=2B (or <=2B-U). We do *not* need a matching saturating all occupied rows.

## 2. Power-growth consequence

In the full graph with rows 1<=n<=N and primes p<=floor(N^K), K>1, we have R<=N. For fixed real delta>tau>=0, suppose along arbitrarily large N
```
D >= N - N^tau,
I >= N + N^delta.
```
Then I-R>=N^delta and B+R-D<=B+N^tau. For constants independent of N, (1) gives
```
N^delta <= 2B+sqrt(2) B^(3/2) + sqrt(2) N^tau sqrt(B).
```
As B>=1 when surplus is positive, at least one of the last combined terms is >=N^delta/2. Hence
```
B >> N^min(2delta/3, 2(delta-tau)).
limsup log(max(1,A(x)))/log x >= min(2delta/3,2(delta-tau))/(2K).
```
For example **K=3, delta=1/100, tau=1/1000** suffice to force limsup exponent >=1/900, stronger than the target 0.001. Equivalently a very small deficit in distinct label coverage can be tolerated provided it is smaller in power than the incidence surplus. When D>=N, *any* positive power incidence surplus suffices, without the previous uniform O(N^(2/3)) witness-multiplicity loss. Prior PR #21's D-R criterion and PR #22's locally nonbad blocks remain useful but do not require these same inputs. This strengthens the implication; it does not prove either of the two analytic inequalities.

The exponent 2/3 in (1) for general incidence graphs is essentially sharp, absent additional arithmetic. Let m=t², R=D=m². The first m rows all share the same t labels; assign the other D-t labels to the remaining R-m rows, one apiece and then one extra each on m-t rows. Then I-R=t(m-1) ~m^(3/2) and B=binom(t,2)+m-t ~m. These are abstract comparison graphs, not claimed possible factorial incidences. This also shows why the old simple assertion I-R<=2B is not true without additional matchability.

## 3. Exact existing-data checks (no new search)

Use the complete pinned input [PR #21 incidence list](https://github.com/mateocebrian2-afk/erdos-1073-research/blob/62adbc606b1da30783cf02e9a82fa504bff0abdb/research-2027-01-01-coverage/incidences.tsv), blob b1e25104a1abcb8a3d86593b5642961f4c81b01c, 5,106 positive incidences. This audit does not make an independent completeness claim. A sparse augmenting-path procedure processes rows in order of decreasing degree and constructs a maximal and maximum-cardinality matching. Deduplicate using sorted label pairs, not floating-point prime products.

| N | Q | prime filter | D | occupied R | I | M | anchor products | actual pairs B | bound from (1) |
|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 512 | 1048576 | all | 455 | 370 | 611 | 336 | 241 | 335 | 90 |
| 512 | 1048576 | high | 358 | 288 | 408 | 274 | 120 | 153 | 70 |
| 1024 | 16777216 | all | 1006 | 739 | 1278 | 692 | 539 | 783 | 268 |
| 1024 | 16777216 | high | 834 | 598 | 899 | 588 | 301 | 389 | 236 |
| 2048 | 268435456 | all | 2155 | 1484 | 2653 | 1413 | 1169 | 1694 | 671 |
| 2048 | 268435456 | high | 1846 | 1269 | 1993 | 1245 | 724 | 951 | 577 |
| 4096 | 1073741824 | all | 4177 | 2920 | 5106 | 2781 | 2186 | 3123 | 1257 |
| 4096 | 1073741824 | high | 3613 | 2518 | 3861 | 2458 | 1343 | 1736 | 1095 |

In these eight restrictions every unmatched row has degree 1, so *all* collision excess survives the matching. At N=4096, Q=2^30 the 2,186 anchor occurrences happen to be distinct products (the universal guarantee would be at least 1,093); there are 3,123 total products as already known. The numerical marginal bound is obtained by exact integer bisection on the necessary condition
```
max(I-R-2B,0)^2 <= 2 B (B+R-D)^2, with B+R>=D.
```
It is not a new semiprime list or stronger finite catalogue count. It measures how little one needs to know about **single-prime incidences** before a lower bound follows. The synthetic graphs with t=4,8,16 also reproduce the obstruction to a universal linear surplus bound. The observations about matching all collision rows are finite, not an arithmetic theorem.

## 4. Formalization

`MatchingSurplus1073.lean` proves the ordered prime-product deduplication, matched-row anchor inequality, injective unmatched-label products, row clique inequality, and arithmetic assembly of (1). The maximum/maximal matching construction and the real asymptotic exponent implication are in the written proof; no complete Lean proof of the Erdős problem is claimed.

## 5. Next objective

Instead of requiring a power surplus of **distinct** prime labels above the total number of rows, or an incidence surplus larger than the generic N^(2/3) loss, it is now enough to show almost-full label coverage and any sufficiently larger positive-power incidence surplus at the same polynomial prime cutoff. This leaves an analytic problem about first and distinct-incidence moments; no class-number sign or cross-prime independence hypothesis enters the matching argument.

See PR #21, #22 and #23 for the prior coverage, short-gap and disjoint-band criteria, and the original [Erdős #1073](https://www.erdosproblems.com/1073). No novelty claim about the standard matching and unique factorization tools.
