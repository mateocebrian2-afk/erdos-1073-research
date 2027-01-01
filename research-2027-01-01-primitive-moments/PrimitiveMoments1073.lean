import HalfCenter1073
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace PrimitiveMoments1073
open HalfCenter1073
open scoped BigOperators

/-- Two reflected prime anchors: square condition is exactly the union of
the two possible product divisibilities. -/
theorem reflectedAnchors (q p r : ℕ) [Fact q.Prime]
    (hp : p.Prime) (hr : r.Prime) (hpq : p < q) (hrq : r < q)
    (hs : p+r=q+1) (he : Even (r-1)) :
    ((p-1).factorial : ZMod q)^2 = 1 ↔
      p*q ∣ (p-1).factorial+1 ∨ r*q ∣ (r-1).factorial+1 := by
  have H := reflectedProduct q (r-1) (p-1) (by
    have := hp.two_le
    have := hr.two_le
    omega)
  have heSign : (-1:ZMod q)^(r-1+1) = -1 := by
    obtain ⟨k,hk⟩ := he
    rw [hk, show k+k+1=2*k+1 by omega, pow_succ, pow_mul]
    norm_num
  rw [heSign] at H
  have hqp : q.Prime := Fact.out
  have hwp : p ∣ (p-1).factorial+1 := by
    letI : Fact p.Prime := ⟨hp⟩
    exact (natHitIff p (p-1)).mpr (by simpa using ZMod.wilsons_lemma p)
  have hwr : r ∣ (r-1).factorial+1 := by
    letI : Fact r.Prime := ⟨hr⟩
    exact (natHitIff r (r-1)).mpr (by simpa using ZMod.wilsons_lemma r)
  constructor
  · intro hx
    have hf : (((p-1).factorial : ZMod q)-1)*(((p-1).factorial : ZMod q)+1)=0 := by
      linear_combination hx
    rcases mul_eq_zero.mp hf with h | h
    · have h1 := sub_eq_zero.mp h
      rw [h1,one_mul] at H
      exact Or.inr (((Nat.coprime_primes hr hqp).mpr (by omega)).mul_dvd_of_dvd_of_dvd
        hwr ((natHitIff q (r-1)).mpr H))
    · have h1 := eq_neg_of_add_eq_zero_left h
      exact Or.inl (((Nat.coprime_primes hp hqp).mpr (by omega)).mul_dvd_of_dvd_of_dvd
        hwp ((natHitIff q (p-1)).mpr h1))
  · intro h
    rcases h with h | h
    · have hn := (natHitIff q (p-1)).mp (dvd_trans (dvd_mul_left q p) h)
      rw [hn]
      norm_num
    · have hn := (natHitIff q (r-1)).mp (dvd_trans (dvd_mul_left q r) h)
      rw [hn,mul_neg_one] at H
      have hh := neg_injective H
      rw [hh]
      norm_num

/-- Algebra behind the cancellation of odd characters: the inverse
of a unit-modulus value is its conjugate. -/
theorem oddPairCancellation {K : Type*} [Field K] (a b abar : K)
    (hab : a*b = -1) (hunit : a*abar = 1) : b = -abar := by
  have ha : a ≠ 0 := by
    intro hz
    rw [hz,zero_mul] at hunit
    exact zero_ne_one hunit
  apply mul_left_cancel₀ ha
  rw [hab,mul_neg,hunit]

/-- At every nonhit the Ramanujan score is at most b. The signed
cubic minorant numerator is nonpositive, including negative scores. -/
theorem cubicNonhit (a b : ℝ) (h : a ≤ b) :
    a^3-b*a^2 ≤ 0 := by
  have hh : a^2*(a-b) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg a) (sub_nonpos.mpr h)
  calc
    a^3-b*a^2 = a^2*(a-b) := by ring
    _ ≤ 0 := hh

theorem cubicMinorant (a b : ℝ) (hit : Prop) [Decidable hit]
    (hhit : hit → a=1) (hno : ¬hit → a≤b) (hb : b<1) :
    (a^3-b*a^2)/(1-b) ≤ (if hit then 1 else 0) := by
  have hd : 0<1-b := by linarith
  by_cases h : hit
  · rw [if_pos h,hhit h]
    apply (div_le_iff₀ hd).mpr
    norm_num
  · rw [if_neg h]
    exact div_nonpos_of_nonpos_of_nonneg (cubicNonhit a b (hno h)) (le_of_lt hd)

/-- Signed odd powers ignore negative nonhits for an upper bound. -/
theorem fifthNonhit (a b : ℝ) (hb : 0≤b) (h : a≤b) :
    a^5 ≤ b^5 := by
  by_cases ha : 0≤a
  · exact pow_le_pow_left₀ ha h 5
  · have hn : 0≤(-a)^5 := pow_nonneg (by linarith) _
    have hb' : 0≤b^5 := pow_nonneg hb _
    have he : a^5 = -((-a)^5) := by ring
    linarith

theorem fifthBound {ι : Type*} (T : Finset ι) (score : ι → ℝ)
    (hit : ι → Prop) [DecidablePred hit] (b : ℝ) (hb : 0≤b)
    (hHit : ∀ i∈T, hit i → score i=1)
    (hNo : ∀ i∈T, ¬hit i → score i≤b) :
    (∑ i∈T, (score i)^5) ≤
      (∑ i∈T, (if hit i then (1:ℝ) else 0)) + (T.card:ℝ)*b^5 := by
  have hi : ∀ i∈T, (score i)^5 ≤ (if hit i then (1:ℝ) else 0)+b^5 := by
    intro i hi
    by_cases h : hit i
    · rw [if_pos h,hHit i hi h]
      have hbb : 0≤b^5 := pow_nonneg hb _
      norm_num
      linarith
    · rw [if_neg h,zero_add]
      exact fifthNonhit (score i) b hb (hNo i hi h)
  calc
    (∑ i∈T, (score i)^5) ≤ ∑ i∈T, ((if hit i then (1:ℝ) else 0)+b^5) :=
      Finset.sum_le_sum hi
    _ = _ := by rw [Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul]

#print axioms reflectedAnchors
#print axioms oddPairCancellation
#print axioms cubicMinorant
#print axioms fifthBound
end PrimitiveMoments1073
