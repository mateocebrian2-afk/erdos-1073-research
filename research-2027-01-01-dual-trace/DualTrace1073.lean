import Mathlib.Algebra.Field.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace DualTrace1073

theorem reconstruction {K : Type*} [Field K] (y L C P Q : K)
    (h3 : L*(y*Q)^3=1) (h4 : C*y^4=P^4) :
    L*P^4*Q^3=C*y := by
  calc
    L*P^4*Q^3=L*(C*y^4)*Q^3 := by rw [← h4]
    _=C*y*(L*(y*Q)^3) := by ring
    _=C*y := by rw [h3,mul_one]

theorem anchor {K : Type*} [Field K] (x L C T : K)
    (h3 : L*(x*T)^3=1) (h4 : C*x^4=1) :
    L*T^3=C*x := by
  have hh : C*x^4=(1:K)^4 := by simpa using h4
  simpa using reconstruction x L C 1 T h3 hh

theorem negativeIff {K : Type*} [Field K] (y L C P Q : K) (hC : C≠0)
    (h3 : L*(y*Q)^3=1) (h4 : C*y^4=P^4) :
    y= -1 ↔ P^4=C ∧ L*Q^3= -1 := by
  constructor
  · intro hy
    rw [hy] at h3 h4
    constructor
    · linear_combination -h4
    · linear_combination -h3
  · rintro ⟨hp,hs⟩
    have hr := reconstruction y L C P Q h3 h4
    rw [hp] at hr
    have hm : L*C*Q^3= -C := by
      calc
        L*C*Q^3=C*(L*Q^3) := by ring
        _= -C := by rw [hs]; ring
    have hz : C*(y+1)=0 := by linear_combination -hr+hm
    have hy := (mul_eq_zero.mp hz).resolve_left hC
    linear_combination hy

theorem positiveIff {K : Type*} [Field K] (y L C P Q : K) (hC : C≠0)
    (h3 : L*(y*Q)^3=1) (h4 : C*y^4=P^4) :
    y=1 ↔ P^4=C ∧ L*Q^3=1 := by
  constructor
  · intro hy
    rw [hy] at h3 h4
    exact ⟨by simpa using h4.symm, by simpa using h3⟩
  · rintro ⟨hp,hs⟩
    have hr := reconstruction y L C P Q h3 h4
    rw [hp] at hr
    have hm : L*C*Q^3=C := by
      calc
        L*C*Q^3=C*(L*Q^3) := by ring
        _=C := by rw [hs,mul_one]
    have hz : C*(y-1)=0 := by linear_combination -hr+hm
    exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hC)

theorem squareSign {K : Type*} [Field K] (y : K) (h : y^2=1) :
    y=1 ∨ y= -1 := by
  have hz : (y-1)*(y+1)=0 := by linear_combination h
  rcases mul_eq_zero.mp hz with h1 | h2
  · exact Or.inl (sub_eq_zero.mp h1)
  · right; linear_combination h2

theorem rootIff {K : Type*} [Field K] (y L C P Q : K) (hC : C≠0)
    (h3 : L*(y*Q)^3=1) (h4 : C*y^4=P^4) :
    y^2=1 ↔ P^4=C ∧ (L*Q^3=1 ∨ L*Q^3= -1) := by
  constructor
  · intro hr
    rcases squareSign y hr with hy | hy
    · exact ⟨((positiveIff y L C P Q hC h3 h4).mp hy).1,
             Or.inl ((positiveIff y L C P Q hC h3 h4).mp hy).2⟩
    · exact ⟨((negativeIff y L C P Q hC h3 h4).mp hy).1,
             Or.inr ((negativeIff y L C P Q hC h3 h4).mp hy).2⟩
  · rintro ⟨hp,hs | hs⟩
    · have hy := (positiveIff y L C P Q hC h3 h4).mpr ⟨hp,hs⟩
      simp [hy]
    · have hy := (negativeIff y L C P Q hC h3 h4).mpr ⟨hp,hs⟩
      norm_num [hy]

theorem reflection {K : Type*} [Field K] (y z : K)
    (h : y*z= -1) (hy : y^2=1) :
    y= -1 ∨ z= -1 := by
  rcases squareSign y hy with h1 | h2
  · right; simpa [h1] using h
  · exact Or.inl h2

theorem oppositeLabels {K : Type*} [Field K] (x y s : K)
    (hs : s^2=1) (hx : x^2=s) (hy : y^2= -s) :
    x^2=1 ∨ y^2=1 := by
  rcases squareSign s hs with h | h
  · exact Or.inl (hx.trans h)
  · right; rw [hy,h]; ring

#print axioms reconstruction
#print axioms anchor
#print axioms negativeIff
#print axioms positiveIff
#print axioms squareSign
#print axioms rootIff
#print axioms reflection
#print axioms oppositeLabels

end DualTrace1073
