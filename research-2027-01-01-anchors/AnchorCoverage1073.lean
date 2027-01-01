import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

open Finset
open scoped BigOperators

namespace AnchorCoverage1073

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

/-- Assign each distinct low prime label one actual factorial witness.
Any high-prime incidence at the assigned row yields a distinct product,
including when many anchors share a row or high labels repeat between rows. -/
theorem anchoredWeightedCount
    (P : Finset ℕ) (f : ℕ → ℕ) (U : ℕ → Finset ℕ) (Y Q : ℕ)
    (hp : ∀ p ∈ P, p.Prime ∧ p ≤ Y ∧ p ∣ (f p).factorial + 1)
    (hq : ∀ p ∈ P, ∀ q ∈ U (f p), q.Prime ∧ Y < q ∧ q ≤ Q ∧
        q ∣ (f p).factorial + 1) :
    ∃ T : Finset ℕ, T.card = ∑ p ∈ P, (U (f p)).card ∧
      ∀ m ∈ T, m < Y*Q+1 ∧ ∃ a b n : ℕ,
        a.Prime ∧ b.Prime ∧ a < b ∧ m = a*b ∧
        m ∣ n.factorial+1 := by
  let E : Finset (Σ _ : ℕ, ℕ) := P.sigma (fun p => U (f p))
  let g : (Σ _ : ℕ, ℕ) → ℕ := fun x => x.1*x.2
  have inj : Set.InjOn g (↑E : Set (Σ _ : ℕ, ℕ)) := by
    intro x hx y hy he
    obtain ⟨hxP,hxU⟩ := Finset.mem_sigma.mp hx
    obtain ⟨hyP,hyU⟩ := Finset.mem_sigma.mp hy
    obtain ⟨hxprime,hxY,_⟩ := hp x.1 hxP
    obtain ⟨hyprime,hyY,_⟩ := hp y.1 hyP
    obtain ⟨hxq,hYx,_,_⟩ := hq x.1 hxP x.2 hxU
    obtain ⟨hyq,hYy,_,_⟩ := hq y.1 hyP y.2 hyU
    obtain ⟨ha,hb⟩ := orderedPrimeProduct _ _ _ _ hxprime hxq hyprime hyq
      (lt_of_le_of_lt hxY hYx) (lt_of_le_of_lt hyY hYy) he
    cases x with
    | mk a b =>
      cases y with
      | mk c d =>
        dsimp at ha hb
        subst c
        subst d
        rfl
  let T := E.image g
  refine ⟨T, ?_, ?_⟩
  · rw [show T.card=E.card by exact Finset.card_image_of_injOn inj]
    exact Finset.card_sigma P (fun p => U (f p))
  · intro m hm
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hm
    obtain ⟨hxP,hxU⟩ := Finset.mem_sigma.mp hx
    obtain ⟨ha,haY,hda⟩ := hp x.1 hxP
    obtain ⟨hb,hYb,hbQ,hdb⟩ := hq x.1 hxP x.2 hxU
    have hab := lt_of_le_of_lt haY hYb
    have hcop := (Nat.coprime_primes ha hb).mpr hab.ne
    have hd := hcop.mul_dvd_of_dvd_of_dvd hda hdb
    refine ⟨?_,x.1,x.2,f x.1,ha,hb,hab,rfl,hd⟩
    change x.1*x.2 < Y*Q+1
    exact Nat.lt_succ_of_le (Nat.mul_le_mul haY hbQ)

#print axioms anchoredWeightedCount
end AnchorCoverage1073
