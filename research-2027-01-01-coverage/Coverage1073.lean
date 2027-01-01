import Mathlib.Data.Finset.Max
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.Factorial.Basic

open Finset

namespace DistinctCoverage1073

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

def rep (P : Finset ℕ) (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  if h : (P.filter fun p => f p = n).Nonempty then
    (P.filter fun p => f p = n).min' h else 0

theorem rep_spec (P : Finset ℕ) (f : ℕ → ℕ) {p : ℕ} (hp : p ∈ P) :
    rep P f (f p) ∈ P ∧ f (rep P f (f p)) = f p ∧ rep P f (f p) ≤ p := by
  have hmem : p ∈ P.filter (fun q => f q = f p) := by simp [hp]
  have hne : (P.filter (fun q => f q = f p)).Nonempty := ⟨p,hmem⟩
  unfold rep
  rw [dif_pos hne]
  have h := Finset.min'_mem _ hne
  exact ⟨(Finset.mem_filter.mp h).1, (Finset.mem_filter.mp h).2,
    Finset.min'_le _ _ hmem⟩

/-- Distinct prime labels, one actual factorial witness per label, yield
at least the surplus over occupied rows in distinct squarefree semiprimes. -/
theorem coverageSurplus (P : Finset ℕ) (f : ℕ → ℕ) (Q : ℕ)
    (hprime : ∀ p ∈ P, p.Prime)
    (hbound : ∀ p ∈ P, p ≤ Q)
    (hdiv : ∀ p ∈ P, p ∣ (f p).factorial + 1) :
    ∃ T : Finset ℕ, P.card ≤ T.card + (P.image f).card ∧
      ∀ m ∈ T, m < Q^2+1 ∧
        ∃ a b n : ℕ, a.Prime ∧ b.Prime ∧ a < b ∧ m = a*b ∧
          m ∣ n.factorial+1 := by
  let R := (P.image f).image (rep P f)
  have hRP : R ⊆ P := by
    intro x hx
    obtain ⟨n,hn, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hn
    exact (rep_spec P f hp).1
  have hRcard : R.card ≤ (P.image f).card := Finset.card_image_le
  let S := P \ R
  let g := fun p => rep P f (f p) * p
  have hlt : ∀ p ∈ S, rep P f (f p) < p := by
    intro p hp
    have hpP := (Finset.mem_sdiff.mp hp).1
    have hnR := (Finset.mem_sdiff.mp hp).2
    have hrepR : rep P f (f p) ∈ R :=
      Finset.mem_image.mpr ⟨f p, Finset.mem_image.mpr ⟨p,hpP,rfl⟩,rfl⟩
    exact lt_of_le_of_ne (rep_spec P f hpP).2.2 (fun h => hnR (h ▸ hrepR))
  have hg : Set.InjOn g ↑S := by
    intro p hp q hq heq
    have hpP := (Finset.mem_sdiff.mp hp).1
    have hqP := (Finset.mem_sdiff.mp hq).1
    exact (orderedPrimeProduct _ _ _ _
      (hprime _ (rep_spec P f hpP).1) (hprime _ hpP)
      (hprime _ (rep_spec P f hqP).1) (hprime _ hqP)
      (hlt _ hp) (hlt _ hq) heq).2
  let T := S.image g
  have htcard : T.card = S.card := Finset.card_image_of_injOn hg
  have hscard : S.card + R.card = P.card := Finset.card_sdiff_add_card_eq_card hRP
  refine ⟨T, by omega, ?_⟩
  intro m hm
  obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hm
  have hpP := (Finset.mem_sdiff.mp hp).1
  obtain ⟨hrP,hrf,_⟩ := rep_spec P f hpP
  have ha := hprime _ hrP
  have hb := hprime _ hpP
  have hneq := (hlt p hp).ne
  have hcop := (Nat.coprime_primes ha hb).mpr hneq
  have hd1 := hdiv _ hrP
  rw [hrf] at hd1
  have hd := hcop.mul_dvd_of_dvd_of_dvd hd1 (hdiv _ hpP)
  change rep P f (f p)*p < Q^2+1 ∧ _
  refine ⟨?_, rep P f (f p),p,f p,ha,hb,hlt _ hp,rfl,hd⟩
  have hmul := Nat.mul_le_mul (hbound _ hrP) (hbound _ hpP)
  rw [pow_two]
  omega

/-- If all chosen indices are in [1,N], at most N rows are occupied. -/
theorem coverageBound (P : Finset ℕ) (f : ℕ → ℕ) (N Q : ℕ)
    (hprime : ∀ p ∈ P, p.Prime)
    (hbound : ∀ p ∈ P, p ≤ Q)
    (hindex : ∀ p ∈ P, 1 ≤ f p ∧ f p ≤ N)
    (hdiv : ∀ p ∈ P, p ∣ (f p).factorial + 1) :
    ∃ T : Finset ℕ, P.card ≤ T.card + N ∧
      ∀ m ∈ T, m < Q^2+1 ∧
        ∃ a b n : ℕ, a.Prime ∧ b.Prime ∧ a < b ∧ m = a*b ∧
          m ∣ n.factorial+1 := by
  let R := P.image f
  have hr : ∀ n ∈ R, 1 ≤ n ∧ n ≤ N := by
    intro n hn
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hn
    exact hindex p hp
  have hi : Set.InjOn (fun n : ℕ => n-1) ↑R := by
    intro n hn m hm he
    have := (hr n hn).1
    have := (hr m hm).1
    dsimp at he
    omega
  have hsub : R.image (fun n => n-1) ⊆ Finset.range N := by
    intro i hi
    obtain ⟨n,hn,rfl⟩ := Finset.mem_image.mp hi
    have := hr n hn
    rw [Finset.mem_range]
    omega
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn hi, Finset.card_range] at hc
  obtain ⟨T,ht,hs⟩ := coverageSurplus P f Q hprime hbound hdiv
  change P.card ≤ T.card + R.card at ht
  exact ⟨T,by omega,hs⟩

#print axioms coverageSurplus
#print axioms coverageBound
end DistinctCoverage1073
