/- Erdős 1073. Dos intervalos, el coste de una cubierta y el umbral de recuento.
   Este archivo no demuestra la abundancia a altura polinómica ni importa abc. -/
import Criterio1073
namespace Radical1073
open Nat Finset Criterio1073

theorem hueco {p r q : ℕ} (hp : 1 ≤ p) (hpr : p ≤ r)
    (hpq : q ∣ (p - 1)! + 1) (hrq : q ∣ (r - 1)! + 1) :
    q ∣ p.ascFactorial (r - p) - 1 := by
  have hm := Nat.dvd_mul_right_of_dvd hpq (p.ascFactorial (r - p))
  rw [add_mul, one_mul, Nat.factorial_mul_ascFactorial' p _ hp, Nat.add_sub_of_le hpr] at hm
  have hd := Nat.dvd_sub hm hrq
  rw [Nat.add_sub_add_left] at hd
  exact hd

theorem no_divide {q d : ℕ} (hq : q.Prime) (hd : d < q) : ¬q ∣ d ! := by
  induction d with
  | zero => exact hq.not_dvd_one
  | succ d ih =>
    rw [factorial_succ, hq.dvd_mul]
    rintro (ha|hb)
    · exact (not_le_of_gt hd) (Nat.le_of_dvd (by omega) ha)
    · exact ih (by omega) hb

theorem diferencia {q A B k : ℕ} (hq : q.Prime) (hk : k < q)
    (hab : A < B) (ha : 1 ≤ A)
    (haq : q ∣ A-1) (hbq : q ∣ B-1)
    (hak : k ! ∣ A) (hbk : k ! ∣ B) :
    q * k ! ≤ B - A := by
  have h := Nat.dvd_sub hbq haq
  rw [show B-1-(A-1)=B-A by omega] at h
  exact Nat.le_of_dvd (by omega)
    ((hq.coprime_iff_not_dvd.mpr (no_divide hq hk)).mul_dvd_of_dvd_of_dvd h
      (Nat.dvd_sub hbk hak))

theorem dos_huecos {q a b d D : ℕ}
    (hq : q.Prime) (hd : d < q) (hle : d ≤ D)
    (ha : 1 ≤ a.ascFactorial d) (hb : 1 ≤ b.ascFactorial D)
    (hdif : a.ascFactorial d ≠ b.ascFactorial D)
    (hau : q ∣ a.ascFactorial d - 1) (hbu : q ∣ b.ascFactorial D - 1) :
    q * d ! ≤ max (a.ascFactorial d) (b.ascFactorial D) := by
  have h1 := Nat.factorial_dvd_ascFactorial a d
  have h2 := (Nat.factorial_dvd_factorial hle).trans (Nat.factorial_dvd_ascFactorial b D)
  rcases lt_or_gt_of_ne hdif with h|h
  · exact (diferencia hq hd h ha hau hbu h1 h2).trans
      ((Nat.sub_le _ _).trans (le_max_right _ _))
  · exact (diferencia hq hd h hb hbu hau h2 h1).trans
      ((Nat.sub_le _ _).trans (le_max_left _ _))

theorem paso_log {p r : ℝ} (hp : 0 < p) (hr : 0 < r) :
    (r-p)/r ≤ Real.log r - Real.log p := by
  have h := Real.log_le_sub_one_of_pos (div_pos hp hr)
  rw [Real.log_div hp.ne' hr.ne'] at h
  rw [sub_div, div_self hr.ne']
  linarith

theorem cubierta {ι κ : Type*} [DecidableEq ι] [DecidableEq κ]
    (S R : Finset ι) (T : Finset κ) (w : ι → κ → ℝ)
    (e : ι → ℝ) (c : ℝ)
    (hr : R ⊆ S)
    (hrow : ∀ i ∈ S \ R, 1 ≤ e i + ∑ j ∈ T, w i j)
    (hcol : ∀ j ∈ T, ∑ i ∈ S \ R, w i j ≤ c) :
    (S.card : ℝ) ≤ R.card + (∑ i ∈ S \ R, e i) + T.card*c := by
  have h := Finset.sum_le_sum hrow
  rw [Finset.sum_const, nsmul_eq_mul, mul_one, Finset.sum_add_distrib, Finset.sum_comm] at h
  have hh := Finset.sum_le_sum hcol
  rw [Finset.sum_const, nsmul_eq_mul] at hh
  have ht : ((S \ R).card : ℝ) + R.card = S.card := by
    exact_mod_cast Finset.card_sdiff_add_card_eq_card hr
  linarith

theorem tamano {Y p q : ℕ} (h : p^3 < q^2) (hy : q ≤ Y^3) :
    p*q < Y^5 := by
  have hlt : p^3 < (Y^2)^3 := by
    calc
      _ < q^2 := h
      _ ≤ (Y^3)^2 := Nat.pow_le_pow_left hy _
      _ = (Y^2)^3 := by ring
  have hp : p < Y^2 := by
    by_contra! hle
    exact (not_le_of_gt hlt) (Nat.pow_le_pow_left hle 3)
  have hq : 0 < q := by
    by_contra! hz
    have hh : q=0 := by omega
    rw [hh] at h
    simp at h
  calc
    p*q < Y^2*q := Nat.mul_lt_mul_of_pos_right hp hq
    _ ≤ Y^2*Y^3 := Nat.mul_le_mul_left _ hy
    _ = Y^5 := by ring

theorem exterior {Y : ℕ} (S : Finset (ℕ × ℕ))
    (hf : ∀ z ∈ S, par z.1 z.2 ∧ z.1^3 < z.2^2 ∧ z.2 ≤ Y^3) :
    S.card ≤ cuenta (Y^5) := by
  rw [← Set.ncard_coe_finset]
  apply inyeccion
  intro z hz
  obtain ⟨hp,h,hq⟩ := hf z hz
  exact ⟨hp,tamano h hq⟩

set_option exponentiation.threshold 2000

theorem condicional (h : ∀ M : ℕ, ∃ Y ≥ M, ∃ S : Finset (ℕ × ℕ),
    (∀ z ∈ S, par z.1 z.2 ∧ z.1^3 < z.2^2 ∧ z.2 ≤ Y^3) ∧ Y ≤ S.card^200) :
    ¬ conjetura := by
  intro hc
  obtain ⟨B,hB⟩ := subpotencia hc (200*5) (by decide)
  obtain ⟨Y,hY,S,hs,hk⟩ := h (B+1)
  have hy : B ≤ Y^5 := le_trans (show B ≤ Y by omega)
    (by simpa using Nat.pow_le_pow_right (show 0<Y by omega) (show 1≤5 by decide))
  have he := hB (Y^5) hy
  rw [pow_mul] at he
  exact (not_lt_of_ge (Nat.pow_le_pow_left (hk.trans
    (Nat.pow_le_pow_left (exterior S hs) 200)) 5)) he

#print axioms hueco
#print axioms dos_huecos
#print axioms paso_log
#print axioms cubierta
#print axioms exterior
#print axioms condicional
end Radical1073
