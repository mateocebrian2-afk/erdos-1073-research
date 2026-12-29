/-
  Erdős 1073. De la reflexión de Wilson al criterio de crecimiento.
  Borrador del proyecto de Mateo Cebrián Fraile, 29 de diciembre de 2026.
  La hipótesis de abundancia no se demuestra en este archivo.
-/
import Mathlib.NumberTheory.Wilson
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Set.Card
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace Criterio1073
open Nat

/-- Reflexión de los factoriales complementarios, incluido el signo. -/
theorem reflejo (q n d : ℕ) (h : n+d+1=q) :
    (n ! : ZMod q) * (d ! : ZMod q) =
      (-1 : ZMod q)^d * ((q-1)! : ZMod q) := by
  induction d generalizing n with
  | zero =>
    have hn : n = q-1 := by omega
    rw [hn]
    simp
  | succ d ih =>
    have hn : ((d+1:ℕ) : ZMod q) = -((n+1:ℕ) : ZMod q) := by
      apply eq_neg_of_add_eq_zero_left
      rw [← Nat.cast_add, show d+1+(n+1)=q by omega, ZMod.natCast_self]
    have hi := ih (n+1) (by omega)
    rw [Nat.factorial_succ, Nat.cast_mul] at hi
    rw [Nat.factorial_succ, Nat.cast_mul, hn, pow_succ]
    calc
      _ = -((((n+1:ℕ) : ZMod q) * (n ! : ZMod q)) * (d ! : ZMod q)) := by ring
      _ = _ := by rw [hi]; ring

