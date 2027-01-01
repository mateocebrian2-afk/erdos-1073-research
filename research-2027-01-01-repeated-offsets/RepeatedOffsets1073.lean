import HalfCenter1073
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace RepeatedOffsets1073
open HalfCenter1073

/-- Ratio of odd products at k and k+h (the denominator is 2^h). -/
def tailProd (k : ℕ) : ℕ → ℕ
  | 0 => 1
  | h+1 => tailProd k h * (2*(k+h)+1)

theorem oddProd_tail (k h : ℕ) :
    oddProd (k+h)=oddProd k*tailProd k h := by
  induction h with
  | zero => simp [tailProd]
  | succ h ih =>
      rw [show k+(h+1)=k+h+1 by omega,oddProd,tailProd,ih]
      ring

theorem twoNZ (q : ℕ) [Fact q.Prime] (hq : 2<q) :
    (2:ZMod q)≠0 := by
  intro hf
  have hd : q∣2 := (ZMod.natCast_eq_zero_iff 2 q).mp (by exact_mod_cast hf)
  exact (not_le_of_gt hq) (Nat.le_of_dvd (by decide) hd)

/-- Exact polynomial gcd criterion, conditional only on the first norm hit.
No sign of the central factorial is used. -/
theorem repeatedNormIff (q m k h : ℕ) [Fact q.Prime] (hq : 2<q)
    (he : Even (m+k)) (hh : Even h) (hn : (q:ℤ)∣norm k) :
    (q:ℤ)∣norm (k+h) ↔
      (q:ℤ)∣((tailProd k h : ℤ)-(2:ℤ)^h) ∨
      (q:ℤ)∣((tailProd k h : ℤ)+(2:ℤ)^h) := by
  have he' : Even (m+(k+h)) := by
    simpa [Nat.add_assoc] using he.add hh
  have H := (normCondition q m k he).mp hn
  rw [normCondition q m (k+h) he',oddProd_tail,Nat.cast_mul,mul_pow]
  rw [←mul_assoc,H,show 2*(k+h)=2*k+2*h by omega,pow_add]
  rw [mul_right_inj' (pow_ne_zero _ (twoNZ q hq))]
  rw [←ZMod.intCast_zmod_eq_zero_iff_dvd,←ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast
  constructor
  · intro hs
    have hz : ((tailProd k h:ZMod q)-2^h)*((tailProd k h:ZMod q)+2^h)=0 := by
      rw [show (2*h:ℕ)=h*2 by omega,pow_mul] at hs
      linear_combination hs
    exact mul_eq_zero.mp hz
  · intro hs
    rw [show (2*h:ℕ)=h*2 by omega,pow_mul]
    rcases hs with hs | hs
    · rw [sub_eq_zero.mp hs]
    · rw [eq_neg_of_add_eq_zero_left hs]; ring

/-- Three successive even offsets cannot all have norm hits modulo a prime
larger than 7. The calculation works directly in the residue field. -/
theorem threeEvenImpossible (q : ℕ) [Fact q.Prime] (hq : 7<q)
    (x : ZMod q)
    (ha : ((x-3)*(x-1))^2=16)
    (hb : ((x+1)*(x+3))^2=16) : False := by
  have h2 := twoNZ q (by omega)
  have h8 : (8:ZMod q)≠0 := by
    have h := pow_ne_zero 3 h2
    norm_num at h
    exact h
  have h4 : (4:ZMod q)≠0 := by
    have h := pow_ne_zero 2 h2
    norm_num at h
    exact h
  have h7 : (7:ZMod q)≠0 := by
    intro hz
    have hd : q∣7 := (ZMod.natCast_eq_zero_iff 7 q).mp (by exact_mod_cast hz)
    exact (not_le_of_gt hq) (Nat.le_of_dvd (by decide) hd)
  have hs : ((x-3)*(x-1)-4)*((x-3)*(x-1)+4)=0 := by linear_combination ha
  have ht : ((x+1)*(x+3)-4)*((x+1)*(x+3)+4)=0 := by linear_combination hb
  rcases mul_eq_zero.mp hs with hs | hs <;> rcases mul_eq_zero.mp ht with ht | ht
  · have hh : (8:ZMod q)*x=0 := by linear_combination ht-hs
    have hx := (mul_eq_zero.mp hh).resolve_left h8
    rw [hx] at hs
    have h1 : (1:ZMod q)=0 := by linear_combination -hs
    exact one_ne_zero h1
  · have hh : (8:ZMod q)*(x+1)=0 := by linear_combination ht-hs
    have hx := eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp hh).resolve_left h8)
    rw [hx] at hs
    have hz : (4:ZMod q)=0 := by linear_combination hs
    exact h4 hz
  · have hh : (8:ZMod q)*(x-1)=0 := by linear_combination ht-hs
    have hx := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left h8)
    rw [hx] at ht
    have hz : (4:ZMod q)=0 := by linear_combination ht
    exact h4 hz
  · have hh : (8:ZMod q)*x=0 := by linear_combination ht-hs
    have hx := (mul_eq_zero.mp hh).resolve_left h8
    rw [hx] at hs
    have hz : (7:ZMod q)=0 := by linear_combination hs
    exact h7 hz

#print axioms repeatedNormIff
#print axioms threeEvenImpossible
end RepeatedOffsets1073
