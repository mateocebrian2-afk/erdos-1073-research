import HalfCenter1073
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card

namespace PhaseObstruction1073

/-- A list using fewer than all group elements admits a common translation
which avoids the identity. -/
theorem phaseAvoid {G : Type*} [Group G] [Fintype G] [DecidableEq G]
    (S : Finset G) (hS : S.card < Fintype.card G) :
    ∃ c : G, ∀ v ∈ S, c*v ≠ 1 := by
  by_contra! h
  have H : (Finset.univ : Finset G) ⊆ S.image (fun v => v⁻¹) := by
    intro c hc
    obtain ⟨v,hv,he⟩ := h c
    refine Finset.mem_image.mpr ⟨v,hv,?_⟩
    calc
      v⁻¹ = (c*v)*v⁻¹ := by rw [he,one_mul]
      _ = c := by simp [mul_assoc]
  have H1 := Finset.card_le_card H
  rw [Finset.card_univ] at H1
  have H2 : (S.image (fun v => v⁻¹)).card ≤ S.card := Finset.card_image_le
  exact (not_le_of_gt hS) (H1.trans H2)

/-- Conversely every nonempty input list has a phase with a hit. -/
theorem phaseHit {G : Type*} [Group G] (S : Finset G) (hne : S.Nonempty) :
    ∃ c : G, ∃ v ∈ S, c*v = 1 := by
  obtain ⟨v,hv⟩ := hne
  exact ⟨v⁻¹,v,hv,by simp⟩

/-- Fix the two Wilson endpoints and the central index; rotate both
open halves by inverse phases. -/
def halfPhase {G : Type*} [Group G] (m : ℕ) (c : G) (n : ℕ) : G :=
  if n=0 ∨ n=m ∨ n=2*m then 1 else if n<m then c else c⁻¹

/-- Reflection of the phases is exact at every index. -/
theorem reflectionPhase {G : Type*} [Group G] (m n : ℕ) (c : G)
    (hn : n≤2*m) :
    halfPhase m c n * halfPhase m c (2*m-n)=1 := by
  by_cases h0 : n=0
  · subst n
    simp [halfPhase]
  by_cases ht : n=2*m
  · subst n
    simp [halfPhase]
  by_cases hm : n=m
  · subst n
    have hh : 2*m-m=m := by omega
    rw [hh]
    simp [halfPhase]
  have hr0 : 2*m-n≠0 := by omega
  have hrm : 2*m-n≠m := by omega
  have hrt : 2*m-n≠2*m := by omega
  by_cases hl : n<m
  · have hh : ¬2*m-n<m := by omega
    simp [halfPhase,h0,ht,hm,hr0,hrm,hrt,hl,hh]
  · have hh : 2*m-n<m := by omega
    simp [halfPhase,h0,ht,hm,hr0,hrm,hrt,hl,hh]

/-- Every consecutive phase except at the four boundary links agrees. -/
theorem stablePhase {G : Type*} [Group G] (m n : ℕ) (c : G)
    (hn : n<2*m) (h0 : n≠0) (hm : n≠m)
    (hm' : n+1≠m) (ht' : n+1≠2*m) :
    halfPhase m c (n+1)=halfPhase m c n := by
  have ht : n≠2*m := by omega
  have h0' : n+1≠0 := by omega
  have hl : n+1<m ↔ n<m := by omega
  simp [halfPhase,h0,hm,hm',ht,ht',h0',hl]

/-- The modified sequence preserves every original reflection identity. -/
theorem shiftedReflection {G : Type*} [CommGroup G]
    (m n : ℕ) (c s : G) (a : ℕ→G) (hn : n≤2*m)
    (h : a n * a (2*m-n)=s) :
    (halfPhase m c n * a n) * (halfPhase m c (2*m-n) * a (2*m-n)) = s := by
  calc
    _ = (halfPhase m c n * halfPhase m c (2*m-n)) * (a n * a (2*m-n)) := by ac_rfl
    _ = s := by rw [reflectionPhase m n c hn,one_mul,h]

/-- The original one-step law survives each nonboundary link. -/
theorem shiftedStep {G : Type*} [CommGroup G]
    (m n : ℕ) (c t : G) (a : ℕ→G) (hn : n<2*m)
    (h0 : n≠0) (hm : n≠m) (hm' : n+1≠m) (ht' : n+1≠2*m)
    (h : a (n+1)=t*a n) :
    halfPhase m c (n+1)*a (n+1)=t*(halfPhase m c n*a n) := by
  rw [stablePhase m n c hn h0 hm hm' ht',h]
  ac_rfl

#print axioms phaseAvoid
#print axioms phaseHit
#print axioms reflectionPhase
#print axioms stablePhase
#print axioms shiftedReflection
#print axioms shiftedStep
end PhaseObstruction1073
