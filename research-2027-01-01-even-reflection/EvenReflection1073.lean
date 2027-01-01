import HalfCenter1073
import Mathlib.NumberTheory.LucasPrimality
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Ring

namespace EvenReflection1073
open HalfCenter1073

/-- Sign-free exact Wilson completion from an even small factorial-minus hit. -/
theorem evenReflectionWilson (p q a : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hgap : p = q+a) (ha : Even a) (ha0 : 0<a) :
    a.factorial % p = 1 ↔ p*q ∣ (q-1).factorial+1 := by
  letI : Fact p.Prime := ⟨hp⟩
  letI : Fact q.Prime := ⟨hq⟩
  have H := reflectedProduct p a (q-1) (by have := hq.two_le; omega)
  have hsign : (-1:ZMod p)^(a+1) = -1 := by
    obtain ⟨z,hz⟩ := ha
    rw [hz,show z+z+1=2*z+1 by omega,pow_succ,pow_mul]
    norm_num
  rw [hsign] at H
  have hcast : a.factorial % p = 1 ↔ (a.factorial : ZMod p)=1 := by
    have hh := (ZMod.natCast_eq_natCast_iff' a.factorial 1 p).symm
    rw [Nat.mod_eq_of_lt hp.one_lt] at hh
    simpa only [Nat.cast_one] using hh
  constructor
  · intro h
    rw [hcast.mp h,mul_one] at H
    have Hq : q∣(q-1).factorial+1 := by
      exact (natHitIff q (q-1)).mpr (by simpa using ZMod.wilsons_lemma q)
    exact ((Nat.coprime_primes hp hq).mpr (by omega)).mul_dvd_of_dvd_of_dvd
      ((natHitIff p (q-1)).mpr H) Hq
  · intro h
    have hd : p∣(q-1).factorial+1 := dvd_trans (dvd_mul_right p q) h
    rw [(natHitIff p (q-1)).mp hd,neg_one_mul] at H
    exact hcast.mpr (neg_injective H)

/-- Modulo computation on a little-endian bit list. -/
def bitsValue : List Bool → ℕ
  | [] => 0
  | b::bs => bitsValue bs * 2 + if b then 1 else 0

def powBits (m g : ℕ) : List Bool → ℕ
  | [] => 1
  | b::bs =>
    let r := powBits m g bs
    (r*r*(if b then g else 1)) % m

theorem castPowBits (m g : ℕ) (bs : List Bool) :
    (powBits m g bs : ZMod m) = (g:ZMod m)^(bitsValue bs) := by
  induction bs with
  | nil => simp [powBits,bitsValue]
  | cons b bs ih =>
    cases b <;> simp [powBits,bitsValue,ZMod.natCast_mod,Nat.cast_mul,ih,pow_add,pow_mul,pow_two]

theorem power_eval (p g e v : ℕ) (bs : List Bool)
    (he : bitsValue bs=e) (hv : powBits p g bs=v) :
    (g:ZMod p)^e = (v:ZMod p) := by
  rw [← he, ← castPowBits, hv]

theorem power_ne_one (p g e v : ℕ) (bs : List Bool)
    (he : bitsValue bs=e) (hv : powBits p g bs=v)
    (hne : v % p ≠ 1 % p) : (g:ZMod p)^e ≠ 1 := by
  rw [power_eval p g e v bs he hv]
  intro h
  exact hne ((ZMod.natCast_eq_natCast_iff' v 1 p).mp (by simpa using h))

theorem prime_mem_prod (q : ℕ) (hq : q.Prime) (l : List ℕ)
    (hl : ∀ r ∈ l, r.Prime) (hd : q∣l.prod) : q∈l := by
  induction l with
  | nil => exact (hq.not_dvd_one (by simpa using hd)).elim
  | cons r rs ih =>
    rw [List.prod_cons] at hd
    rcases hq.dvd_mul.mp hd with hr | ht
    · have hqr : q=r := (Nat.prime_dvd_prime_iff_eq hq (hl r (by simp))).mp hr
      simp [hqr]
    · exact List.mem_cons.mpr (Or.inr (ih (fun t ht => hl t (by simp [ht])) ht))

theorem primeViaList (p g : ℕ) (l : List ℕ)
    (hprod : l.prod=p-1) (hprime : ∀ r∈l, r.Prime)
    (ha : (g:ZMod p)^(p-1)=1)
    (hn : ∀ r∈l, (g:ZMod p)^((p-1)/r)≠1) : p.Prime := by
  apply lucas_primality p (g:ZMod p) ha
  intro r hr hd
  apply hn r
  exact prime_mem_prod r hr l hprime (by simpa [hprod] using hd)

#print axioms evenReflectionWilson
#print axioms castPowBits
#print axioms primeViaList
end EvenReflection1073
