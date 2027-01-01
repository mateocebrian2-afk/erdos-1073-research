import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace TwoWitness1073

theorem orderedPrimeProduct (a r b s : ℕ) (ha : a.Prime) (_hr : r.Prime)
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

def product (e : ℕ × ℕ × ℕ) : ℕ := e.2.1*e.2.2

/-- A set of witnessed ordered prime pairs, with at most two witness rows
for each smaller prime, loses at most a factor of two under deduplication
by the product. -/
theorem twoWitnessBound (E : Finset (ℕ × ℕ × ℕ))
    (hprime : ∀ e ∈ E, e.2.1.Prime ∧ e.2.2.Prime ∧ e.2.1<e.2.2)
    (hrows : ∀ p : ℕ, ((E.filter fun e => e.2.1=p).image Prod.fst).card ≤ 2) :
    E.card ≤ 2*(E.image product).card := by
  apply Finset.card_le_mul_card_image E 2
  intro m hm
  obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hm
  let S := E.filter (fun x => product x=product e)
  have heq : ∀ x ∈ S, x.2=e.2 := by
    intro x hx
    obtain ⟨hxE,hxe⟩ := Finset.mem_filter.mp hx
    obtain ⟨ha,hb,hlt⟩ := hprime x hxE
    obtain ⟨hc,hd,hle⟩ := hprime e he
    have hh := orderedPrimeProduct _ _ _ _ ha hb hc hd hlt hle hxe
    exact Prod.ext hh.1 hh.2
  have hinj : Set.InjOn (fun x : ℕ × ℕ × ℕ => x.1) (↑S : Set (ℕ × ℕ × ℕ)) := by
    intro x hx y hy hxy
    exact Prod.ext hxy ((heq x hx).trans (heq y hy).symm)
  have hsub : S.image Prod.fst ⊆ (E.filter fun x => x.2.1=e.2.1).image Prod.fst := by
    intro n hn
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hn
    exact Finset.mem_image.mpr ⟨x,Finset.mem_filter.mpr
      ⟨(Finset.mem_filter.mp hx).1,congrArg Prod.fst (heq x hx)⟩,rfl⟩
  change S.card ≤ 2
  rw [← Finset.card_image_of_injOn hinj]
  exact (Finset.card_le_card hsub).trans (hrows e.2.1)

#print axioms twoWitnessBound
end TwoWitness1073
