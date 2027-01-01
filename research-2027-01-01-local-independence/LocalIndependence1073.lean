import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Divisibility.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Lean.Elab.Tactic.Omega

namespace LocalIndependence1073

theorem denominatorDivides {n N k j : ℕ} (hn : n≤N) (hk : 0<k) (hj : k≤j) :
    k * (n.factorial)^k ∣ j.factorial * (N.factorial)^j := by
  exact mul_dvd_mul (Nat.dvd_factorial hk hj)
    (pow_dvd_pow_of_dvd_of_le (Nat.factorial_dvd_factorial hn) hj)

theorem factorialRatioUpper (a h : ℕ) :
    (a+h).factorial ≤ a.factorial*(a+h)^h := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.add_succ, Nat.factorial_succ]
    calc
      (a+h+1)*(a+h).factorial ≤ (a+h+1)*(a.factorial*(a+h)^h) :=
        Nat.mul_le_mul_left _ ih
      _ ≤ (a+h+1)*(a.factorial*(a+h+1)^h) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by omega) h))
      _ = a.factorial*(a+h+1)^(h+1) := by rw [pow_succ]; ring

theorem powerDifference (a b j : ℕ) :
    (a+b)^(j+1) ≤ a^(j+1)+(j+1)*b*(a+b)^j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hp := Nat.mul_le_mul_left b (Nat.pow_le_pow_left (show a≤a+b by omega) (j+1))
    have hm := Nat.mul_le_mul_left (a+b) ih
    calc
      (a+b)^(j+1+1) = (a+b)*(a+b)^(j+1) := by rw [pow_succ']
      _ ≤ (a+b)*(a^(j+1)+(j+1)*b*(a+b)^j) := hm
      _ = a^(j+1+1)+b*a^(j+1)+(j+1)*b*(a+b)^(j+1) := by
        rw [pow_succ a (j+1),pow_succ (a+b) j]
        ring
      _ ≤ a^(j+1+1)+b*(a+b)^(j+1)+(j+1)*b*(a+b)^(j+1) :=
        Nat.add_le_add_right (Nat.add_le_add_left hp _) _
      _ = a^(j+1+1)+(j+1+1)*b*(a+b)^(j+1) := by ring

theorem tailExponent (N H J j : ℤ)
    (hH : 0≤H) (hj : j≤J) (hc : 16*J*H≤N) (hJ : 16*J≤N) :
    16*(J+j+j*H)≤3*N := by
  have hp := mul_le_mul_of_nonneg_right hj hH
  nlinarith

theorem integerTruncation (z : ℤ) (hl : -1<z) (hu : z<1) : z=0 := by
  omega

theorem supportBound (J s d0 d : ℤ)
    (h : (J-1)*(s-1)-2 ≤ (J+3)*(d0+d)) :
    (J+3)*(s-d) ≤ (J+3)*d0+4*s+J+1 := by
  nlinarith

theorem rankHeight (N H : ℕ) (hH : 0<H) (h : 64*H*H≤N) :
    4*H ≤ N/(16*H) := by
  apply (Nat.le_div_iff_mul_le (by omega)).2
  calc
    (4*H)*(16*H)=64*H*H := by ring
    _≤N := h

#print axioms denominatorDivides
#print axioms factorialRatioUpper
#print axioms powerDifference
#print axioms tailExponent
#print axioms integerTruncation
#print axioms supportBound
#print axioms rankHeight

end LocalIndependence1073
