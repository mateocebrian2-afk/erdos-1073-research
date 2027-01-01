import Mathlib.NumberTheory.Wilson
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

namespace HalfCenter1073

/-- Odd double factorial (2k-1)!!. -/
def oddProd : ℕ → ℕ
  | 0 => 1
  | k+1 => oddProd k * (2*k+1)

/-- Reflection, as in EndpointReflection1073 of the earlier stage. -/
theorem reflectedProduct (q : ℕ) [Fact q.Prime] (e n : ℕ)
    (h : n + e = q - 1) :
    (n.factorial : ZMod q) * (e.factorial : ZMod q) = (-1) ^ (e + 1) := by
  induction e generalizing n with
  | zero =>
    have hn : n = q - 1 := by omega
    subst n
    simpa using ZMod.wilsons_lemma q
  | succ e ih =>
    have hp : 2 ≤ q := (Fact.out : q.Prime).two_le
    have hh : n + 1 + e = q - 1 := by omega
    have heq : n + 1 + (e + 1) = q := by omega
    have hz : (↑(n + 1) : ZMod q) + (↑(e + 1) : ZMod q) = 0 := by
      rw [← Nat.cast_add, heq, ZMod.natCast_self]
    have hn1 : (↑(n + 1) : ZMod q) = -(↑(e + 1) : ZMod q) := eq_neg_of_add_eq_zero_left hz
    have H := ih (n + 1) hh
    rw [Nat.factorial_succ, Nat.cast_mul, hn1] at H
    rw [Nat.factorial_succ, Nat.cast_mul, pow_succ]
    linear_combination -H

/-- The factor 2(m+j) reduces to 2j-1 modulo q=2m+1. -/
theorem upperHalf (q m k : ℕ) (hq : q = 2*m+1) :
    ((m+k).factorial : ZMod q)*(2:ZMod q)^k =
      (m.factorial : ZMod q)*(oddProd k : ZMod q) := by
  induction k with
  | zero => simp [oddProd]
  | succ k ih =>
    have hzero : (2:ZMod q)*(m:ZMod q)+1=0 := by
      have hh : ((2*m+1:ℕ):ZMod q)=0 := by rw [← hq, ZMod.natCast_self]
      push_cast at hh
      exact hh
    rw [show m+(k+1)=m+k+1 by omega, Nat.factorial_succ, Nat.cast_mul,
      pow_succ, oddProd, Nat.cast_mul]
    push_cast
    have hh : ((m:ZMod q)+(k:ZMod q)+1)*2=2*(k:ZMod q)+1 := by
      linear_combination hzero
    calc
      ((m:ZMod q)+(k:ZMod q)+1)*↑(m+k).factorial*(2^k*2) =
          ((m:ZMod q)+(k:ZMod q)+1)*2*(↑(m+k).factorial*2^k) := by ring
      _ = (2*(k:ZMod q)+1)*(↑(m+k).factorial*2^k) := by rw [hh]
      _ = _ := by rw [ih]; ring

