import HalfCenter1073
import Mathlib.Data.Finset.Card

namespace ReflectedCollisions1073
open HalfCenter1073

/-- An odd small factorial witness can be reflected to a large one. -/
theorem reflectOdd (p a m : ℕ) [Fact p.Prime] (ha : Odd a)
    (hs : a+m=p-1) (hd : p∣a.factorial+1) : p∣m.factorial+1 := by
  have H := reflectedProduct p a m (by omega)
  have hsign : (-1:ZMod p)^(a+1)=1 := by
    obtain ⟨b,hb⟩ := ha
    rw [hb,show 2*b+1+1=2*(b+1) by omega,pow_mul]
    norm_num
  have hh := (natHitIff p a).mp hd
  rw [hh,hsign,mul_neg_one] at H
  apply (natHitIff p m).mpr
  linear_combination -H

/-- Two odd inputs at distinct prime moduli give a composite divisor
at their common reflected row. No modular factorial at that row is needed. -/
theorem reflectPair (p q a b m : ℕ) (hp : p.Prime) (hq : q.Prime)
    (hpq : p≠q) (ha : Odd a) (hb : Odd b)
    (hs : a+m=p-1) (ht : b+m=q-1)
    (hpa : p∣a.factorial+1) (hqb : q∣b.factorial+1) :
    p*q∣m.factorial+1 := by
  letI : Fact p.Prime := ⟨hp⟩
  letI : Fact q.Prime := ⟨hq⟩
  exact ((Nat.coprime_primes hp hq).mpr hpq).mul_dvd_of_dvd_of_dvd
    (reflectOdd p a m ha hs hpa) (reflectOdd q b m hb ht hqb)

theorem orderedProducts {p q r s : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hr : r.Prime) (hs : s.Prime) (hpq : p<q) (hrs : r<s)
    (he : p*q=r*s) : p=r ∧ q=s := by
  have hd : p∣r*s := by rw [←he]; exact dvd_mul_right p q
  rcases hp.dvd_mul.mp hd with hd | hd
  · have hpr := (Nat.prime_dvd_prime_iff_eq hp hr).mp hd
    subst r
    exact ⟨rfl,Nat.eq_of_mul_eq_mul_left hp.pos he⟩
  · have hps := (Nat.prime_dvd_prime_iff_eq hp hs).mp hd
    subst s
    have hqr : q=r := by
      apply Nat.eq_of_mul_eq_mul_left hp.pos
      simpa [Nat.mul_comm] using he
    omega

/-- If many distinct labels participate in reflected collisions, then
the squarefree semiprime count is at least half the label count.
Only finite incidence conditions; no independence assumption. -/
theorem reflectedLabelBound (E : Finset (ℕ × ℕ)) (H Q : ℕ)
    (hE : ∀ e∈E, e.1.Prime ∧ e.2.Prime ∧ e.1<e.2 ∧ e.2≤2*Q ∧
        ∃ a b m : ℕ, a≤H ∧ b≤H ∧ Odd a ∧ Odd b ∧
          a+m=e.1-1 ∧ b+m=e.2-1 ∧
          e.1∣a.factorial+1 ∧ e.2∣b.factorial+1) :
    ∃ T : Finset ℕ, T.card=E.card ∧
      ((E.image Prod.fst)∪(E.image Prod.snd)).card≤2*T.card ∧
      ∀ d∈T, 1<d ∧ ¬d.Prime ∧ d<4*Q^2+1 ∧
         ∃ m : ℕ, d∣m.factorial+1 := by
  let f := fun e : ℕ × ℕ => e.1*e.2
  have hf : Set.InjOn f (↑E : Set (ℕ × ℕ)) := by
    intro x hx y hy he
    obtain ⟨hp,hq,hpq,_,_⟩ := hE x hx
    obtain ⟨hr,hs,hrs,_,_⟩ := hE y hy
    exact Prod.ext (orderedProducts hp hq hr hs hpq hrs he).1
      (orderedProducts hp hq hr hs hpq hrs he).2
  let T := E.image f
  have hcard : T.card=E.card := Finset.card_image_of_injOn hf
  refine ⟨T,hcard,?_,?_⟩
  · rw [hcard,two_mul]
    exact (Finset.card_union_le _ _).trans
      (Nat.add_le_add Finset.card_image_le Finset.card_image_le)
  · intro d hd
    obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hd
    obtain ⟨hp,hq,hpq,hQ,a,b,m,_,_,ha,hb,hs,ht,hpa,hqb⟩ := hE e he
    have hproper : e.1<e.1*e.2 := by
      have h := Nat.mul_le_mul_left e.1 hq.two_le
      have hp0 := hp.pos
      omega
    have hdvd : e.1∣e.1*e.2 := dvd_mul_right _ _
    have hbound : e.1*e.2≤(2*Q)*(2*Q) := Nat.mul_le_mul (by omega) hQ
    have hsq : (2*Q)*(2*Q)=4*Q^2 := by ring
    change 1<e.1*e.2 ∧ ¬(e.1*e.2).Prime ∧ e.1*e.2<4*Q^2+1 ∧ _
    refine ⟨by have hp2 := hp.two_le; omega,?_,by omega,?_⟩
    · intro hdP
      exact (Nat.ne_of_lt hproper) ((Nat.prime_dvd_prime_iff_eq hp hdP).mp hdvd)
    · exact ⟨m,reflectPair e.1 e.2 a b m hp hq (by omega) ha hb hs ht hpa hqb⟩

#print axioms reflectOdd
#print axioms reflectPair
#print axioms reflectedLabelBound
end ReflectedCollisions1073
