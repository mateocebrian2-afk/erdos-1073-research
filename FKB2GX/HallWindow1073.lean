/-
An optional finite-window version with nonuniform row weights.
This can be used when a bounded number of rows have a weaker lower bound.
No limit or arithmetic estimate is asserted in this file.
-/
import Hall1073

namespace Hall1073
open Finset
variable {ι κ : Type*} [DecidableEq κ]

/-- A common bound b for repeated large columns may depend on the obstruction.
    After subtracting the aggregate of the small columns it suffices to have
    mean row weight at least b over that obstruction. -/
theorem local_weighted_hall [Finite ι] (G : ι → Finset κ)
    (w : ι → κ → ℝ) (small : κ → Prop) [DecidablePred small]
    (hw : ∀ i q, q ∉ G i → w i q = 0)
    (h : ∀ S : Finset ι, S.Nonempty → (S.biUnion G).card + 1 = S.card →
      (∀ q ∈ S.biUnion G, Repeated G S q) →
      ∃ b : ℝ, 0 < b ∧
       ((∑ q ∈ (S.biUnion G).filter small, ∑ i ∈ S, w i q) + S.card * b
          ≤ ∑ i ∈ S, ∑ q ∈ G i, w i q) ∧
       ∀ q ∈ S.biUnion G, ¬small q → (∑ i ∈ S, w i q) ≤ b) :
    ∃ f : ι → κ, Function.Injective f ∧ ∀ i, f i ∈ G i := by
  classical
  apply reduced_hall
  intro S hne hs hr
  obtain ⟨b,hb,hlo,hhi⟩ := h S hne hs hr
  let T := S.biUnion G
  have ht : T.card < S.card := Nat.lt_of_succ_le hs.le
  have hsum : (∑ i ∈ S, ∑ q ∈ G i, w i q) = ∑ q ∈ T, ∑ i ∈ S, w i q := by
    rw [sum_comm (s := T)]
    apply sum_congr rfl
    intro i hi
    have hsub : G i ⊆ T := fun q hq => mem_biUnion.mpr ⟨i,hi,hq⟩
    exact sum_subset hsub (fun q _ hn => hw i q hn)
  rw [hsum, ← sum_filter_add_sum_filter_not T small] at hlo
  have hu : (∑ q ∈ T with ¬small q, ∑ i ∈ S, w i q)
      ≤ ∑ q ∈ T with ¬small q, b := by
    apply sum_le_sum
    intro q hq
    obtain ⟨hqT,hqn⟩ := mem_filter.mp hq
    exact hhi q hqT hqn
  rw [sum_const, nsmul_eq_mul] at hu
  have hlt : ((T.filter fun q => ¬small q).card : ℝ) < S.card := by
    exact_mod_cast (card_filter_le T (fun q => ¬small q)).trans_lt ht
  exact (not_lt_of_ge (le_of_add_le_add_left hlo))
    (hu.trans_lt (mul_lt_mul_of_pos_right hlt hb))

#print axioms local_weighted_hall
end Hall1073
