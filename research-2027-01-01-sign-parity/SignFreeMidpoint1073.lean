import ReflectedCollisions1073
import Mathlib.Tactic.LinearCombination

namespace SignFreeMidpoint1073
open HalfCenter1073 ReflectedCollisions1073

/-- An odd reflected witness and Wilson's endpoint give two witnesses
for p. If the short odd-product ratio is -1 at the midpoint prime q,
one of those two indices is forced to work at q, regardless of the
midpoint factorial sign. -/
theorem signFreeCompletion (p q a m : ℕ) (hp : p.Prime) (hqP : q.Prime)
    (hpq : p<q) (hq : q=2*m+1) (hq2 : 2<q)
    (ha : Odd a) (hm : Odd m) (hs : m+a=p-1)
    (hpa : p∣a.factorial+1) (hn : q∣oddProd a+2^a) :
    p*q∣m.factorial+1 ∨ p*q∣(p-1).factorial+1 := by
  letI : Fact p.Prime := ⟨hp⟩
  letI : Fact q.Prime := ⟨hqP⟩
  have hr := reflectOdd p a m ha (by omega) hpa
  have hw := (natHitIff p (p-1)).mpr (ZMod.wilsons_lemma p)
  have hR : (oddProd a : ZMod q)=-(2:ZMod q)^a := by
    rw [← ZMod.natCast_eq_zero_iff] at hn
    push_cast at hn
    exact eq_neg_of_add_eq_zero_left hn
  have hn2 : (2:ZMod q)≠0 := by
    intro hz
    have hd : q∣2 := (ZMod.natCast_eq_zero_iff 2 q).mp (by exact_mod_cast hz)
    exact (not_le_of_gt hq2) (Nat.le_of_dvd (by decide) hd)
  have hu := upperHalf q m a hq
  rw [hR] at hu
  have hrel : (↑(m+a).factorial : ZMod q)=-(m.factorial:ZMod q) := by
    apply mul_right_cancel₀ (pow_ne_zero a hn2)
    simpa [mul_neg,neg_mul] using hu
  have hsign : (-1:ZMod q)^(m+1)=1 := by
    obtain ⟨b,hb⟩ := hm
    rw [hb,show 2*b+1+1=2*(b+1) by omega,pow_mul]
    norm_num
  have hc := reflectedProduct q m m (by omega)
  rw [hsign,←pow_two] at hc
  have hz : ((m.factorial:ZMod q)-1)*((m.factorial:ZMod q)+1)=0 := by
    linear_combination hc
  have hcpr : Nat.Coprime p q := (Nat.coprime_primes hp hqP).mpr (Nat.ne_of_lt hpq)
  rcases mul_eq_zero.mp hz with hplus | hminus
  · have hh := sub_eq_zero.mp hplus
    rw [hh,hs] at hrel
    exact Or.inr (hcpr.mul_dvd_of_dvd_of_dvd hw ((natHitIff q (p-1)).mpr hrel))
  · have hh := eq_neg_of_add_eq_zero_left hminus
    exact Or.inl (hcpr.mul_dvd_of_dvd_of_dvd hr ((natHitIff q m).mpr hh))
#print axioms signFreeCompletion
end SignFreeMidpoint1073