/-- El criterio complementario usa sólo el factorial de la diferencia. -/
theorem signo_iff {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (h2 : 2 < p) (hlt : p < q) :
    ((q-p)! : ZMod q) = 1 ↔ q ∣ (p-1)! + 1 := by
  letI : Fact q.Prime := ⟨hq⟩
  have he : Even (q-p) := by
    have h₁ := Nat.odd_iff.mp (hp.odd_of_ne_two (by omega))
    have h₂ := Nat.odd_iff.mp (hq.odd_of_ne_two (by omega))
    rw [Nat.even_iff]; omega
  have h := reflejo q (p-1) (q-p) (by omega)
  rw [he.neg_one_pow, one_mul, ZMod.wilsons_lemma] at h
  rw [← ZMod.natCast_eq_zero_iff, Nat.cast_add, Nat.cast_one]
  constructor
  · intro hd
    rw [hd, mul_one] at h
    rw [h, neg_add_cancel]
  · intro hneg
    have h₁ := eq_neg_of_add_eq_zero_left hneg
    rw [h₁, neg_one_mul] at h
    exact neg_injective h

theorem producto {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (h2 : 2 < p) (hlt : p < q) (hit : ((q-p)! : ZMod q) = 1) :
    p*q ∣ (p-1)! + 1 := by
  letI : Fact p.Prime := ⟨hp⟩
  apply ((Nat.coprime_primes hp hq).mpr hlt.ne).mul_dvd_of_dvd_of_dvd
  · rw [← ZMod.natCast_eq_zero_iff, Nat.cast_add, Nat.cast_one, ZMod.wilsons_lemma,
      neg_add_cancel]
  · exact (signo_iff hp hq h2 hlt).mp hit

/-- Dos parejas de primos ordenadas que producen el mismo entero coinciden. -/
theorem unico {p q r s : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hr : r.Prime) (hs : s.Prime) (hpq : p < q) (hrs : r < s)
    (he : p*q = r*s) : p = r ∧ q = s := by
  have ha : p ∣ r*s := he ▸ dvd_mul_right p q
  have hb : r ∣ p*q := he.symm ▸ dvd_mul_right r s
  have hpr : p = r := by
    rcases hp.dvd_mul.mp ha with h|h
    · exact (Nat.prime_dvd_prime_iff_eq hp hr).mp h
    have hps := (Nat.prime_dvd_prime_iff_eq hp hs).mp h
    rcases hr.dvd_mul.mp hb with g|g
    · exact ((Nat.prime_dvd_prime_iff_eq hr hp).mp g).symm
    have hrq := (Nat.prime_dvd_prime_iff_eq hr hq).mp g
    omega
  subst r
  exact ⟨rfl,Nat.eq_of_mul_eq_mul_left hp.pos he⟩

/-- Naturales compuestos contados por Erdős, con límite estricto. -/
def validos (x : ℕ) : Set ℕ :=
  {u | 1 < u ∧ ¬u.Prime ∧ ∃ n : ℕ, n ! + 1 ≡ 0 [MOD u] ∧ u < x}

noncomputable def cuenta (x : ℕ) : ℕ := (validos x).ncard

def par (p q : ℕ) : Prop :=
  p.Prime ∧ q.Prime ∧ 2 < p ∧ p < q ∧ ((q-p)! : ZMod q) = 1

/-- Cota para un conjunto arbitrario de pares, sin dividir por multiplicidades. -/
theorem inyeccion (x : ℕ) (S : Set (ℕ × ℕ))
    (hf : ∀ a ∈ S, par a.1 a.2 ∧ a.1*a.2 < x) :
    S.ncard ≤ cuenta x := by
  let f : ℕ × ℕ → ℕ := fun a => a.1*a.2
  have hinj : Set.InjOn f S := by
    intro a ha b hb hab
    obtain ⟨hp,hq,_,h₁,_⟩ := (hf a ha).1
    obtain ⟨hr,hs,_,h₂,_⟩ := (hf b hb).1
    exact Prod.ext_iff.mpr (unico hp hq hr hs h₁ h₂ hab)
  have incl : f '' S ⊆ validos x := by
    rintro _ ⟨⟨p,q⟩,ha,rfl⟩
    obtain ⟨⟨hp,hq,h2,hlt,hit⟩,hbound⟩ := hf (p,q) ha
    change 1 < p*q ∧ ¬(p*q).Prime ∧ _
    refine ⟨?_,Nat.not_prime_mul hp.ne_one hq.ne_one, p-1, ?_,hbound⟩
    · exact hp.one_lt.trans (by simpa using Nat.mul_lt_mul_of_pos_left hq.one_lt hp.pos)
    · exact Nat.modEq_zero_iff_dvd.mpr (producto hp hq h2 hlt hit)
  have hfin : (validos x).Finite :=
    (Set.finite_Iio x).subset (by
      rintro u ⟨_,_,n,_,h⟩
      exact h)
  rw [← Set.ncard_image_of_injOn hinj]
  exact Set.ncard_le_ncard incl hfin

/-- En esta versión de Mathlib expresamos "compuesto" por 1 < u y no primo. -/
noncomputable def A (x : ℕ) : ℝ := cuenta x

open Filter Asymptotics
def conjetura : Prop :=
  ∃ o : ℕ → ℝ, o =o[atTop] (1 : ℕ → ℝ) ∧ ∀ x : ℕ, A x ≤ (x : ℝ) ^ (o x)

/-- Consecuencia de la conjetura para cualquier potencia natural positiva. -/
theorem subpotencia (hc : conjetura) (k : ℕ) (hk : k ≠ 0) :
    ∃ B : ℕ, ∀ x ≥ B, (cuenta x)^k < x := by
  obtain ⟨o,ho,hA⟩ := hc
  have hkr : (0:ℝ) < k := by exact_mod_cast Nat.pos_of_ne_zero hk
  obtain ⟨b,hb⟩ := Filter.eventually_atTop.mp
    (ho.def (show (0:ℝ) < 1 / (2 * k) by positivity))
  refine ⟨b+2, ?_⟩
  intro x hx
  have h1 : (1:ℝ) < x := Nat.one_lt_cast.mpr (by omega)
  have he := hb x (by omega)
  simp only [Pi.one_apply, Real.norm_eq_abs, abs_one, mul_one] at he
  have hsmall : o x * (k:ℝ) < 1 := by
    have h := (le_div_iff₀ (by positivity : 0 < 2*(k:ℝ))).mp
      ((le_abs_self (o x)).trans he)
    linarith
  have hpow : (A x)^k < (x:ℝ) := by
    have ha : 0 ≤ A x := by unfold A; positivity
    calc
      _ ≤ ((x:ℝ) ^ (o x)) ^ k := pow_le_pow_left₀ ha (hA x) k
      _ = (x:ℝ) ^ (o x * (k:ℝ)) := (Real.rpow_mul_natCast (by positivity) _ _).symm
      _ < (x:ℝ) ^ (1:ℝ) := Real.rpow_lt_rpow_of_exponent_lt h1 hsmall
      _ = _ := Real.rpow_one _
  unfold A at hpow
  exact_mod_cast hpow

/-- U(Y) cuenta todos los pares ordenados p < q ≤ Y que pasan el test exacto. -/
noncomputable def U (Y : ℕ) : ℕ :=
  {a : ℕ × ℕ | par a.1 a.2 ∧ a.2 ≤ Y}.ncard

theorem puente (Y : ℕ) : U Y ≤ cuenta (Y^2) := by
  apply inyeccion
  rintro ⟨p,q⟩ ⟨hpq,hq⟩
  refine ⟨hpq,?_⟩
  obtain ⟨hp,hq',_,hlt,_⟩ := hpq
  change p*q < Y^2
  rw [sq]
  exact (Nat.mul_lt_mul_of_pos_right hlt hq'.pos).trans_le (Nat.mul_le_mul hq hq)

/-- Único supuesto aritmético asintótico pendiente en esta ruta. -/
def abundancia (k : ℕ) : Prop := ∀ M : ℕ, ∃ Y ≥ M, Y ≤ U Y ^ k

theorem refutacion_condicional (k : ℕ) (hk : 0 < k)
    (hab : abundancia k) : ¬ conjetura := by
  intro hc
  obtain ⟨B,hB⟩ := subpotencia hc (k*2) (by omega)
  obtain ⟨Y,hY,h⟩ := hab (B+1)
  have h1 : B ≤ Y^2 := by nlinarith
  have h2 := hB (Y^2) h1
  have h3 := h.trans (Nat.pow_le_pow_left (puente Y) k)
  rw [pow_mul] at h2
  exact (not_lt_of_ge (Nat.pow_le_pow_left h3 2)) h2

theorem umbral_001 (hab : abundancia 500) : ¬ conjetura :=
  refutacion_condicional 500 (by decide) hab

/-- Ejemplo aritmético. El par (19,23) da el compuesto 437. -/
example : 19*23 ∣ (19-1)! + 1 := by
  apply producto (by decide) (by decide) (by decide) (by decide)
  rw [← Nat.cast_one (R := ZMod 23), ZMod.natCast_eq_natCast_iff]
  decide

#print axioms reflejo
#print axioms signo_iff
#print axioms inyeccion
#print axioms umbral_001
end Criterio1073
