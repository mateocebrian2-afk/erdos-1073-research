import Mathlib.Tactic

namespace CentralDistinct1073

/-- Twice the number of unordered pairs of different objects. -/
def twoPairs (n : ℕ) : ℕ := n * (n - 1)

/-- The elementary local constraint: a center with b incident negative
labels produces at least b-1 distinct products of two labels. -/
theorem localDegreeBound (b Q : ℕ) (h : twoPairs b ≤ 2 * Q) :
    b ≤ Q + 1 := by
  unfold twoPairs at h
  by_contra! hbad
  have hb : 2 ≤ b := by omega
  have hm := Nat.mul_le_mul_right (b - 1) hb
  omega

variable {V : Type*} [DecidableEq V]

theorem sumSquaresLe (s : Finset V) (a : V → ℕ) :
    (∑ v ∈ s, (a v)^2) ≤ (∑ v ∈ s, a v)^2 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert v s hv ih =>
    simp only [Finset.sum_insert hv]
    nlinarith [Nat.zero_le (a v * ∑ w ∈ s, a w)]

/-- Aggregation of the exact double-counting inequality.
P is the number of distinct prime-endpoint products; Q counts
distinct two-label products. U is the unsigned distinct label-pair count.
hcover is the combinatorial inequality counting each pair not in Q
at at least one incident prime-negative edge. -/
theorem distinctPairBound (s : Finset V) (a b : V → ℕ) (Q U : ℕ)
    (hb : ∀ v ∈ s, twoPairs (b v) ≤ 2 * Q)
    (hcover : 2 * U + (∑ v ∈ s, a v) ≤
      2 * Q + ∑ v ∈ s, ((a v)^2 + 2 * a v * b v)) :
    2 * U ≤ ((∑ v ∈ s, a v) + Q) * ((∑ v ∈ s, a v) + Q + 1) := by
  have Hb : ∀ v ∈ s, b v ≤ Q + 1 := fun v hv => localDegreeBound _ _ (hb v hv)
  have HB : (∑ v ∈ s, 2 * a v * b v) ≤ (∑ v ∈ s, 2 * a v * (Q + 1)) :=
    Finset.sum_le_sum fun v hv => Nat.mul_le_mul_left _ (Hb v hv)
  simp only [Finset.sum_add_distrib] at hcover
  simp only [← Finset.sum_mul, ← Finset.mul_sum] at HB
  have Hsq := sumSquaresLe s a
  have HQ : Q ≤ Q * Q := by
    cases Q with
    | zero => simp
    | succ q => nlinarith [Nat.zero_le (q*q)]
  nlinarith

section ActualSets
variable {R : Type*} [DecidableEq R]

def starPairs (A B : Finset R) : Finset (R × R) :=
  A.offDiag ∪ (A ×ˢ B) ∪ (B ×ˢ A)

theorem starCover (s : Finset V) (A B : V → Finset R) :
    (s.biUnion fun v => (A v ∪ B v).offDiag) ⊆
      (s.biUnion fun v => (B v).offDiag) ∪
      (s.biUnion fun v => starPairs (A v) (B v)) := by
  intro x hx
  obtain ⟨v,hv,hx⟩ := Finset.mem_biUnion.mp hx
  obtain ⟨h1,h2,hne⟩ := Finset.mem_offDiag.mp hx
  rcases Finset.mem_union.mp h1 with ha | hb <;>
    rcases Finset.mem_union.mp h2 with hc | hd
  · exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨v,hv,
      Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_offDiag.mpr ⟨ha,hc,hne⟩))⟩)
  · exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨v,hv,
      Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_product.mpr ⟨ha,hd⟩))⟩)
  · exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨v,hv,
      Finset.mem_union_right _ (Finset.mem_product.mpr ⟨hb,hc⟩)⟩)
  · exact Finset.mem_union_left _ (Finset.mem_biUnion.mpr ⟨v,hv,
      Finset.mem_offDiag.mpr ⟨hb,hd,hne⟩⟩)

theorem cardStar (A B : Finset R) :
    (starPairs A B).card + A.card ≤ A.card^2 + 2*A.card*B.card := by
  have H := Finset.card_union_le (A.offDiag ∪ (A ×ˢ B)) (B ×ˢ A)
  have H' := Finset.card_union_le A.offDiag (A ×ˢ B)
  unfold starPairs
  simp only [Finset.offDiag_card,Finset.card_product] at H H'
  have HA : A.card ≤ A.card*A.card := by
    cases h : A.card with
    | zero => simp
    | succ k => nlinarith
  rw [Nat.mul_comm B.card A.card] at H
  rw [pow_two, two_mul, add_mul]
  omega

