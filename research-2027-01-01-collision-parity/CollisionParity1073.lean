import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace CollisionParity1073
open scoped BigOperators

/-- Pair a finite invariant set under a fixed-point-free involution.
The weights agree on each pair. -/
theorem weightedEven {ι : Type*} [DecidableEq ι] (g : ι→ι)
    (hg : Function.Involutive g) (w : ι→ℕ)
    (hw : ∀ i, w (g i)=w i) (S : Finset ι)
    (hm : ∀ i∈S, g i∈S) (hf : ∀ i∈S, g i≠i) :
    Even (∑ i∈S, w i) := by
  classical
  suffices H : ∀ n : ℕ, ∀ T : Finset ι, T.card=n →
      (∀ i∈T, g i∈T) → (∀ i∈T, g i≠i) →
        Even (∑ i∈T, w i) from H S.card S rfl hm hf
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro T hn hMap hNo
    by_cases hne : T.Nonempty
    · obtain ⟨x,hx⟩ := hne
      let U := (T.erase x).erase (g x)
      have hgx : g x∈T.erase x := Finset.mem_erase.mpr ⟨hNo x hx,hMap x hx⟩
      have hc1 := Finset.card_erase_of_mem hx
      have hc2 := Finset.card_erase_of_mem hgx
      have hpos : 0<T.card := Finset.card_pos.mpr ⟨x,hx⟩
      have hlt : U.card<n := by
        change ((T.erase x).erase (g x)).card<n
        rw [hc2,hc1,hn]
        omega
      have hUMap : ∀ y∈U, g y∈U := by
        intro y hy
        simp only [U,Finset.mem_erase] at hy ⊢
        refine ⟨?_,?_,hMap y hy.2.2⟩
        · intro heq
          exact hy.2.1 (hg.injective heq)
        · intro heq
          have hh := congrArg g heq
          rw [hg y] at hh
          exact hy.1 hh
      have hUNo : ∀ y∈U, g y≠y := by
        intro y hy
        simp only [U,Finset.mem_erase] at hy
        exact hNo y hy.2.2
      have hEven := ih U.card hlt U rfl hUMap hUNo
      obtain ⟨z,hz⟩ := hEven
      have hs1 := Finset.sum_erase_add T w hx
      have hs2 := Finset.sum_erase_add (T.erase x) w hgx
      rw [hw x] at hs2
      refine ⟨z+w x,?_⟩
      dsimp [U] at hz
      omega
    · have hT : T=∅ := Finset.not_nonempty_iff_eq_empty.mp hne
      simp [hT]

