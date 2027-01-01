import Mathlib.Tactic

namespace CentralObstructions1073

variable {E V R P I : Type*}
variable [DecidableEq E] [DecidableEq V] [DecidableEq R]
variable [DecidableEq P] [DecidableEq I]

/-- Every residual edge is assigned injectively to a compound vertex.
The assumptions express deletion of every label selected from a prime-negative
product, and at least one label from any pair negative at the same compound. -/
theorem residualInjection (F : Finset E) (C : Finset V) (L : Finset R)
    (label : E → R) (negative : E → V)
    (hterminal : ∀ e ∈ F, label e ∉ L → negative e ∈ C)
    (hcollision : ∀ e ∈ F, ∀ f ∈ F, label e ∉ L → label f ∉ L →
      negative e = negative f → e = f) :
    (F.filter fun e => label e ∉ L).card ≤ C.card := by
  apply Finset.card_le_card_of_injOn negative
  · intro e he
    have H := Finset.mem_filter.mp (Finset.mem_coe.mp he)
    exact Finset.mem_coe.mpr (hterminal e H.1 H.2)
  · intro e he f hf h
    have He := Finset.mem_filter.mp (Finset.mem_coe.mp he)
    have Hf := Finset.mem_filter.mp (Finset.mem_coe.mp hf)
    exact hcollision e He.1 f Hf.1 He.2 Hf.2 h

/-- A Hall-deficient edge set must meet a selected label. -/
theorem deficientHit (F : Finset E) (C : Finset V) (L : Finset R)
    (label : E → R) (negative : E → V) (hdef : C.card < F.card)
    (hterminal : ∀ e ∈ F, label e ∉ L → negative e ∈ C)
    (hcollision : ∀ e ∈ F, ∀ f ∈ F, label e ∉ L → label f ∉ L →
      negative e = negative f → e = f) :
    ∃ e ∈ F, label e ∈ L := by
  by_contra! h
  have H := residualInjection F C L label negative hterminal hcollision
  have he : (F.filter fun e => label e ∉ L) = F := by
    ext e
    simp only [Finset.mem_filter, and_iff_left_iff_imp]
    exact h e
  rw [he] at H
  omega

/-- Product witnesses give a consistent label selection; different products
need not choose different labels. This statement abstracts the arithmetic
fact that a prime-negative edge or a double-negative pair at a compound
vertex yields a product. -/
theorem productDeficientHit (F : Finset E) (C : Finset V) (products : Finset P)
    (label : E → R) (negative : E → V) (pick : P → R)
    (hdef : C.card < F.card)
    (hterminal : ∀ e ∈ F, negative e ∉ C →
      ∃ p ∈ products, pick p = label e)
    (hcollision : ∀ e ∈ F, ∀ f ∈ F, e ≠ f →
      negative e = negative f →
      ∃ p ∈ products, pick p = label e ∨ pick p = label f) :
    ∃ e ∈ F, label e ∈ products.image pick := by
  apply deficientHit F C (products.image pick) label negative hdef
  · intro e he hnot
    by_contra hneg
    obtain ⟨p,hp,hpick⟩ := hterminal e he hneg
    exact hnot (Finset.mem_image.mpr ⟨p,hp,hpick⟩)
  · intro e he f hf hne1 hne2 hfneg
    by_contra hne
    obtain ⟨p,hp,hp1|hp1⟩ := hcollision e he f hf hne hfneg
    · exact hne1 (Finset.mem_image.mpr ⟨p,hp,hp1⟩)
    · exact hne2 (Finset.mem_image.mpr ⟨p,hp,hp1⟩)

