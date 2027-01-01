import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

open scoped BigOperators
namespace MatchingSurplus1073

theorem primeSwap (a b c d : ℕ) (ha : a.Prime) (hb : b.Prime)
    (hc : c.Prime) (hd : d.Prime) (he : a*b=c*d) :
    (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  have h : a∣c*d := by rw [←he]; exact dvd_mul_right a b
  rcases ha.dvd_mul.mp h with h | h
  · have hac := (Nat.prime_dvd_prime_iff_eq ha hc).mp h
    subst c
    exact Or.inl ⟨rfl,Nat.eq_of_mul_eq_mul_left ha.pos he⟩
  · have had := (Nat.prime_dvd_prime_iff_eq ha hd).mp h
    subst d
    rw [Nat.mul_comm c a] at he
    exact Or.inr ⟨rfl,Nat.eq_of_mul_eq_mul_left ha.pos he⟩

def prod' (e : ℕ × ℕ) : ℕ := e.1*e.2

/-- Each integer has at most two ordered prime-pair representations. -/
theorem orderedDedup (E : Finset (ℕ × ℕ))
    (hprime : ∀ e∈E, e.1.Prime ∧ e.2.Prime) :
    E.card ≤ 2*(E.image prod').card := by
  apply Finset.card_le_mul_card_image E 2
  intro u hu
  obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hu
  have hsub : E.filter (fun x => prod' x=prod' e) ⊆ {e,(e.2,e.1)} := by
    intro x hx
    obtain ⟨hxE,hxe⟩ := Finset.mem_filter.mp hx
    rcases primeSwap x.1 x.2 e.1 e.2 (hprime x hxE).1 (hprime x hxE).2
      (hprime e he).1 (hprime e he).2 hxe with h | h
    · have h' : x=e := Prod.ext h.1 h.2
      simp [h']
    · have h' : x=(e.2,e.1) := Prod.ext h.1 h.2
      simp [h']
  exact (Finset.card_le_card hsub).trans (by
    calc
      _ ≤ ({(e.2,e.1)} : Finset (ℕ×ℕ)).card + 1 := Finset.card_insert_le _ _
      _ = 2 := by simp)

/-- Injective anchors on matched rows remove the general witness multiplicity loss. -/
theorem matchedRows (M : Finset ℕ) (neighbors : ℕ → Finset ℕ)
    (anchor : ℕ → ℕ) (B : Finset ℕ)
    (ha : ∀ n∈M, anchor n∈neighbors n)
    (hinj : Set.InjOn anchor (↑M : Set ℕ))
    (hp : ∀ n∈M, ∀ p∈neighbors n, p.Prime)
    (hB : ∀ n∈M, ∀ p∈neighbors n, ∀ q∈neighbors n, p≠q → p*q∈B) :
    (∑ n∈M, ((neighbors n).card-1)) ≤ 2*B.card := by
  let S := M.sigma (fun n => (neighbors n).erase (anchor n))
  let f : (Σ _ : ℕ, ℕ) → ℕ×ℕ := fun x => (anchor x.1,x.2)
  let E := S.image f
  have hc : S.card = ∑ n∈M, ((neighbors n).card-1) := by
    dsimp [S]
    rw [Finset.card_sigma]
    exact Finset.sum_congr rfl fun n hn => Finset.card_erase_of_mem (ha n hn)
  have hf : Set.InjOn f (↑S : Set (Σ _ : ℕ, ℕ)) := by
    intro x hx y hy he
    obtain ⟨hn,_⟩ := Finset.mem_sigma.mp hx
    obtain ⟨hm,_⟩ := Finset.mem_sigma.mp hy
    rcases x with ⟨n,p⟩
    rcases y with ⟨m,q⟩
    have hnm : n=m := hinj hn hm (congrArg Prod.fst he)
    subst m
    have hpq : p=q := congrArg Prod.snd he
    subst q
    rfl
  have hcard : E.card=S.card := Finset.card_image_of_injOn hf
  have hprime : ∀ e∈E, e.1.Prime ∧ e.2.Prime := by
    intro e he
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp he
    obtain ⟨hn,hs⟩ := Finset.mem_sigma.mp hx
    exact ⟨hp _ hn _ (ha _ hn),hp _ hn _ (Finset.mem_erase.mp hs).2⟩
  have hsub : E.image prod' ⊆ B := by
    intro u hu
    obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp he
    obtain ⟨hn,hs⟩ := Finset.mem_sigma.mp hx
    obtain ⟨hne,hmem⟩ := Finset.mem_erase.mp hs
    exact hB _ hn _ (ha _ hn) _ hmem hne.symm
  rw [←hc,←hcard]
  exact (orderedDedup E hprime).trans (Nat.mul_le_mul_left 2 (Finset.card_le_card hsub))

/-- Each unmatched prime can be assigned a matched neighbor;
the two classes are disjoint, so the resulting products are injective. -/
theorem unmatchedLabels (U B : Finset ℕ) (pick : ℕ → ℕ)
    (hp : ∀ p∈U, p.Prime ∧ (pick p).Prime)
    (hdisj : ∀ p∈U, pick p∉U)
    (hB : ∀ p∈U, p*pick p∈B) :
    U.card ≤ B.card := by
  let g : ℕ → ℕ := fun p => p*pick p
  have hg : Set.InjOn g (↑U : Set ℕ) := by
    intro p hpU q hqU he
    rcases primeSwap p (pick p) q (pick q) (hp p hpU).1
      (hp p hpU).2 (hp q hqU).1 (hp q hqU).2 he with h | h
    · exact h.1
    · exact False.elim (hdisj q hqU (by rw [←h.1]; exact hpU))
  have hs : U.image g ⊆ B := by
    intro x hx
    obtain ⟨p,hpU,rfl⟩ := Finset.mem_image.mp hx
    exact hB p hpU
  rw [←Finset.card_image_of_injOn hg]
  exact Finset.card_le_card hs

/-- A row of k prime labels contains k(k-1)/2 distinct products. -/
theorem rowClique (P B : Finset ℕ)
    (hp : ∀ p∈P, p.Prime)
    (hB : ∀ p∈P, ∀ q∈P, p≠q → p*q∈B) :
    (P.card-1)^2 ≤ 2*B.card := by
  let E := P.offDiag
  have hprime : ∀ e∈E, e.1.Prime ∧ e.2.Prime := by
    intro e he
    obtain ⟨h1,h2,_⟩ := Finset.mem_offDiag.mp he
    exact ⟨hp _ h1,hp _ h2⟩
  have hsub : E.image prod' ⊆ B := by
    intro u hu
    obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨h1,h2,hne⟩ := Finset.mem_offDiag.mp he
    exact hB _ h1 _ h2 hne
  have hc := (orderedDedup E hprime).trans (Nat.mul_le_mul_left 2 (Finset.card_le_card hsub))
  change P.offDiag.card ≤ 2*B.card at hc
  rw [Finset.offDiag_card] at hc
  have hle : (P.card-1)^2 ≤ P.card*P.card-P.card := by
    calc
      (P.card-1)^2 = (P.card-1)*(P.card-1) := by ring
      _ ≤ P.card*(P.card-1) := Nat.mul_le_mul_right _ (Nat.sub_le _ _)
      _ = P.card*P.card-P.card := by rw [Nat.mul_sub,Nat.mul_one]
  exact hle.trans hc

/-- Assemble the three matching estimates with an integer upper bound T
on the unmatched-row excess; T^2≤2B follows from the clique lemma. -/
theorem assemble (I R D M B S U T : ℕ)
    (hR : M≤R) (hD : M≤D) (hI : I=R+S+U)
    (hmatched : S≤2*B) (hunmatched : D-M≤B)
    (hrows : U≤(R-M)*T) :
    I ≤ R+2*B+(B+R-D)*T := by
  have hL : R-M≤B+R-D := by omega
  have hU := hrows.trans (Nat.mul_le_mul_right T hL)
  omega

#print axioms orderedDedup
#print axioms matchedRows
#print axioms unmatchedLabels
#print axioms rowClique
#print axioms assemble
end MatchingSurplus1073