/-- Pairing all nonfixed elements leaves the contribution at the sole
possible fixed element modulo two. -/
theorem weightedParity {ι : Type*} [DecidableEq ι] (g : ι→ι)
    (hg : Function.Involutive g) (e : ι) (he : g e=e)
    (w : ι→ℕ) (hw : ∀ i, w (g i)=w i) (S : Finset ι)
    (hm : ∀ i∈S, g i∈S) (hf : ∀ i∈S, g i=i → i=e) :
    (∑ i∈S, w i)%2 = if e∈S then w e%2 else 0 := by
  by_cases hn : e∈S
  · have hMap : ∀ i∈S.erase e, g i∈S.erase e := by
      intro i hi
      have hh := Finset.mem_erase.mp hi
      refine Finset.mem_erase.mpr ⟨?_,hm i hh.2⟩
      intro hge
      exact hh.1 (hg.injective (hge.trans he.symm))
    have hNo : ∀ i∈S.erase e, g i≠i := by
      intro i hi hi'
      have hh := Finset.mem_erase.mp hi
      exact hh.1 (hf i hh.2 hi')
    obtain ⟨z,hz⟩ := weightedEven g hg w hw (S.erase e) hMap hNo
    have H := Finset.sum_erase_add S w hn
    rw [if_pos hn]
    omega
  · have hNo : ∀ i∈S, g i≠i := by
      intro i hi hh
      exact hn ((hf i hi hh) ▸ hi)
    obtain ⟨z,hz⟩ := weightedEven g hg w hw S hm hNo
    rw [if_neg hn]
    omega

/-- In an odd-order group the identity is the unique fixed point
of inversion (supplied explicitly here as hfix). -/
theorem inversionParity {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (hfix : ∀ a : G, a⁻¹=a → a=1) (w : G→ℕ)
    (hw : ∀ a, w a⁻¹=w a) :
    (∑ a : G, w a)%2=w 1%2 := by
  have H := weightedParity (fun a : G => a⁻¹) (fun a => inv_inv a)
    (1:G) (by simp) w hw (Finset.univ : Finset G)
    (fun _ _ => Finset.mem_univ _) (fun a _ => hfix a)
  simpa using H

theorem supportParity {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (hfix : ∀ a : G, a⁻¹=a → a=1) (f : G→ℕ) (hf : ∀ a, f a⁻¹=f a) :
    (Finset.univ.filter (fun a : G => 0<f a)).card%2 =
      if 0<f 1 then 1 else 0 := by
  have H := inversionParity hfix (fun a => if 0<f a then 1 else 0)
    (fun a => by change (if 0<f a⁻¹ then (1:ℕ) else 0) = (if 0<f a then 1 else 0); rw [hf a])
  have he : (Finset.univ.filter (fun a : G => 0<f a)).card =
      ∑ a : G, (if 0<f a then (1:ℕ) else 0) := by
    rw [Finset.card_eq_sum_ones,Finset.sum_filter]
  rw [he,H]
  change ((if 0<f 1 then (1:ℕ) else 0)%2) = (if 0<f 1 then 1 else 0)
  by_cases hh : 0<f 1 <;> simp [hh]

theorem histogramParity {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (hfix : ∀ a : G, a⁻¹=a → a=1) (f : G→ℕ) (hf : ∀ a, f a⁻¹=f a) (j : ℕ) :
    (Finset.univ.filter (fun a : G => f a=j)).card%2 =
      if f 1=j then 1 else 0 := by
  have H := inversionParity hfix (fun a => if f a=j then 1 else 0)
    (fun a => by change (if f a⁻¹=j then (1:ℕ) else 0) = (if f a=j then 1 else 0); rw [hf a])
  have he : (Finset.univ.filter (fun a : G => f a=j)).card =
      ∑ a : G, (if f a=j then (1:ℕ) else 0) := by
    rw [Finset.card_eq_sum_ones,Finset.sum_filter]
  rw [he,H]
  change ((if f 1=j then (1:ℕ) else 0)%2) = (if f 1=j then 1 else 0)
  by_cases hh : f 1=j <;> simp [hh]

/-- In each binomial collision count, inverse classes cancel modulo two. -/
theorem binomialParity {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (hfix : ∀ a : G, a⁻¹=a → a=1) (f : G→ℕ) (hf : ∀ a, f a⁻¹=f a) (j : ℕ) :
    (∑ a : G, (f a).choose j)%2=((f 1).choose j)%2 :=
  inversionParity hfix (fun a => (f a).choose j) (fun a => by change (f a⁻¹).choose j=(f a).choose j; rw [hf a])

theorem chooseTwoParity (P : ℕ) : ((2*P).choose 2)%2=P%2 := by
  by_cases h : P=0
  · simp [h]
  · have hh : (2*P).choose 2=P*(2*P-1) := by
      rw [Nat.choose_two_right,show 2*P*(2*P-1)=(P*(2*P-1))*2 by ring]
      omega
    have ho : (2*P-1)%2=1 := by omega
    rw [hh,Nat.mul_mod,ho]
    simp

theorem pairCountParity {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (hfix : ∀ a : G, a⁻¹=a → a=1) (f : G→ℕ) (hf : ∀ a, f a⁻¹=f a)
    (P : ℕ) (hP : f 1=2*P) :
    (∑ a : G, (f a).choose 2)%2=P%2 := by
  rw [binomialParity hfix f hf 2,hP,chooseTwoParity]

/-- The highest nonzero collision parity identifies the central
multiplicity. -/
theorem topParity {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (hfix : ∀ a : G, a⁻¹=a → a=1) (f : G→ℕ) (hf : ∀ a, f a⁻¹=f a) :
    (∑ a : G, (f a).choose (f 1))%2=1 := by
  rw [binomialParity hfix f hf (f 1),Nat.choose_self]

theorem aboveTopParity {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (hfix : ∀ a : G, a⁻¹=a → a=1) (f : G→ℕ) (hf : ∀ a, f a⁻¹=f a)
    (j : ℕ) (h : f 1<j) :
    (∑ a : G, (f a).choose j)%2=0 := by
  rw [binomialParity hfix f hf j,Nat.choose_eq_zero_of_lt h]

/-- For q=3 mod 4, inversion has no other fixed point on the
nonzero square representatives of the quotient by signs. -/
theorem squareFixed (q : ℕ) [Fact q.Prime] (hq : q%4=3)
    (a : ZMod q) (ha : a≠0) (hs : IsSquare a) (hi : a⁻¹=a) :
    a=1 := by
  have h2 : a*a=1 := by
    calc
      a*a = a*a⁻¹ := by rw [hi]
      _ = 1 := mul_inv_cancel₀ ha
  have hh : (a-1)*(a+1)=0 := by linear_combination h2
  rcases mul_eq_zero.mp hh with h | h
  · exact sub_eq_zero.mp h
  · have hn := eq_neg_of_add_eq_zero_left h
    rw [hn] at hs
    exact False.elim ((ZMod.exists_sq_eq_neg_one_iff.mp hs) hq)

#print axioms weightedEven
#print axioms weightedParity
#print axioms inversionParity
#print axioms supportParity
#print axioms histogramParity
#print axioms binomialParity
#print axioms pairCountParity
#print axioms topParity
#print axioms aboveTopParity
#print axioms squareFixed
end CollisionParity1073
