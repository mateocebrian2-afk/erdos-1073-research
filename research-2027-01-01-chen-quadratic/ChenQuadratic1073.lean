import Mathlib.Data.Real.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace ChenQuadratic1073

def qnum (x u v : ℝ) : ℝ := (x+u)*(x+v) - (u*v)*(1+u)*(1+v)
def qden (u v : ℝ) : ℝ := (1+u)*(1+v)*(1-u*v)

theorem trueValue (u v : ℝ) : qnum 1 u v = qden u v := by
  unfold qnum qden
  ring

theorem compositeFalse (u v : ℝ) : qnum (u*v) u v = 0 := by
  unfold qnum
  ring

theorem primeFalseLeft (u v : ℝ) :
    qnum (-u) u v = -(u*v)*(1+u)*(1+v) := by
  unfold qnum
  ring

theorem primeFalseRight (u v : ℝ) :
    qnum (-v) u v = -(u*v)*(1+u)*(1+v) := by
  unfold qnum
  ring

theorem denominatorPositive {u v : ℝ} (hu : 0≤u) (hv : 0≤v) (ha : u*v<1) :
    0 < qden u v := by
  unfold qden
  exact mul_pos (mul_pos (by linarith) (by linarith)) (sub_pos.mpr ha)

theorem expansion (x u v : ℝ) :
    qnum x u v = x^2+(u+v)*x-(u*v)*(u+v+u*v) := by
  unfold qnum
  ring

theorem principalPositive {u v : ℝ} (h : u+v+u*v<1) :
    0 < 1-u-v-u*v := by linarith

theorem linearPrincipalNegative {a c d : ℝ} (ha : 0<a) (ha1 : a<1)
    (ht : c+d=1) (hf : c*a+d≤0) : d<0 := by
  by_contra hn
  have hd : 0≤d := le_of_not_gt hn
  have hh := mul_nonneg (show 0≤1-a by linarith) hd
  have he : c*a+d = a*(c+d)+(1-a)*d := by ring
  rw [ht, mul_one] at he
  linarith

theorem exponentMargin : ((4/7+1/1000 : ℚ)/4 - 1/8) > 1/60 := by
  norm_num

#print axioms trueValue
#print axioms compositeFalse
#print axioms primeFalseLeft
#print axioms primeFalseRight
#print axioms denominatorPositive
#print axioms expansion
#print axioms principalPositive
#print axioms linearPrincipalNegative
#print axioms exponentMargin
end ChenQuadratic1073
