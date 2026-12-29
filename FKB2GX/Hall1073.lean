/-
Finite matching certificates for Erdős problem 1073.
The estimates on factorials and primes are not hypotheses of Mathlib's Hall theorem.
The last lemma spells out the weight bounds one still has to supply.
-/
import Mathlib.Combinatorics.Hall.Finite
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith

namespace Hall1073
open Finset
variable {ι κ : Type*} [DecidableEq κ]

/-- The column q is incident to at least two different rows of S. -/
def Repeated (G : ι → Finset κ) (S : Finset ι) (q : κ) : Prop :=
  ∃ i ∈ S, ∃ j ∈ S, i ≠ j ∧ q ∈ G i ∧ q ∈ G j

/-- A deficient family of smallest cardinality has deficiency one.
    Deleting any one of its rows preserves its whole set of columns. -/
theorem minimal_deficient (G : ι → Finset κ) [DecidableEq ι]
    (h : ∃ U : Finset ι, (U.biUnion G).card < U.card) :
    ∃ S : Finset ι, S.Nonempty ∧ (S.biUnion G).card + 1 = S.card ∧
      (∀ U : Finset ι, U ⊂ S → U.card ≤ (U.biUnion G).card) ∧
      (∀ i ∈ S, (S.erase i).biUnion G = S.biUnion G) ∧
      ∀ q ∈ S.biUnion G, Repeated G S q := by
  classical
  have hex : ∃ n : ℕ, ∃ U : Finset ι, U.card = n ∧ (U.biUnion G).card < n := by
    obtain ⟨U,hU⟩ := h
    exact ⟨U.card,U,rfl,hU⟩
  obtain ⟨S,hs,hbad⟩ := Nat.find_spec hex
  rw [← hs] at hbad
  have hmin : ∀ U : Finset ι, U ⊂ S → U.card ≤ (U.biUnion G).card := by
    intro U hU
    by_contra! hlt
    have hu := card_lt_card hU
    rw [hs] at hu
    exact Nat.find_min hex hu ⟨U,rfl,hlt⟩
  have hne : S.Nonempty := card_pos.mp (by omega)
  have he : ∀ i ∈ S, (S.erase i).biUnion G = S.biUnion G ∧
      (S.biUnion G).card + 1 = S.card := by
    intro i hi
    have hsub := biUnion_subset_biUnion_of_subset_left G (erase_subset i S)
    have h1 := hmin _ (erase_ssubset hi)
    rw [card_erase_of_mem hi] at h1
    have h2 := card_le_card hsub
    exact ⟨eq_of_subset_of_card_le hsub (by omega),by omega⟩
  obtain ⟨i,hi⟩ := hne
  refine ⟨S,⟨i,hi⟩,(he i hi).2,hmin,fun j hj => (he j hj).1,?_⟩
  intro q hq
  obtain ⟨u,hu,hqu⟩ := mem_biUnion.mp hq
  rw [← (he u hu).1] at hq
  obtain ⟨v,hv,hqv⟩ := mem_biUnion.mp hq
  obtain ⟨hne',hv'⟩ := mem_erase.mp hv
  exact ⟨u,hu,v,hv',hne'.symm,hqu,hqv⟩

/-- To get an assignment, it suffices to rule out unit deficiencies in
    families in which every column repeats. The rows can be any finite type. -/
theorem reduced_hall [Finite ι] (G : ι → Finset κ)
    (h : ∀ S : Finset ι, S.Nonempty → (S.biUnion G).card + 1 = S.card →
      (∀ q ∈ S.biUnion G, Repeated G S q) → False) :
    ∃ f : ι → κ, Function.Injective f ∧ ∀ i, f i ∈ G i := by
  classical
  apply (Finset.all_card_le_biUnion_card_iff_existsInjective' G).mp
  intro U
  by_contra! hU
  obtain ⟨S,hS,hcard,_,_,hr⟩ := minimal_deficient G ⟨U,hU⟩
  exact h S hS hcard hr

/-- Weighted Hall criterion. Columns in the small class are controlled in
    aggregate. Other columns need individual bounds only when repeated.
    The weight function must vanish off the incidence relation. -/
theorem weighted_hall [Finite ι] (G : ι → Finset κ) (w : ι → κ → ℝ)
    (small : κ → Prop) [DecidablePred small]
    (hw : ∀ i q, q ∉ G i → w i q = 0)
    {r b e : ℝ} (hb : 0 < b) (hgap : e + b ≤ r)
    (hrow : ∀ i, r ≤ ∑ q ∈ G i, w i q)
    (hsmall : ∀ S : Finset ι, (S.biUnion G).card < S.card →
      (∑ q ∈ (S.biUnion G).filter small, ∑ i ∈ S, w i q) ≤ S.card * e)
    (hbig : ∀ (S : Finset ι) (q : κ), Repeated G S q → ¬small q →
      (∑ i ∈ S, w i q) ≤ b) :
    ∃ f : ι → κ, Function.Injective f ∧ ∀ i, f i ∈ G i := by
  classical
  apply reduced_hall
  intro S _ hs hr
  let T := S.biUnion G
  have ht : T.card < S.card := Nat.lt_of_succ_le hs.le
  have ha : ∀ i ∈ S, r ≤ ∑ q ∈ T, w i q := by
    intro i hi
    have hi' : G i ⊆ T := fun q hq => mem_biUnion.mpr ⟨i,hi,hq⟩
    exact (hrow i).trans_eq (sum_subset hi' (fun q _ hn => hw i q hn))
  have hl := sum_le_sum ha
  rw [sum_const, nsmul_eq_mul, sum_comm,
      ← sum_filter_add_sum_filter_not T small] at hl
  have hu : (∑ q ∈ T with ¬small q, ∑ i ∈ S, w i q)
      ≤ ∑ _q ∈ T with ¬small _q, b := by
    apply sum_le_sum
    intro q hq
    obtain ⟨hqT,hqn⟩ := mem_filter.mp hq
    exact hbig S q (hr q hqT) hqn
  rw [sum_const, nsmul_eq_mul] at hu
  have hlt : ((T.filter fun q => ¬small q).card : ℝ) < S.card := by
    exact_mod_cast (card_filter_le T (fun q => ¬small q)).trans_lt ht
  have hbudget := (add_le_add (hsmall S ht) hu).trans_lt
    (add_lt_add_left (mul_lt_mul_of_pos_right hlt hb) _)
  have hstrict := hl.trans_lt hbudget
  rw [← mul_add] at hstrict
  exact (not_lt_of_ge (mul_le_mul_of_nonneg_left hgap (Nat.cast_nonneg _))) hstrict

#print axioms minimal_deficient
#print axioms reduced_hall
#print axioms weighted_hall
end Hall1073
