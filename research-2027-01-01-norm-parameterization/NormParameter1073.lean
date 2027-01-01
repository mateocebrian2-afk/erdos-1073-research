import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Field.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

namespace NormParameter1073

theorem quarterNorm {a b k U C e : ℤ}
    (h : k*(a^2+b^2)=2*b*U-e*C) :
    (k*a)^2+(k*b-U)^2=U^2-k*e*C := by
  linear_combination k*h

theorem quarterNormReverse {a b k U C e : ℤ}
    (hk : k≠0)
    (h : (k*a)^2+(k*b-U)^2=U^2-k*e*C) :
    k*(a^2+b^2)=2*b*U-e*C := by
  have hz : k*(k*(a^2+b^2)-(2*b*U-e*C))=0 := by
    linear_combination h
  exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hk)

theorem thirdTraceProduct {q L M U C k e : ℤ}
    (he : e^2=1) (hdiv : e*L*U=k*q+C) (hn : 4*q=L^2+27*M^2) :
    (k*q+C)^2+27*U^2*M^2=4*U^2*q := by
  calc
    (k*q+C)^2+27*U^2*M^2 = U^2*(L^2+27*M^2) := by
      rw [← hdiv]
      linear_combination (L^2*U^2)*he
    _ = U^2*(4*q) := by rw [← hn]
    _ = 4*U^2*q := by ring

theorem thirdNorm {q M U C k : ℤ}
    (h : (k*q+C)^2+27*U^2*M^2=4*U^2*q) :
    (k^2*q+k*C-2*U^2)^2+27*(k*U*M)^2=4*U^2*(U^2-k*C) := by
  linear_combination k^2*h

theorem thirdNormReverse {q M U C k : ℤ}
    (hk : k≠0)
    (h : (k^2*q+k*C-2*U^2)^2+27*(k*U*M)^2=4*U^2*(U^2-k*C)) :
    (k*q+C)^2+27*U^2*M^2=4*U^2*q := by
  have hz : k^2*((k*q+C)^2+27*U^2*M^2-4*U^2*q)=0 := by
    linear_combination h
  exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left (pow_ne_zero _ hk))

theorem thirdRecover {q L M U C k e : ℤ}
    (hU : U≠0) (he : e^2=1) (hdiv : e*L*U=k*q+C)
    (h : (k*q+C)^2+27*U^2*M^2=4*U^2*q) :
    4*q=L^2+27*M^2 := by
  rw [← hdiv] at h
  have hz : U^2*(L^2+27*M^2-4*q)=0 := by
    linear_combination h-(L^2*U^2)*he
  exact (sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left (pow_ne_zero _ hU))).symm

theorem rootReduction {K : Type*} [Field K] (v w r : K) (j : ℕ)
    (hw : w≠0) (h : v*r^j=w) :
    (r^j=1 ↔ v=w) := by
  constructor
  · intro hr
    simpa [hr] using h
  · intro hv
    rw [hv] at h
    have hz : w*(r^j-1)=0 := by linear_combination h
    exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hw)

theorem signedRootReduction {K : Type*} [Field K] (v w r : K) (j : ℕ)
    (hw : w≠0) (h : v*r^j=w) :
    (r^j=1 ∨ r^j= -1) ↔ (v=w ∨ v= -w) := by
  constructor
  · rintro (hr | hr)
    · exact Or.inl ((rootReduction v w r j hw h).mp hr)
    · right
      rw [hr] at h
      linear_combination -h
  · rintro (hv | hv)
    · exact Or.inl ((rootReduction v w r j hw h).mpr hv)
    · right
      rw [hv] at h
      have hz : w*(r^j+1)=0 := by linear_combination -h
      have hr := (mul_eq_zero.mp hz).resolve_left hw
      linear_combination hr

#print axioms quarterNorm
#print axioms quarterNormReverse
#print axioms thirdTraceProduct
#print axioms thirdNorm
#print axioms thirdNormReverse
#print axioms thirdRecover
#print axioms rootReduction
#print axioms signedRootReduction

end NormParameter1073
