import Mathlib.Data.Real.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace BalancedCubic1073

def bal (x u v : ℝ) : ℝ := (x+u)*(x+v)*(x-u*v)

theorem rootFirst (u v : ℝ) : bal (-u) u v = 0 := by
  simp [bal]

theorem rootSecond (u v : ℝ) : bal (-v) u v = 0 := by
  simp [bal]

theorem rootPair (u v : ℝ) : bal (u*v) u v = 0 := by
  simp [bal]

theorem falseSign {x u v : ℝ} (hvu : v≤u) (hxlo : -v≤x) (hxhi : x≤u*v) :
    bal x u v ≤ 0 := by
  have h1 : 0≤x+u := by linarith
  have h2 : 0≤x+v := by linarith
  exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg h1 h2) (sub_nonpos.mpr hxhi)

theorem falseSmall {x u v : ℝ} (hu : 0≤u) (hv : 0≤v)
    (huv1 : u*v≤u) (huv2 : u*v≤v) (hxlo : -(u*v)≤x) (hxhi : x≤u*v) :
    -bal x u v ≤ 8*(u*v)^2 := by
  have h1 : 0≤x+u := by linarith
  have h2 : x+u≤2*u := by linarith
  have h3 : 0≤x+v := by linarith
  have h4 : x+v≤2*v := by linarith
  have h5 : 0≤u*v-x := by linarith
  have h6 : u*v-x≤2*(u*v) := by linarith
  have hh : (x+u)*(x+v) ≤ (2*u)*(2*v) := by
    exact mul_le_mul h2 h4 h3 (by linarith)
  calc
    -bal x u v = (x+u)*(x+v)*(u*v-x) := by unfold bal; ring
    _ ≤ (2*u)*(2*v)*(2*(u*v)) := by
      exact mul_le_mul hh h6 h5 (mul_nonneg (by linarith) (by linarith))
    _ = 8*(u*v)^2 := by ring

theorem largestBound {u v r : ℝ} (hr : 0≤r) (hrv : r≤v) (hvu : v≤u) :
    -bal (-r) u v ≤ u*v*(r+u*v) := by
  have hu : 0≤u := by linarith
  have hv : 0≤v := by linarith
  have h1 : 0≤v-r := by linarith
  have h2 : u-r≤u := by linarith
  have h3 : v-r≤v := by linarith
  have hh : (u-r)*(v-r) ≤ u*v := mul_le_mul h2 h3 h1 hu
  calc
    -bal (-r) u v = (u-r)*(v-r)*(r+u*v) := by unfold bal; ring
    _ ≤ u*v*(r+u*v) := mul_le_mul_of_nonneg_right hh (add_nonneg hr (mul_nonneg hu hv))

theorem denominatorPositive {u v : ℝ} (hu : 0≤u) (hv : 0≤v) (ha : u*v<1) :
    0 < (1+u)*(1+v)*(1-u*v) := by
  exact mul_pos (mul_pos (by linarith) (by linarith)) (sub_pos.mpr ha)

theorem expansion (x u v : ℝ) :
    bal x u v = x^3+(u+v-u*v)*x^2+(u*v)*(1-u-v)*x-(u*v)^2 := by
  unfold bal
  ring

theorem gapCube {m L D H : ℝ} (hm : 0≤m) (hL : 0≤L) (hD : 0≤D) (hH : 0≤H)
    (hm1 : m≤4*L*D^2) (hm2 : m*D≤3*H) : m^3≤36*L*H^2 := by
  have hs2 : (m*D)^2 ≤ (3*H)^2 := by
    have hh := mul_nonneg (sub_nonneg.mpr hm2)
      (show 0≤3*H+m*D from add_nonneg (by linarith) (mul_nonneg hm hD))
    nlinarith
  calc
    m^3 = m*m^2 := by ring
    _ ≤ (4*L*D^2)*m^2 := mul_le_mul_of_nonneg_right hm1 (sq_nonneg m)
    _ = 4*L*(m*D)^2 := by ring
    _ ≤ 4*L*(3*H)^2 := mul_le_mul_of_nonneg_left hs2 (by linarith)
    _ = 36*L*H^2 := by ring

theorem spacingGain :
    (4/7+1/1000 : ℚ)-((1/2 : ℚ)+2*(4/7+1/1000))/3 > 1/50 := by
  norm_num

#print axioms rootFirst
#print axioms rootSecond
#print axioms rootPair
#print axioms falseSign
#print axioms falseSmall
#print axioms largestBound
#print axioms denominatorPositive
#print axioms expansion
#print axioms gapCube
#print axioms spacingGain
end BalancedCubic1073