/-- All set inclusions and finite counting for the unsigned label-pair
bound. U and Q are the unordered counts, so the two ordered-pair sets
have twice those cardinalities. -/
theorem actualSetBound (s : Finset V) (A B : V → Finset R) (U Q : ℕ)
    (hu : (s.biUnion fun v => (A v ∪ B v).offDiag).card = 2*U)
    (hq : (s.biUnion fun v => (B v).offDiag).card = 2*Q) :
    2*U ≤ ((∑ v ∈ s, (A v).card)+Q)*((∑ v ∈ s, (A v).card)+Q+1) := by
  apply distinctPairBound s (fun v => (A v).card) (fun v => (B v).card) Q U
  · intro v hv
    have H : ((B v).offDiag).card ≤ (s.biUnion fun w => (B w).offDiag).card :=
      Finset.card_le_card (fun _ hx => Finset.mem_biUnion.mpr ⟨v,hv,hx⟩)
    rw [hq, Finset.offDiag_card] at H
    simpa [twoPairs, Nat.mul_sub_left_distrib] using H
  · have H := Finset.card_le_card (starCover s A B)
    have H' := Finset.card_union_le (s.biUnion fun v => (B v).offDiag)
      (s.biUnion fun v => starPairs (A v) (B v))
    have HB := Finset.card_biUnion_le (s:=s) (t:=fun v => starPairs (A v) (B v))
    have HS : (∑ v ∈ s, ((starPairs (A v) (B v)).card + (A v).card)) ≤
        ∑ v ∈ s, ((A v).card^2 + 2*(A v).card*(B v).card) :=
      Finset.sum_le_sum fun v hv => cardStar (A v) (B v)
    rw [hu] at H
    rw [hq] at H'
    rw [Finset.sum_add_distrib] at HS
    omega

section Unordered
variable [LinearOrder R]

/-- Every distinct symmetric pair has exactly one increasing representative. -/
theorem symmetricCard (T : Finset (R × R))
    (hs : ∀ x ∈ T, x.swap ∈ T) (hn : ∀ x ∈ T, x.1 ≠ x.2) :
    T.card = 2 * (T.filter fun x => x.1 < x.2).card := by
  have H : (T.filter fun x => x.1 < x.2).card =
      (T.filter fun x => ¬ x.1 < x.2).card := by
    refine Finset.card_bij' (fun x _ => x.swap) (fun x _ => x.swap) ?_ ?_ ?_ ?_
    · intro x hx
      obtain ⟨hm,hlt⟩ := Finset.mem_filter.mp hx
      exact Finset.mem_filter.mpr ⟨hs x hm, by simpa using not_lt_of_gt hlt⟩
    · intro x hx
      obtain ⟨hm,hlt⟩ := Finset.mem_filter.mp hx
      refine Finset.mem_filter.mpr ⟨hs x hm, ?_⟩
      rcases lt_or_gt_of_ne (hn x hm) with h | h
      · exact False.elim (hlt h)
      · exact h
    · intro x hx; simp
    · intro x hx; simp
  have H' := Finset.filter_card_add_filter_neg_card_eq_card (s:=T) (fun x => x.1 < x.2)
  omega

theorem unionPairsCard (s : Finset V) (L : V → Finset R) :
    (s.biUnion fun v => (L v).offDiag).card =
    2 * ((s.biUnion fun v => (L v).offDiag).filter fun x => x.1 < x.2).card := by
  apply symmetricCard
  · intro x hx
    obtain ⟨v,hv,hm⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨h1,h2,hne⟩ := Finset.mem_offDiag.mp hm
    exact Finset.mem_biUnion.mpr ⟨v,hv,Finset.mem_offDiag.mpr ⟨h2,h1,Ne.symm hne⟩⟩
  · intro x hx
    obtain ⟨v,hv,hm⟩ := Finset.mem_biUnion.mp hx
    exact (Finset.mem_offDiag.mp hm).2.2

def unorderedPairs (s : Finset V) (L : V → Finset R) : Finset (R × R) :=
  (s.biUnion fun v => (L v).offDiag).filter fun x => x.1 < x.2

theorem sharpLabelPairBound (s : Finset V) (A B : V → Finset R) :
    2*(unorderedPairs s (fun v => A v ∪ B v)).card ≤
      ((∑ v ∈ s, (A v).card)+(unorderedPairs s B).card) *
      ((∑ v ∈ s, (A v).card)+(unorderedPairs s B).card+1) := by
  apply actualSetBound s A B
  · exact unionPairsCard s (fun v => A v ∪ B v)
  · exact unionPairsCard s B

end Unordered

end ActualSets

#print axioms localDegreeBound
#print axioms sumSquaresLe
#print axioms distinctPairBound
#print axioms starCover
#print axioms actualSetBound
#print axioms symmetricCard
#print axioms sharpLabelPairBound

end CentralDistinct1073
