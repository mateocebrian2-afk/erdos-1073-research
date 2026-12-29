/- Erdős 1073 · Suma sobre los divisores primos distintos de las filas reales. -/
import Cadena1073
noncomputable section
namespace Umbral1073
open Nat Finset
open scoped Classical

def aparece (Y : ℝ) (q : ℕ) : Prop :=
  q.Prime ∧ ∃ p : ℕ, p.Prime ∧ 2 < p ∧ Y < (p : ℝ) ∧ (p : ℝ) ≤ 2*Y ∧
    p < q ∧ q ∣ (p-1)! + 1

def soporte (Y : ℝ) : Finset ℕ :=
  (range ((⌊2*Y⌋₊)! + 2)).filter (aparece Y)

theorem pertenece {Y : ℝ} {q : ℕ} : q ∈ soporte Y ↔ aparece Y q := by
  rw [soporte, Finset.mem_filter]
  refine ⟨fun h => h.2, fun h => ⟨?_,h⟩⟩
  obtain ⟨_,p,_,_,_,hu,_,hd⟩ := h
  have hp := Nat.le_floor hu
  have hq := Nat.le_of_dvd (by omega : 0 < (p-1)! + 1) hd
  have hc := Nat.factorial_le (show p-1 ≤ ⌊2*Y⌋₊ by omega)
  rw [Finset.mem_range]
  omega

def U4 (Y : ℝ) : ℝ := ∑ q ∈ soporte Y, (Y/(q : ℝ))^4

theorem un_testigo {Y : ℝ} {q : ℕ} (h : aparece Y q) (hb : (q : ℝ) ≤ 2*Y) :
    (1 : ℝ)/16 ≤ U4 Y := by
  have hq : (0 : ℝ) < q := by exact_mod_cast h.1.pos
  have he : (1 : ℝ)/2 ≤ Y/q := by
    apply (le_div_iff₀ hq).mpr
    linarith
  calc
    (1 : ℝ)/16 = ((1 : ℝ)/2)^4 := by norm_num
    _ ≤ (Y/(q : ℝ))^4 := pow_le_pow_left₀ (by norm_num) he 4
    _ ≤ U4 Y := by
      unfold U4
      exact Finset.single_le_sum (f := fun r : ℕ => (Y/(r : ℝ))^4)
        (fun r _ => by positivity) (pertenece.mpr h)

theorem cota_35 (Y : ℝ) (h₁ : 4096 ≤ Y) (h₂ : Y ≤ 2^35) :
    (1 : ℝ)/16 ≤ U4 Y := by
  obtain ⟨p,q,_,hp,hq,hl,hlt,hu,_,hd⟩ := Cadena1073.hasta_35 Y h₁ h₂
  have hr : (p : ℝ) < (q : ℝ) := by exact_mod_cast hlt
  have h2 : (2 : ℝ) < (p : ℝ) := by linarith
  have hdq := Nat.dvd_trans (Nat.dvd_mul_left q p) hd
  exact un_testigo ⟨hq,p,hp,by exact_mod_cast h2,hl,hr.le.trans hu,hlt,hdq⟩ hu

#print axioms pertenece
#print axioms un_testigo
#print axioms cota_35
end Umbral1073
