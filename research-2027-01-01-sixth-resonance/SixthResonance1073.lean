import Mathlib.Data.Real.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic

namespace SixthResonance1073

/-- Zero-target and one nonzero-target counts for j nonzero
residues modulo a prime. The underlying finite counting recurrence
is described in the companion note. -/
def localCounts (l : ℤ) : ℕ → ℤ × ℤ
  | 0 => (1,0)
  | j+1 => let (a,b) := localCounts l j
           ((l-1)*b,a+(l-2)*b)

theorem localTotal (l : ℤ) (j : ℕ) :
    (localCounts l j).1 + (l-1)*(localCounts l j).2 = (l-1)^j := by
  induction j with
  | zero => simp [localCounts]
  | succ j ih =>
    change (l-1)*(localCounts l j).2 +
      (l-1)*((localCounts l j).1+(l-2)*(localCounts l j).2) = (l-1)^(j+1)
    rw [pow_succ,←ih]
    ring

theorem localDifference (l : ℤ) (j : ℕ) :
    (localCounts l j).1 - (localCounts l j).2 = (-1:ℤ)^j := by
  induction j with
  | zero => simp [localCounts]
  | succ j ih =>
    change (l-1)*(localCounts l j).2 -
      ((localCounts l j).1+(l-2)*(localCounts l j).2) = (-1:ℤ)^(j+1)
    rw [pow_succ,←ih]
    ring

theorem zeroSix (l : ℤ) :
    l*(localCounts l 6).1=(l-1)^6+(l-1) := by
  have H := localTotal l 6
  have J := localDifference l 6
  norm_num only [neg_pow,Even.neg_pow (by decide : Even 6),one_pow] at J
  linear_combination H+(l-1)*J

theorem nonzeroSix (l : ℤ) :
    l*(localCounts l 6).2=(l-1)^6-1 := by
  have H := localTotal l 6
  have J := localDifference l 6
  norm_num only [neg_pow,Even.neg_pow (by decide : Even 6),one_pow] at J
  linear_combination H-J

/-- Exact rational gap in the reported Baker–Harman sieve constants. -/
theorem densityGap : (1:ℚ)/4-(232/100)*(2/100)>1/5 := by norm_num

/-- Exponents from the central collision Cauchy bound. -/
theorem fourthExponent :
    (3*((4/7:ℚ)+1/1000)+1-7*((1/4:ℚ)-1/1000))/2=341/700 := by norm_num

theorem sixthExponent :
    (3*((4/7:ℚ)+1/1000)+1-11*((1/4:ℚ)-1/1000))/2=-(19/1750:ℚ) := by norm_num

/-- An approximating real value with error <1/2 identifies at most
one nonnegative integer. -/
theorem uniqueRounding (P Q : ℕ) (U err : ℝ)
    (hP : |U-(P:ℝ)|≤err) (hQ : |U-(Q:ℝ)|≤err) (he : err<1/2) :
    P=Q := by
  by_contra hn
  rcases lt_or_gt_of_ne hn with h | h
  · have hh : (P:ℝ)+1≤(Q:ℝ) := by exact_mod_cast (show P+1≤Q by omega)
    linarith [(abs_le.mp hP).2,(abs_le.mp hQ).1]
  · have hh : (Q:ℝ)+1≤(P:ℝ) := by exact_mod_cast (show Q+1≤P by omega)
    linarith [(abs_le.mp hQ).2,(abs_le.mp hP).1]

#print axioms localTotal
#print axioms localDifference
#print axioms zeroSix
#print axioms nonzeroSix
#print axioms densityGap
#print axioms fourthExponent
#print axioms sixthExponent
#print axioms uniqueRounding
end SixthResonance1073