/-- With even reflected indices, the square condition removes the sign:
exactly the two opposite factorial signs occur. -/
theorem halfCenterSigns (q m k : ℕ) [Fact q.Prime]
    (hq : q=2*m+1) (hq2 : 2<q) (hk : k≤m) (he : Even (m+k))
    (hcond : (-1:ZMod q)^(m+1)*(oddProd k : ZMod q)^2=(2:ZMod q)^(2*k)) :
    ((↑(m+k).factorial : ZMod q)=-1 ∧ (↑(m-k).factorial : ZMod q)=1) ∨
    ((↑(m+k).factorial : ZMod q)=1 ∧ (↑(m-k).factorial : ZMod q)=-1) := by
  have twoNZ : (2:ZMod q)≠0 := by
    intro h
    have hd : q ∣ 2 := (ZMod.natCast_eq_zero_iff 2 q).mp (by exact_mod_cast h)
    exact (not_le_of_gt hq2) (Nat.le_of_dvd (by decide) hd)
  have hc := reflectedProduct q m m (by omega)
  have hs := upperHalf q m k hq
  have hs2 : ((↑(m+k).factorial : ZMod q)^2)*(2:ZMod q)^(2*k) =
      ((m.factorial:ZMod q)^2)*(oddProd k:ZMod q)^2 := by
    rw [show (2*k:ℕ)=k*2 by omega, pow_mul, ← mul_pow, hs, mul_pow]
  rw [← pow_two] at hc
  rw [hc, hcond] at hs2
  have hx : (↑(m+k).factorial : ZMod q)^2=1 := by
    apply mul_right_cancel₀ (pow_ne_zero _ twoNZ)
    simpa using hs2
  have he2 : Even (m-k) := by
    obtain ⟨z,hz⟩ := he
    exact ⟨z-k, by omega⟩
  have hsign : (-1:ZMod q)^(m-k+1)= -1 := by
    obtain ⟨z,hz⟩ := he2
    rw [hz, show z+z+1=2*z+1 by omega, pow_succ, pow_mul]
    norm_num
  have hprod := reflectedProduct q (m-k) (m+k) (by omega)
  rw [hsign] at hprod
  have hfactor : ((↑(m+k).factorial : ZMod q)-1)*((↑(m+k).factorial : ZMod q)+1)=0 := by
    linear_combination hx
  rcases mul_eq_zero.mp hfactor with h | h
  · have hh := sub_eq_zero.mp h
    rw [hh,one_mul] at hprod
    exact Or.inr ⟨hh,hprod⟩
  · have hh := eq_neg_of_add_eq_zero_left h
    rw [hh,neg_one_mul] at hprod
    exact Or.inl ⟨hh,neg_injective hprod⟩


/-- Exact integer norm: q divides it precisely when the two even
reflected indices have opposite unit signs. -/
def norm (k : ℕ) : ℤ := (-1:ℤ)^(k+1)*(oddProd k : ℤ)^2-(2:ℤ)^(2*k)

