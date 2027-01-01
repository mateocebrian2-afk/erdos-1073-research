import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

open scoped BigOperators

namespace JointFactorialSieve1073

/-- Cross-multiplication of (r-j)/(Q-j) ≤ r/Q. -/
theorem factorRatio {r Q j : ℕ} (h : r ≤ Q) (hj : j ≤ r) :
    Q * (r-j) ≤ r * (Q-j) := by
  have hq : j ≤ Q := le_trans hj h
  have ha : Q*(r-j) + Q*j = r*Q := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hj, Nat.mul_comm Q r]
  have hb : r*(Q-j) + r*j = r*Q := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hq]
  have hc : r*j ≤ Q*j := Nat.mul_le_mul_right j h
  omega

def falling (r k : ℕ) : ℕ := ∏ j ∈ Finset.range k, (r-j)

theorem fallingSucc (r k : ℕ) : falling r (k+1) = falling r k * (r-k) := by
  simp only [falling, Finset.prod_range_succ]

theorem fallingZero (r k : ℕ) (h : r < k) : falling r k = 0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [fallingSucc]
    by_cases he : r=k
    · simp [he]
    · have hk : r<k := by omega
      rw [ih hk, zero_mul]

theorem fallingCross (r Q k : ℕ) (h : r ≤ Q) (hk : k ≤ r) :
    Q^k * falling r k ≤ r^k * falling Q k := by
  induction k with
  | zero => simp [falling]
  | succ k ih =>
    have hk' : k ≤ r := by omega
    have hh := Nat.mul_le_mul (ih hk') (factorRatio h hk')
    calc
      Q^(k+1) * falling r (k+1) = (Q^k*falling r k)*(Q*(r-k)) := by
        rw [fallingSucc, pow_succ]
        ring
      _ ≤ (r^k*falling Q k)*(r*(Q-k)) := hh
      _ = r^(k+1) * falling Q (k+1) := by
        rw [fallingSucc, pow_succ]
        ring

theorem fallingCrossAll (r Q k : ℕ) (h : r ≤ Q) :
    Q^k * falling r k ≤ r^k * falling Q k := by
  by_cases hk : k≤r
  · exact fallingCross r Q k h hk
  · have hrk : r<k := by omega
    rw [fallingZero r k hrk, Nat.mul_zero]
    exact Nat.zero_le _

#print axioms factorRatio
#print axioms fallingSucc
#print axioms fallingZero
#print axioms fallingCross
#print axioms fallingCrossAll

end JointFactorialSieve1073
