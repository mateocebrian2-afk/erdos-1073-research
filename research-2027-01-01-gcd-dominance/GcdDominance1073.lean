import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

open scoped BigOperators
namespace GcdDominance1073

theorem commonDivisor (a c d : ℤ)
    (h1 : d ∣ a+1) (h2 : d ∣ a*c+1) : d ∣ c-1 := by
  obtain ⟨u,hu⟩ := h1
  obtain ⟨v,hv⟩ := h2
  refine ⟨c*u-v,?_⟩
  linear_combination c*hu-hv

theorem factorialCommonDivisor {n h d : ℕ}
    (h1 : d ∣ n.factorial+1) (h2 : d ∣ (n+h).factorial+1) :
    (d:ℤ) ∣ ((n+1).ascFactorial h:ℤ)-1 := by
  have hm := Nat.factorial_mul_ascFactorial n h
  have hd1 : (d:ℤ) ∣ (n.factorial:ℤ)+1 := by exact_mod_cast h1
  have ht : d ∣ n.factorial*(n+1).ascFactorial h+1 := by
    rw [hm]; exact h2
  have hd2 : (d:ℤ) ∣ (n.factorial:ℤ)*((n+1).ascFactorial h:ℤ)+1 := by
    exact_mod_cast ht
  exact commonDivisor _ _ _ hd1 hd2

theorem capValuations (a w : ℕ) {ι : Type*} (s : Finset ι) (v : ι→ℕ)
    (h : a ≤ (∑ i ∈ s, v i)+w) :
    a ≤ (∑ i ∈ s, min a (v i))+w := by
  classical
  by_cases he : ∃ i∈s, a≤v i
  · obtain ⟨i,hi,ha⟩ := he
    have hh : min a (v i) ≤ ∑ j ∈ s, min a (v j) :=
      Finset.single_le_sum (fun j _ => Nat.zero_le (min a (v j))) hi
    rw [min_eq_left ha] at hh
    omega
  · have hh : (∑ i ∈ s, min a (v i)) = ∑ i ∈ s, v i := by
      apply Finset.sum_congr rfl
      intro i hi
      have hh : ¬ a≤v i := fun hx => he ⟨i,hi,hx⟩
      exact min_eq_right (by omega)
    rw [hh]
    exact h

theorem rowDominance {ι : Type*} [DecidableEq ι] (s : Finset ι) (j : ι)
    (e v : ι→ℤ) (hj : j∈s) (hne : 0 < abs (e j))
    (hmax : ∀ i∈s, abs (e i) ≤ abs (e j))
    (hd : (∑ i ∈ s.erase j, abs (v i)) < abs (v j))
    (hr : (∑ i ∈ s, e i*v i)=0) : False := by
  have hsplit : (∑ i ∈ s.erase j, e i*v i) + e j*v j = 0 := by
    calc
      _ = ∑ i ∈ s, e i*v i := Finset.sum_erase_add s (fun i => e i*v i) hj
      _ = 0 := hr
  have heq : e j*v j = -(∑ i ∈ s.erase j, e i*v i) := by linear_combination hsplit
  have hle : abs (e j) * abs (v j) ≤ abs (e j) * (∑ i ∈ s.erase j, abs (v i)) := by
    calc
      abs (e j) * abs (v j) = abs (e j*v j) := (abs_mul _ _).symm
      _ = abs (∑ i ∈ s.erase j, e i*v i) := by rw [heq,abs_neg]
      _ ≤ ∑ i ∈ s.erase j, abs (e i*v i) := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ i ∈ s.erase j, abs (e i) * abs (v i) := by simp only [abs_mul]
      _ ≤ ∑ i ∈ s.erase j, abs (e j) * abs (v i) := by
        apply Finset.sum_le_sum
        intro i hi
        exact mul_le_mul_of_nonneg_right (hmax i (Finset.mem_of_mem_erase hi)) (abs_nonneg _)
      _ = abs (e j) * (∑ i ∈ s.erase j, abs (v i)) := by rw [Finset.mul_sum]
  exact (not_le_of_gt (mul_lt_mul_of_pos_left hd hne)) hle

theorem distinctDominance {a b sa sb : ℕ}
    (ha:b≤sa) (hb:a≤sb) (hd1:sa<a) (hd2:sb<b) : False := by omega

theorem distanceQuadratic (a b : ℤ) (ha : 0≤a) (hb : 0≤b) :
    a*(a+1)+b*(b+1) ≤ (a+b)*(a+b+1) := by
  nlinarith [mul_nonneg ha hb]

#print axioms commonDivisor
#print axioms factorialCommonDivisor
#print axioms capValuations
#print axioms rowDominance
#print axioms distinctDominance
#print axioms distanceQuadratic

end GcdDominance1073
