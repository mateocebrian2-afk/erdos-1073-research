import Mathlib.NumberTheory.Wilson
import Mathlib.Data.Finset.Card

namespace WilsonDirect1073

def W (p : ℕ) : ℕ := ((p-1).factorial + 1)/p

theorem wilsonDvd {p : ℕ} (hp : p.Prime) : p ∣ (p-1).factorial+1 := by
  have hw := (Nat.prime_iff_fac_equiv_neg_one hp.ne_one).mp hp
  rw [← ZMod.natCast_eq_zero_iff, Nat.cast_add, Nat.cast_one,hw,neg_add_cancel]

theorem quotientIdentity {p : ℕ} (hp : p.Prime) : p*W p=(p-1).factorial+1 := by
  simpa [W,Nat.mul_comm] using Nat.div_mul_cancel (wilsonDvd hp)

/-- Any prime dividing the shifted factorial is no smaller than p. -/
theorem smallestWilsonFactor {p q : ℕ} (hq : q.Prime)
    (hd : q ∣ (p-1).factorial+1) : p ≤ q := by
  by_contra! h
  have hf : q ∣ (p-1).factorial := Nat.dvd_factorial hq.pos (by omega)
  exact hq.not_dvd_one ((Nat.dvd_add_iff_right hf).mpr hd)

theorem quotientPair {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hd : q ∣ W p) : p*q ∣ (p-1).factorial+1 ∧ p ≤ q := by
  obtain ⟨z,hz⟩ := hd
  have hpair : p*q ∣ (p-1).factorial+1 := by
    refine ⟨z, ?_⟩
    rw [← quotientIdentity hp,hz,Nat.mul_assoc]
  have hqf : q ∣ (p-1).factorial+1 := (dvd_mul_left q p).trans hpair
  exact ⟨hpair,smallestWilsonFactor hq hqf⟩

/-- Sorted prime products (including prime squares) uniquely identify
both labels. -/
theorem sortedPrimeProduct (p q r s : ℕ)
    (hp : p.Prime) (_hq : q.Prime) (hr : r.Prime) (hs : s.Prime)
    (hpq : p≤q) (hrs : r≤s) (he : p*q=r*s) : p=r ∧ q=s := by
  have hd : p ∣ r*s := by rw [←he]; exact dvd_mul_right p q
  rcases hp.dvd_mul.mp hd with hd | hd
  · have hp_r := (Nat.prime_dvd_prime_iff_eq hp hr).mp hd
    subst r
    exact ⟨rfl,Nat.eq_of_mul_eq_mul_left hp.pos he⟩
  · have hp_s := (Nat.prime_dvd_prime_iff_eq hp hs).mp hd
    subst s
    have hq_r : q=r := by
      apply Nat.eq_of_mul_eq_mul_left hp.pos
      simpa [Nat.mul_comm] using he
    omega

/-- Count actual polynomial-cutoff Wilson cofactor incidences with no
multiplicity loss, including the square case q=p. -/
theorem directWilsonBound (E : Finset (ℕ × ℕ)) (N K : ℕ)
    (h : ∀ e ∈ E, e.1.Prime ∧ e.2.Prime ∧ e.1≤N ∧
        e.2≤e.1^K ∧ e.2∣W e.1) :
    ∃ T : Finset ℕ, T.card=E.card ∧
      ∀ a ∈ T, a < N^(K+1)+1 ∧
        ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p≤q ∧ a=p*q ∧
          a∣(p-1).factorial+1 := by
  let g := fun e : ℕ × ℕ => e.1*e.2
  have hg : Set.InjOn g (↑E : Set (ℕ × ℕ)) := by
    intro x hx y hy he
    obtain ⟨hp,hq,_,_,hd⟩ := h x hx
    obtain ⟨hr,hs,_,_,he'⟩ := h y hy
    have hxy := sortedPrimeProduct _ _ _ _ hp hq hr hs
      (quotientPair hp hq hd).2 (quotientPair hr hs he').2 he
    exact Prod.ext hxy.1 hxy.2
  refine ⟨E.image g,Finset.card_image_of_injOn hg,?_⟩
  intro a ha
  obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp ha
  obtain ⟨hp,hq,hpN,hqK,hd⟩ := h e he
  obtain ⟨hdvd,hord⟩ := quotientPair hp hq hd
  refine ⟨?_,e.1,e.2,hp,hq,hord,rfl,hdvd⟩
  change e.1*e.2<N^(K+1)+1
  have hu : e.2≤N^K := hqK.trans (Nat.pow_le_pow_left hpN K)
  have hh : e.1*e.2≤N*N^K := Nat.mul_le_mul hpN hu
  rw [pow_succ,Nat.mul_comm (N^K) N]
  exact Nat.lt_succ_of_le hh

/-- Rational exponent cutoff: q^b ≤ p^a implies the admissible product
has b-th power ≤ N^(a+b). In particular a=3,b=2 is the near band p^(3/2). -/
theorem directWilsonRationalBound (E : Finset (ℕ × ℕ)) (N a b : ℕ)
    (h : ∀ e ∈ E, e.1.Prime ∧ e.2.Prime ∧ e.1≤N ∧
        e.2^b≤e.1^a ∧ e.2∣W e.1) :
    ∃ T : Finset ℕ, T.card=E.card ∧
      ∀ m ∈ T, m^b ≤ N^(a+b) ∧
        ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p≤q ∧ m=p*q ∧
          m∣(p-1).factorial+1 := by
  let g := fun e : ℕ × ℕ => e.1*e.2
  have hg : Set.InjOn g (↑E : Set (ℕ × ℕ)) := by
    intro x hx y hy he
    obtain ⟨hp,hq,_,_,hd⟩ := h x hx
    obtain ⟨hr,hs,_,_,he'⟩ := h y hy
    have hxy := sortedPrimeProduct _ _ _ _ hp hq hr hs
      (quotientPair hp hq hd).2 (quotientPair hr hs he').2 he
    exact Prod.ext hxy.1 hxy.2
  refine ⟨E.image g,Finset.card_image_of_injOn hg,?_⟩
  intro m hm
  obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hm
  obtain ⟨hp,hq,hpN,hqK,hd⟩ := h e he
  obtain ⟨hdvd,hord⟩ := quotientPair hp hq hd
  refine ⟨?_,e.1,e.2,hp,hq,hord,rfl,hdvd⟩
  change (e.1*e.2)^b≤N^(a+b)
  rw [mul_pow]
  calc
    e.1^b*e.2^b≤e.1^b*e.1^a := Nat.mul_le_mul_left _ hqK
    _=e.1^(a+b) := by rw [Nat.mul_comm,←pow_add]
    _≤N^(a+b) := Nat.pow_le_pow_left hpN _

#print axioms quotientIdentity
#print axioms smallestWilsonFactor
#print axioms sortedPrimeProduct
#print axioms directWilsonBound
#print axioms directWilsonRationalBound
end WilsonDirect1073