/-- Double counting with scaled integer weights (hence also any rational
packing after clearing denominators). A chosen label set meeting each
obstruction pays at least the sum of weights divided by the capacity. -/
theorem weightedHitBound (W : Finset I) (L : Finset R)
    (labels : I → Finset R) (weight : I → ℕ) (cap : ℕ)
    (hhit : ∀ i ∈ W, ∃ r ∈ L, r ∈ labels i)
    (hcap : ∀ r ∈ L, (∑ i ∈ W, if r ∈ labels i then weight i else 0) ≤ cap) :
    (∑ i ∈ W, weight i) ≤ cap * L.card := by
  calc
    (∑ i ∈ W, weight i) ≤
        ∑ i ∈ W, ∑ r ∈ L, if r ∈ labels i then weight i else 0 := by
      apply Finset.sum_le_sum
      intro i hi
      obtain ⟨r,hr,hri⟩ := hhit i hi
      have H : (if r ∈ labels i then weight i else 0) ≤
          ∑ l ∈ L, if l ∈ labels i then weight i else 0 :=
        Finset.single_le_sum (f:=fun l => if l ∈ labels i then weight i else 0)
          (fun l _ => Nat.zero_le _) hr
      simpa [hri] using H
    _ = ∑ r ∈ L, ∑ i ∈ W, if r ∈ labels i then weight i else 0 :=
        Finset.sum_comm
    _ ≤ ∑ r ∈ L, cap := Finset.sum_le_sum hcap
    _ = cap * L.card := by simp [Nat.mul_comm]

/-- Every actual product has just one chosen label, so charging labels
gives a lower bound for the number of different products. -/
theorem weightedProductBound (W : Finset I) (products : Finset P)
    (pick : P → R) (labels : I → Finset R) (weight : I → ℕ) (cap : ℕ)
    (hhit : ∀ i ∈ W, ∃ p ∈ products, pick p ∈ labels i)
    (hcap : ∀ r ∈ products.image pick,
      (∑ i ∈ W, if r ∈ labels i then weight i else 0) ≤ cap) :
    (∑ i ∈ W, weight i) ≤ cap * products.card := by
  have H := weightedHitBound W (products.image pick) labels weight cap
      (fun i hi => by
        obtain ⟨p,hp,hl⟩ := hhit i hi
        exact ⟨pick p, Finset.mem_image.mpr ⟨p,hp,rfl⟩, hl⟩) hcap
  exact H.trans (Nat.mul_le_mul_left cap Finset.card_image_le)

/-- The integrated certificate: each deficient edge set is hit by one
chosen label; capacity controls multiplicity across all witnesses. -/
theorem obstructionPacking (W : Finset I) (products : Finset P)
    (edges : I → Finset E) (compounds : I → Finset V)
    (label : E → R) (negative : E → V) (pick : P → R)
    (weight : I → ℕ) (cap : ℕ)
    (hdef : ∀ i ∈ W, (compounds i).card < (edges i).card)
    (hterminal : ∀ i ∈ W, ∀ e ∈ edges i, negative e ∉ compounds i →
      ∃ p ∈ products, pick p = label e)
    (hcollision : ∀ i ∈ W, ∀ e ∈ edges i, ∀ f ∈ edges i, e ≠ f →
      negative e = negative f →
      ∃ p ∈ products, pick p = label e ∨ pick p = label f)
    (hcap : ∀ r ∈ products.image pick,
      (∑ i ∈ W, if r ∈ (edges i).image label then weight i else 0) ≤ cap) :
    (∑ i ∈ W, weight i) ≤ cap * products.card := by
  apply weightedProductBound W products pick (fun i => (edges i).image label) weight cap
  · intro i hi
    obtain ⟨e,he,hsel⟩ := productDeficientHit (edges i) (compounds i) products
      label negative pick (hdef i hi) (hterminal i hi) (hcollision i hi)
    obtain ⟨p,hp,heq⟩ := Finset.mem_image.mp hsel
    exact ⟨p,hp,Finset.mem_image.mpr ⟨e,he,heq.symm⟩⟩
  · exact hcap

#print axioms residualInjection
#print axioms deficientHit
#print axioms productDeficientHit
#print axioms weightedHitBound
#print axioms weightedProductBound
#print axioms obstructionPacking

end CentralObstructions1073
