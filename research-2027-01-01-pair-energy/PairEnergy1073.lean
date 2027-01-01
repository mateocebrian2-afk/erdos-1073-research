import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring

open scoped BigOperators
namespace PairEnergy1073

/-- Finite weighted triangle bound. No primality or probabilistic hypothesis. -/
theorem triangle_energy {ι : Type*} (s : Finset ι) (w : ι → ι → ℝ) :
    (∑ i ∈ s, ∑ j ∈ s, w i j * (∑ k ∈ s, w i k * w j k)) ^ 2 ≤
      (∑ i ∈ s, ∑ j ∈ s, (w i j)^2) ^ 3 := by
  let R : ι → ℝ := fun i => ∑ k ∈ s, (w i k)^2
  let D : ι → ι → ℝ := fun i j => ∑ k ∈ s, w i k * w j k
  let S : ℝ := ∑ i ∈ s, R i
  have hrow (i j : ι) : (D i j)^2 ≤ R i * R j := by
    exact Finset.sum_mul_sq_le_sq_mul_sq s (w i) (w j)
  have hS : 0 ≤ S := Finset.sum_nonneg fun i _ =>
    Finset.sum_nonneg fun k _ => sq_nonneg (w i k)
  have hd : (∑ i ∈ s, ∑ j ∈ s, (D i j)^2) ≤ S^2 := by
    calc
      _ ≤ ∑ i ∈ s, ∑ j ∈ s, R i * R j :=
        Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => hrow i j
      _ = S^2 := by
        simp only [← Finset.mul_sum, ← Finset.sum_mul]
        change S * S = S^2
        ring
  classical
  have houter := Finset.sum_mul_sq_le_sq_mul_sq (s.product s)
    (fun ij => w ij.1 ij.2) (fun ij => D ij.1 ij.2)
  have h1 : (∑ ij ∈ s.product s, w ij.1 ij.2 * D ij.1 ij.2) =
      (∑ i ∈ s, ∑ j ∈ s, w i j * D i j) :=
    Finset.sum_product s s (fun ij => w ij.1 ij.2 * D ij.1 ij.2)
  have h2 : (∑ ij ∈ s.product s, (w ij.1 ij.2)^2) =
      (∑ i ∈ s, ∑ j ∈ s, (w i j)^2) :=
    Finset.sum_product s s (fun ij => (w ij.1 ij.2)^2)
  have h3 : (∑ ij ∈ s.product s, (D ij.1 ij.2)^2) =
      (∑ i ∈ s, ∑ j ∈ s, (D i j)^2) :=
    Finset.sum_product s s (fun ij => (D ij.1 ij.2)^2)
  rw [h1, h2, h3] at houter
  change (∑ i ∈ s, ∑ j ∈ s, w i j * D i j)^2 ≤
    S * (∑ i ∈ s, ∑ j ∈ s, (D i j)^2) at houter
  change (∑ i ∈ s, ∑ j ∈ s, w i j * D i j)^2 ≤ S^3
  calc
    _ ≤ S * (∑ i ∈ s, ∑ j ∈ s, (D i j)^2) := houter
    _ ≤ S * S^2 := mul_le_mul_of_nonneg_left hd hS
    _ = S^3 := by ring

/-- Specialization to the cyclic triangle sum of a symmetric matrix. -/
theorem triangle_cycle {ι : Type*} (s : Finset ι) (w : ι → ι → ℝ)
    (hs : ∀ i j, w i j = w j i) :
    (∑ i ∈ s, ∑ j ∈ s, ∑ k ∈ s, w i j * w j k * w k i)^2 ≤
      (∑ i ∈ s, ∑ j ∈ s, (w i j)^2)^3 := by
  have heq : (∑ i ∈ s, ∑ j ∈ s, ∑ k ∈ s, w i j * w j k * w k i) =
      (∑ i ∈ s, ∑ j ∈ s, w i j * (∑ k ∈ s, w i k * w j k)) := by
    apply Finset.sum_congr rfl
    intro i hi
    apply Finset.sum_congr rfl
    intro j hj
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k hk
    rw [hs k i]
    ring
  rw [heq]
  exact triangle_energy s w

/-- Divisibility closure for every pair of prime-factor occurrences. -/
theorem pair_inherits_witness (u p q n : ℕ)
    (hu : u ∣ n.factorial + 1) (hpq : p*q ∣ u) :
    p*q ∣ n.factorial + 1 := dvd_trans hpq hu

#print axioms triangle_energy
#print axioms triangle_cycle
#print axioms pair_inherits_witness
end PairEnergy1073