theorem normCondition (q m k : ℕ) (he : Even (m+k)) :
    (q:ℤ) ∣ norm k ↔
      (-1:ZMod q)^(m+1)*(oddProd k:ZMod q)^2=(2:ZMod q)^(2*k) := by
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, norm]
  push_cast
  rw [sub_eq_zero]
  have hs : (-1:ZMod q)^(m+k)=1 := by
    obtain ⟨z,hz⟩ := he
    rw [hz,show z+z=2*z by omega,pow_mul]
    norm_num
  have hh : (-1:ZMod q)^m=(-1:ZMod q)^k := by
    have hh2 : (-1:ZMod q)^(m+k)*(-1:ZMod q)^k=(-1:ZMod q)^m := by
      rw [←pow_add,show m+k+k=m+2*k by omega,pow_add,pow_mul]
      norm_num
    simpa [hs] using hh2.symm
  have hh' : (-1:ZMod q)^(m+1)=(-1:ZMod q)^(k+1) := by
    calc
      _ = (-1:ZMod q)^m*(-1) := pow_succ _ _
      _ = (-1:ZMod q)^k*(-1) := by rw [hh]
      _ = _ := (pow_succ _ _).symm
  rw [hh']

theorem natHitIff (q n : ℕ) :
    q ∣ n.factorial+1 ↔ (n.factorial:ZMod q)= -1 := by
  rw [← ZMod.natCast_eq_zero_iff,Nat.cast_add,Nat.cast_one]
  exact ⟨eq_neg_of_add_eq_zero_left,fun h => by rw [h]; simp⟩

/-- Both prime anchors eliminate any need to predict the sign of the
central factorial. At least one of the two semiprimes is witnessed. -/
theorem normForcesPair (q m k : ℕ) [Fact q.Prime]
    (hq : q=2*m+1) (hq2 : 2<q) (hk0 : 0<k) (hk : k<m)
    (he : Even (m+k))
    (ha : (m-k+1).Prime) (hb : (m+k+1).Prime)
    (hn : (q:ℤ)∣norm k) :
    (m-k+1)*q ∣ (m-k).factorial+1 ∨
    (m+k+1)*q ∣ (m+k).factorial+1 := by
  have hc := (normCondition q m k he).mp hn
  have h := halfCenterSigns q m k hq hq2 (by omega) he hc
  have pa : (m-k+1).Prime := ha
  have pb : (m+k+1).Prime := hb
  have hqP : q.Prime := Fact.out
  have hpa : m-k+1 ∣ (m-k).factorial+1 := by
    letI : Fact (m-k+1).Prime := ⟨ha⟩
    apply (natHitIff _ _).mpr
    simpa using ZMod.wilsons_lemma (m-k+1)
  have hpb : m+k+1 ∣ (m+k).factorial+1 := by
    letI : Fact (m+k+1).Prime := ⟨hb⟩
    apply (natHitIff _ _).mpr
    simpa using ZMod.wilsons_lemma (m+k+1)
  rcases h with ⟨hu,hl⟩ | ⟨hu,hl⟩
  · right
    exact ((Nat.coprime_primes pb hqP).mpr (by omega)).mul_dvd_of_dvd_of_dvd
      hpb ((natHitIff q (m+k)).mpr hu)
  · left
    exact ((Nat.coprime_primes pa hqP).mpr (by omega)).mul_dvd_of_dvd_of_dvd
      hpa ((natHitIff q (m-k)).mpr hl)

/-- The factor congruence is a standard strong-induction argument:
an integer 3 mod 4 has a prime divisor 3 mod 4. -/
theorem primeFactorThree (n : ℕ) (hn : n % 4=3) :
    ∃ q, q.Prime ∧ q∣n ∧ q%4=3 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have hn1 : n≠1 := by omega
    obtain ⟨q,hq,hdiv⟩ := Nat.exists_prime_and_dvd hn1
    by_cases h3 : q%4=3
    · exact ⟨q,hq,hdiv,h3⟩
    obtain ⟨t,ht⟩ := hdiv
    have hmod : q%4*(t%4)%4=3 := by
      rw [←Nat.mul_mod,←ht,hn]
    have hq1 : q%4=1 := by
      have ha : q%4<4 := Nat.mod_lt _ (by decide)
      have hb : t%4<4 := Nat.mod_lt _ (by decide)
      interval_cases hqr : q%4 <;> interval_cases htr : t%4 <;> simp_all
    have ht3 : t%4=3 := by simpa [hq1] using hmod
    have htlt : t<n := by nlinarith [hq.two_le,show 0<t by omega]
    obtain ⟨r,hr,hrd,hr3⟩ := ih t htlt ht3
    exact ⟨r,hr,by rw [ht]; exact dvd_mul_of_dvd_right hrd _,hr3⟩

/-- Two coprime odd norm factors force distinct primes 3 mod 4,
given their residue and coprimality hypotheses. -/
theorem twoThreeFactors (a b : ℕ) (ha : a%4=3) (hb : b%4=3)
    (hc : a.Coprime b) :
    ∃ q r, q.Prime ∧ r.Prime ∧ q%4=3 ∧ r%4=3 ∧ q∣a ∧ r∣b ∧ q≠r := by
  obtain ⟨q,hq,hqa,hq3⟩ := primeFactorThree a ha
  obtain ⟨r,hr,hrb,hr3⟩ := primeFactorThree b hb
  refine ⟨q,r,hq,hr,hq3,hr3,hqa,hrb,?_⟩
  intro he
  subst r
  have hd : q∣Nat.gcd a b := Nat.dvd_gcd hqa hrb
  rw [hc] at hd
  exact hq.not_dvd_one hd

#print axioms upperHalf
#print axioms halfCenterSigns
#print axioms normCondition
#print axioms normForcesPair
#print axioms primeFactorThree
#print axioms twoThreeFactors

end HalfCenter1073
