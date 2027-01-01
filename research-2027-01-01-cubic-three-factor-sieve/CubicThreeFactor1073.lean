import Mathlib.Data.Real.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace CubicThreeFactor1073

def cub (x a b : ℝ) : ℝ := x*(x-a)*(x+b)

theorem positiveFalse {x a b : ℝ} (hx : 0 ≤ x) (hxa : x ≤ a) (hb : 0 ≤ b) :
    cub x a b ≤ 0 := by
  exact mul_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonneg_of_nonpos hx (sub_nonpos.mpr hxa)) (add_nonneg hx hb)

theorem negIdentity (r a b : ℝ) :
    cub (-r) a b = r*(r+a)*(b-r) := by
  unfold cub
  ring

theorem negativePrime {r a b : ℝ} (hr : 0 ≤ r) (ha : 0 ≤ a) (hbr : b ≤ r) :
    cub (-r) a b ≤ 0 := by
  rw [negIdentity]
  exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hr (add_nonneg hr ha))
    (sub_nonpos.mpr hbr)

theorem negativeTripleUpper {r a b : ℝ} (hr : 0 ≤ r) (ha : 0 ≤ a) :
    cub (-r) a b ≤ r*(r+a)*b := by
  rw [negIdentity]
  exact mul_le_mul_of_nonneg_left (sub_le_self b hr) (mul_nonneg hr (add_nonneg hr ha))

theorem denominatorPositive {a b : ℝ} (ha : a < 1) (hb : 0 ≤ b) :
    0 < (1-a)*(1+b) := by
  apply mul_pos
  · linarith
  · linarith

theorem normalizedHit {a b : ℝ} (ha : a < 1) (hb : 0 ≤ b) :
    cub 1 a b / ((1-a)*(1+b)) = 1 := by
  simp only [cub, one_mul]
  exact div_self (ne_of_gt (denominatorPositive ha hb))

theorem expansion (x a b : ℝ) :
    cub x a b = x^3+(b-a)*x^2-a*b*x := by
  unfold cub
  ring

theorem exponentMargin :
    (4/7+1/1000 : ℚ)-1/3-2*(1/4-1/1000) < -(1/4 : ℚ) := by
  norm_num

#print axioms positiveFalse
#print axioms negIdentity
#print axioms negativePrime
#print axioms negativeTripleUpper
#print axioms denominatorPositive
#print axioms normalizedHit
#print axioms expansion
#print axioms exponentMargin
end CubicThreeFactor1073
