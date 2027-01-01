import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Lean.Elab.Tactic.Omega
import Mathlib.Tactic.Linarith

open scoped BigOperators

namespace CofactorLocality1073

def seen (z : ℕ) : ℤ := if z = 0 then 0 else 1

theorem upperOne (z : ℕ) : seen z ≤ (z : ℤ) := by
  by_cases h : z = 0
  · simp [seen, h]
  · have hz : (1 : ℤ) ≤ (z : ℤ) := by omega
    simpa [seen, h] using hz

theorem lowerTwo (z : ℕ) :
    2 * (z : ℤ) - (z : ℤ) * ((z : ℤ) - 1) ≤ 2 * seen z := by
  by_cases h : z = 0
  · simp [seen, h]
  · by_cases h1 : z = 1
    · simp [seen, h1]
    · have h2 : (2 : ℤ) ≤ (z : ℤ) := by omega
      have hh := mul_nonneg (show 0 ≤ (z : ℤ) - 1 by omega)
        (show 0 ≤ (z : ℤ) - 2 by omega)
      simp [seen, h]
      nlinarith

theorem finiteUpper {ι : Type*} (s : Finset ι) (z : ι → ℕ) :
    (∑ i ∈ s, seen (z i)) ≤ ∑ i ∈ s, (z i : ℤ) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    exact add_le_add (upperOne (z a)) ih

theorem finiteLower {ι : Type*} (s : Finset ι) (z : ι → ℕ) :
    (∑ i ∈ s, (2 * (z i : ℤ) - (z i : ℤ) * ((z i : ℤ) - 1))) ≤
      ∑ i ∈ s, 2 * seen (z i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    exact add_le_add (lowerTwo (z a)) ih

#print axioms upperOne
#print axioms lowerTwo
#print axioms finiteUpper
#print axioms finiteLower
end CofactorLocality1073
