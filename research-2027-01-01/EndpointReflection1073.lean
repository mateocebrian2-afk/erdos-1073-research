import Mathlib.NumberTheory.Wilson
import Mathlib.Tactic

namespace Endpoint1073

theorem reflectedProduct (p : ℕ) [Fact p.Prime] (e n : ℕ)
    (h : n + e = p - 1) :
    (n.factorial : ZMod p) * (e.factorial : ZMod p) = (-1) ^ (e + 1) := by
  induction e generalizing n with
  | zero =>
    have hn : n = p - 1 := by omega
    subst n
    simpa using ZMod.wilsons_lemma p
  | succ e ih =>
    have hp : 2 ≤ p := (Fact.out : p.Prime).two_le
    have hh : n + 1 + e = p - 1 := by omega
    have heq : n + 1 + (e + 1) = p := by omega
    have hz : (↑(n + 1) : ZMod p) + (↑(e + 1) : ZMod p) = 0 := by
      rw [← Nat.cast_add, heq, ZMod.natCast_self]
    have hn1 : (↑(n + 1) : ZMod p) = -(↑(e + 1) : ZMod p) := eq_neg_of_add_eq_zero_left hz
    have H := ih (n + 1) hh
    rw [Nat.factorial_succ, Nat.cast_mul, hn1] at H
    rw [Nat.factorial_succ, Nat.cast_mul, pow_succ]
    linear_combination -H

theorem reflectedHit (p : ℕ) [Fact p.Prime] (e n : ℕ)
    (h : n + e = p - 1) :
    (n.factorial : ZMod p) = -1 ↔ (e.factorial : ZMod p) = (-1) ^ e := by
  have H := reflectedProduct p e n h
  constructor
  · intro hn
    rw [hn, neg_one_mul, pow_succ, mul_neg_one] at H
    exact neg_injective H
  · intro he
    rw [he, pow_succ] at H
    apply mul_right_cancel₀ (pow_ne_zero e (neg_ne_zero.mpr one_ne_zero : (-1 : ZMod p) ≠ 0))
    rw [H]
    ring

theorem natHitIff (p n : ℕ) :
    p ∣ n.factorial + 1 ↔ (n.factorial : ZMod p) = -1 := by
  rw [← ZMod.natCast_eq_zero_iff, Nat.cast_add, Nat.cast_one]
  exact ⟨eq_neg_of_add_eq_zero_left, fun h => by rw [h]; simp⟩

theorem reflectedPair (p q n e f : ℕ) [Fact p.Prime] [Fact q.Prime]
    (hpq : p ≠ q) (he : n + e = p - 1) (hf : n + f = q - 1) :
    p * q ∣ n.factorial + 1 ↔
      (e.factorial : ZMod p) = (-1) ^ e ∧
      (f.factorial : ZMod q) = (-1) ^ f := by
  rw [← reflectedHit p e n he, ← reflectedHit q f n hf, ← natHitIff p n,
      ← natHitIff q n]
  constructor
  · intro h
    exact ⟨dvd_trans (dvd_mul_right p q) h, dvd_trans (dvd_mul_left q p) h⟩
  · rintro ⟨hp,hq⟩
    exact ((Nat.coprime_primes (Fact.out : p.Prime) (Fact.out : q.Prime)).mpr hpq).mul_dvd_of_dvd_of_dvd hp hq

/-- Distinct increasing prime pairs give different composite products. -/
theorem orderedPrimeProduct (a r b s : ℕ) (ha : a.Prime) (hr : r.Prime)
    (hb : b.Prime) (hs : s.Prime) (har : a < r) (hbs : b < s)
    (heq : a*r = b*s) : a=b ∧ r=s := by
  have hd : a ∣ b*s := by rw [← heq]; exact dvd_mul_right a r
  rcases ha.dvd_mul.mp hd with hd | hd
  · have hab := (Nat.prime_dvd_prime_iff_eq ha hb).mp hd
    subst b
    exact ⟨rfl, Nat.eq_of_mul_eq_mul_left ha.pos heq⟩
  · have has := (Nat.prime_dvd_prime_iff_eq ha hs).mp hd
    subst s
    have hrb : r=b := by
      apply Nat.eq_of_mul_eq_mul_left ha.pos
      simpa [Nat.mul_comm] using heq
    omega

/-- The arithmetic sign disjunction used by a central graph edge. -/
theorem oppositeSigns (p : ℕ) [Fact p.Prime] (x y : ZMod p)
    (hs : x+y=0) (hp : x*y = -1) :
    (x = -1 ∧ y = 1) ∨ (x = 1 ∧ y = -1) := by
  have hx : x = -y := eq_neg_of_add_eq_zero_left hs
  rw [hx] at hp
  have hsq : y*y=1 := by linear_combination -hp
  have hz : (y-1)*(y+1)=0 := by linear_combination hsq
  rcases mul_eq_zero.mp hz with h | h
  · have hy : y=1 := sub_eq_zero.mp h
    exact Or.inl ⟨by rw [hx,hy],hy⟩
  · have hy : y= -1 := eq_neg_of_add_eq_zero_left h
    exact Or.inr ⟨by rw [hx,hy]; simp,hy⟩

#print axioms reflectedProduct
#print axioms reflectedHit
#print axioms reflectedPair
#print axioms orderedPrimeProduct
#print axioms oppositeSigns
end Endpoint1073
