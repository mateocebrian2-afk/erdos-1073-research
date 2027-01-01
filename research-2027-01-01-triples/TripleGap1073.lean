import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Group.Int.Units

open Polynomial Finset
open scoped BigOperators

namespace TripleGap1073

/-- A nonconstant integral polynomial can take unit values at no more than
twice its degree many distinct integer arguments. -/
theorem unitSampleBound (d : ℤ[X]) (s : Finset ℤ)
    (hd : 0 < d.natDegree)
    (h : ∀ x ∈ s, d.eval x = 1 ∨ d.eval x = -1) :
    s.card ≤ 2*d.natDegree := by
  let r := d^2 - C 1
  have hn : r ≠ 0 := by
    intro hz
    have he : d^2 = C (1:ℤ) := sub_eq_zero.mp hz
    have hh := congrArg natDegree he
    rw [natDegree_pow, natDegree_C] at hh
    omega
  have hs : s.val ⊆ r.roots := by
    intro x hx
    apply (mem_roots hn).mpr
    change (d^2 - C 1).eval x = 0
    rcases h x (by simpa using hx) with hx | hx <;> simp [hx]
  have hc := card_le_degree_of_subset_roots hs
  have hr : r.natDegree = 2*d.natDegree := by
    dsimp [r]
    rw [natDegree_sub_C, natDegree_pow]
  omega

theorem divisorUnitAt {d f : ℤ[X]} (hd : d ∣ f) {x : ℤ}
    (hx : f.eval x = -1) : d.eval x = 1 ∨ d.eval x = -1 := by
  obtain ⟨k,hk⟩ := hd
  rw [hk,eval_mul] at hx
  have hunit : IsUnit (d.eval x * k.eval x) := by rw [hx]; simp
  exact Int.isUnit_iff.mp (IsUnit.mul_iff.mp hunit).1

/-- Nonzero resultant core: if two distinct monic integral polynomials
have disjoint full-size sets on which they equal -1, they have no
common monic nonconstant integral divisor. -/
theorem noCommonMonicFactor (f g d : ℤ[X]) (s t : Finset ℤ)
    (hf : f.Monic) (hg : g.Monic) (hd : d.Monic)
    (hneq : f ≠ g) (hpos : 0 < d.natDegree)
    (hdf : d ∣ f) (hdg : d ∣ g)
    (hs : s.card = f.natDegree) (ht : t.card = g.natDegree)
    (hj : Disjoint s t)
    (hsev : ∀ x ∈ s, f.eval x = -1)
    (htev : ∀ x ∈ t, g.eval x = -1) : False := by
  have hc := unitSampleBound d (s ∪ t) hpos (by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact divisorUnitAt hdf (hsev x hx)
    · exact divisorUnitAt hdg (htev x hx))
  rw [Finset.card_union_of_disjoint hj,hs,ht] at hc
  have hd1 := natDegree_le_of_dvd hdf hf.ne_zero
  have hd2 := natDegree_le_of_dvd hdg hg.ne_zero
  have he1 : f.natDegree ≤ d.natDegree := by omega
  have he2 : g.natDegree ≤ d.natDegree := by omega
  have hef := eq_of_monic_of_dvd_of_natDegree_le hd hf hdf he1
  have heg := eq_of_monic_of_dvd_of_natDegree_le hd hg hdg he2
  exact hneq (hef.trans heg.symm)

noncomputable def blockPoly (s : Finset ℤ) : ℤ[X] :=
  (∏ x ∈ s, (X - C x)) - C 1

theorem blockDegree (s : Finset ℤ) : (blockPoly s).natDegree = s.card := by
  rw [blockPoly, natDegree_sub_C, natDegree_prod_of_monic]
  · simp only [natDegree_X_sub_C]
    simp
  · intro x hx
    exact monic_X_sub_C x

theorem blockMonic (s : Finset ℤ) (hs : s.Nonempty) : (blockPoly s).Monic := by
  let P : ℤ[X] := ∏ x ∈ s, (X - C x)
  have hm : P.Monic := monic_prod_X_sub_C id s
  have hn : P.natDegree = s.card := by
    rw [show P = ∏ x ∈ s, (X - C x) by rfl,natDegree_prod_of_monic]
    · simp only [natDegree_X_sub_C]
      simp
    · intro x hx
      exact monic_X_sub_C x
  have hp : (0 : WithBot ℕ) < P.degree := by
    rw [degree_eq_natDegree hm.ne_zero,hn]
    exact_mod_cast Finset.card_pos.mpr hs
  unfold blockPoly Monic
  change (P-C 1).leadingCoeff = 1
  rw [leadingCoeff_sub_of_degree_lt (by simpa using hp)]
  exact hm

theorem blockEval (s : Finset ℤ) {x : ℤ} (hx : x ∈ s) :
    (blockPoly s).eval x = -1 := by
  rw [blockPoly,eval_sub,eval_C,eval_prod]
  have hzero : (∏ a ∈ s, (X - C a : ℤ[X]).eval x) = 0 := by
    apply Finset.prod_eq_zero hx
    simp
  rw [hzero]
  simp

/-- All disjoint nonempty finite integer blocks give relatively prime
monic polynomials after subtracting one (in the monic-factor formulation). -/
theorem disjointBlocks (s t : Finset ℤ) (hs : s.Nonempty) (ht : t.Nonempty)
    (hj : Disjoint s t) (d : ℤ[X]) (hd : d.Monic)
    (hpos : 0 < d.natDegree) (hds : d ∣ blockPoly s)
    (hdt : d ∣ blockPoly t) : False := by
  have hneq : blockPoly s ≠ blockPoly t := by
    intro he
    obtain ⟨x,hx⟩ := hs
    have h := blockEval s hx
    rw [he,blockPoly,eval_sub,eval_C,eval_prod] at h
    have hz : (∏ a ∈ t, (X - C a : ℤ[X]).eval x) = 0 := by omega
    obtain ⟨a,ha,ha0⟩ := Finset.prod_eq_zero_iff.mp hz
    have : x = a := sub_eq_zero.mp (by simpa using ha0)
    subst a
    exact Finset.disjoint_left.mp hj hx ha
  exact noCommonMonicFactor _ _ d s t (blockMonic s hs) (blockMonic t ht) hd
    hneq hpos hds hdt (blockDegree s).symm (blockDegree t).symm hj
    (fun _ hx => blockEval s hx) (fun _ hx => blockEval t hx)

#print axioms unitSampleBound
#print axioms noCommonMonicFactor
#print axioms disjointBlocks

end TripleGap1073
