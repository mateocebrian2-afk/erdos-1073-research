import HalfCenter1073
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

namespace CentralUnsigned1073
open HalfCenter1073
open scoped BigOperators

/-- For q=3 mod 4 the actual middle factorial is a square root of one.
Consequently the squared phase equals the normalized short odd product. -/
theorem midpointOne (q m : ℕ) [Fact q.Prime] (hq : q=2*m+1) (hm : Odd m) :
    (m.factorial : ZMod q)^2 = 1 := by
  have H := reflectedProduct q m m (by omega)
  rw [←pow_two] at H
  obtain ⟨j,hj⟩ := hm
  have he : m+1=2*(j+1) := by omega
  have hone : (-1:ZMod q)^(m+1)=1 := by
    rw [he,pow_mul]
    norm_num
  rw [hone] at H
  exact H

theorem centralSquare (q m k : ℕ) [Fact q.Prime]
    (hq : q=2*m+1) (hm : Odd m) :
    ((m+k).factorial : ZMod q)^2*(2:ZMod q)^(2*k) =
      (oddProd k : ZMod q)^2 := by
  have hs := upperHalf q m k hq
  have hs2 : ((m+k).factorial : ZMod q)^2*(2:ZMod q)^(2*k) =
      (m.factorial:ZMod q)^2*(oddProd k:ZMod q)^2 := by
    rw [show (2*k:ℕ)=k*2 by omega, pow_mul, ←mul_pow, hs, mul_pow]
  rw [midpointOne q m hq hm,one_mul] at hs2
  exact hs2

/-- Odd factors in the interval i+1,...,i+d, independent of the modulus. -/
def oddTail (i : ℕ) : ℕ → ℕ
  | 0 => 1
  | d+1 => oddTail i d * (2*(i+d)+1)

theorem oddProdAppend (i d : ℕ) :
    oddProd (i+d) = oddProd i * oddTail i d := by
  induction d with
  | zero => simp [oddTail]
  | succ d ih =>
    rw [show i+(d+1)=i+d+1 by omega, oddProd, ih, oddTail, mul_assoc]

theorem oddTailModTwo (i d : ℕ) : oddTail i d % 2 = 1 := by
  induction d with
  | zero => simp [oddTail]
  | succ d ih =>
    rw [oddTail,Nat.mul_mod,ih]
    have h : (2*(i+d)+1)%2=1 := by omega
    rw [h]

theorem powerTwoModTwo (d : ℕ) (hd : 0<d) : (2:ℕ)^d % 2 = 0 := by
  cases d with
  | zero => omega
  | succ d =>
    rw [pow_succ,Nat.mul_mod]
    norm_num

/-- Both collision integers are nonzero: one subtracts an even positive
integer from an odd one, the other adds positive terms. -/
theorem tailNonzero (i d : ℕ) (hd : 0<d) :
    (oddTail i d : ℤ)-(2:ℤ)^d ≠ 0 ∧ (oddTail i d : ℤ)+(2:ℤ)^d ≠ 0 := by
  constructor
  · intro h
    have hh : oddTail i d=(2:ℕ)^d := by exact_mod_cast (sub_eq_zero.mp h)
    have h2 := oddTailModTwo i d
    rw [hh,powerTwoModTwo d hd] at h2
    omega
  · positivity

/-- A collision between two normalized odd products reduces to the
short tail congruence after cancelling units. The parameter e is +1 or -1. -/
theorem collisionTail (q i d : ℕ) [Fact q.Prime] (e : ZMod q)
    (hA : (oddProd i:ZMod q)≠0) (h2 : (2:ZMod q)≠0)
    (h : (oddProd (i+d):ZMod q)*(2:ZMod q)^i =
             e*(oddProd i:ZMod q)*(2:ZMod q)^(i+d)) :
    (oddTail i d:ZMod q)=e*(2:ZMod q)^d := by
  have hNZ : (oddProd i:ZMod q)*(2:ZMod q)^i≠0 :=
    mul_ne_zero hA (pow_ne_zero _ h2)
  apply mul_left_cancel₀ hNZ
  calc
    _ = (oddProd (i+d):ZMod q)*(2:ZMod q)^i := by
      rw [oddProdAppend,Nat.cast_mul]
      ring
    _ = e*(oddProd i:ZMod q)*(2:ZMod q)^(i+d) := h
    _ = _ := by rw [pow_add]; ring

theorem plusCollision (q i d : ℕ) [Fact q.Prime]
    (hA : (oddProd i:ZMod q)≠0) (h2 : (2:ZMod q)≠0)
    (h : (oddProd (i+d):ZMod q)*(2:ZMod q)^i =
             (oddProd i:ZMod q)*(2:ZMod q)^(i+d)) :
    (q:ℤ) ∣ (oddTail i d:ℤ)-(2:ℤ)^d := by
  have hh := collisionTail q i d 1 hA h2 (by simpa using h)
  rw [←ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast
  rw [sub_eq_zero]
  simpa using hh

theorem minusCollision (q i d : ℕ) [Fact q.Prime]
    (hA : (oddProd i:ZMod q)≠0) (h2 : (2:ZMod q)≠0)
    (h : (oddProd (i+d):ZMod q)*(2:ZMod q)^i =
             -((oddProd i:ZMod q)*(2:ZMod q)^(i+d))) :
    (q:ℤ) ∣ (oddTail i d:ℤ)+(2:ℤ)^d := by
  have hh := collisionTail q i d (-1) hA h2 (by simpa [mul_assoc] using h)
  rw [←ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast
  rw [hh]
  simp

/-- Finite squared energy inequality, with no phase averaging. -/
theorem momentEnergy {ι : Type*} (T : Finset ι) (f w : ι→ℝ) (s : ℕ) :
    (∑ i∈T, f i*(w i)^s)^2 ≤
      (∑ i∈T, (f i)^2)*(∑ i∈T, (w i)^(s*2)) := by
  simpa only [pow_mul] using Finset.sum_mul_sq_le_sq_mul_sq T f (fun i => (w i)^s)

#print axioms midpointOne
#print axioms centralSquare
#print axioms oddProdAppend
#print axioms tailNonzero
#print axioms collisionTail
#print axioms plusCollision
#print axioms minusCollision
#print axioms momentEnergy
end CentralUnsigned1073
