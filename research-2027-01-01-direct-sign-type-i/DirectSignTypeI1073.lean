import Mathlib.Data.Real.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace DirectSignTypeI1073

noncomputable def gate (j s : ℝ) : ℝ := (1+s)/2*j

theorem trueTarget : gate 1 1 = 1 := by norm_num [gate]

theorem wrongSign (j : ℝ) : gate j (-1) = 0 := by norm_num [gate]

theorem passSign (j : ℝ) : gate j 1 = j := by norm_num [gate]

theorem falseSign {j s : ℝ} (hj : j ≤ 0) (hs : -1 ≤ s) :
    gate j s ≤ 0 := by
  unfold gate
  exact mul_nonpos_of_nonneg_of_nonpos (by linarith) hj

theorem expansion (j s : ℝ) : gate j s = j/2 + s*j/2 := by
  unfold gate
  ring

theorem principalPositive {w : ℝ} (hw : 0<w) : 0<w/2 := by linarith

theorem typeIExponent (delta : ℚ) :
    (7/8 : ℚ)+(1/4-delta)/2=1-delta/2 := by ring

theorem typeIMargin {delta eps : ℚ} (hd : 0<delta) (he : 0≤eps) (hsmall : eps≤delta/2) :
    (7/8 : ℚ)+(1/4-delta)*(1/2+eps) ≤ 1-delta/4 := by
  have hh := mul_nonneg (le_of_lt hd) he
  nlinarith

theorem typeIICorrelationExponent (delta : ℚ) :
    -(1/8 : ℚ)+(1/4-delta)/2 = -delta/2 := by ring

theorem tailExponent : (7/8 : ℚ) < 1-1/9 := by norm_num

#print axioms trueTarget
#print axioms wrongSign
#print axioms passSign
#print axioms falseSign
#print axioms expansion
#print axioms principalPositive
#print axioms typeIExponent
#print axioms typeIMargin
#print axioms typeIICorrelationExponent
#print axioms tailExponent

end DirectSignTypeI1073
