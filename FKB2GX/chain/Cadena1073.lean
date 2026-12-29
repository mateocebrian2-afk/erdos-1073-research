/-
  Erdős 1073 · Certificado de cobertura mediante factoriales complementarios.
  Proyecto de Mateo Cebrián Fraile · 29 de diciembre de 2026.
  El único uso de native_decide es el certificado booleano finito.
  La corrección del verificador y las implicaciones son lemas generales.
-/
import Criterio1073

namespace Cadena1073
open Nat Criterio1073

/-- Producto descendente, con acumulador y reducción modular en cada paso. -/
def residuo (q : ℕ) : ℕ → ℕ → ℕ
  | 0, a => a
  | n+1, a => residuo q n (((n+1)*a) % q)

theorem residuo_correcto (q n a : ℕ) :
    (residuo q n a : ZMod q) = (n ! : ZMod q) * (a : ZMod q) := by
  induction n generalizing a with
  | zero => simp [residuo]
  | succ n ih =>
    rw [residuo, ih, ZMod.natCast_mod, Nat.factorial_succ, Nat.cast_mul, Nat.cast_mul]
    ring

def comprueba (p q : ℕ) : Bool :=
  decide (p.Prime ∧ q.Prime ∧ 2<p ∧ p<q ∧ residuo q (q-p) 1 = 1)

theorem comprueba_correcto {p q : ℕ} (h : comprueba p q = true) : par p q := by
  unfold comprueba at h
  obtain ⟨hp,hq,h2,hlt,hr⟩ := of_decide_eq_true h
  refine ⟨hp,hq,h2,hlt,?_⟩
  have he := residuo_correcto q (q-p) 1
  rw [hr, Nat.cast_one, mul_one] at he
  exact he.symm

/-- La fila actual cubre desde a hasta p, sin incluir p. -/
def enlaza (b : ℕ) : ℕ → List (ℕ × ℕ) → Bool
  | a, [] => decide (b ≤ a)
  | a, (p,q)::xs =>
    comprueba p q && decide (q ≤ 2*a) && enlaza b p xs

theorem todas {a b : ℕ} {xs : List (ℕ × ℕ)}
    (h : enlaza b a xs = true) : ∀ z ∈ xs, par z.1 z.2 := by
  induction xs generalizing a with
  | nil => simp
  | cons z xs ih =>
    obtain ⟨p,q⟩ := z
    simp only [enlaza, Bool.and_eq_true, decide_eq_true_eq] at h
    intro w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact comprueba_correcto h.1.1
    · exact ih h.2 w hw

theorem recorre {a b Y : ℕ} {xs : List (ℕ × ℕ)}
    (h : enlaza b a xs = true) (h₁ : a ≤ Y) (h₂ : Y < b) :
    ∃ p q : ℕ, (p,q) ∈ xs ∧ Y < p ∧ q ≤ 2*Y := by
  induction xs generalizing a with
  | nil =>
    simp only [enlaza, decide_eq_true_eq] at h
    omega
  | cons z xs ih =>
    obtain ⟨p,q⟩ := z
    simp only [enlaza, Bool.and_eq_true, decide_eq_true_eq] at h
    by_cases hY : Y < p
    · exact ⟨p,q,List.mem_cons_self,hY,h.1.2.trans (Nat.mul_le_mul_left 2 h₁)⟩
    · obtain ⟨r,s,hm,hYr,hs⟩ := ih h.2 (by omega)
      exact ⟨r,s,List.mem_cons_of_mem _ hm,hYr,hs⟩

-- INICIO DE DATOS
def lista : List (ℕ × ℕ) :=
  [(6803, 7333),
   (12527, 12743),
   (22247, 23099),
   (43151, 43319),
   (79609, 83221),
   (154523, 157579),
   (303143, 305021),
   (596941, 606223),
   (1179641, 1180351),
   (2357027, 2358899),
   (4646711, 4698091),
   (9235739, 9269269),
   (18299807, 18324343),
   (36070799, 36095893),
   (71321797, 71385121),
   (141777577, 141807517),
   (281938801, 281976707),
   (562650073, 562713527),
   (1123165811, 1123172903),
   (2204518049, 2204562817),
   (4388959583, 4389003107),
   (8702722157, 8702740967),
   (17283133169, 17283139817),
   (34476064531, 34476129199)]

def limite : ℕ := 34476064531
-- FIN DE DATOS

theorem certificado : enlaza limite 4096 lista = true := by native_decide

theorem filas : ∀ z ∈ lista, par z.1 z.2 := todas certificado

theorem cobertura (Y : ℕ) (h₁ : 4096 ≤ Y) (h₂ : Y < limite) :
    ∃ p q : ℕ, (p,q) ∈ lista ∧ p.Prime ∧ q.Prime ∧ Y < p ∧ p < q ∧
      q ≤ 2*Y ∧ ((q-p)! : ZMod q) = 1 ∧ p*q ∣ (p-1)! + 1 := by
  obtain ⟨p,q,hm,hY,hqY⟩ := recorre certificado h₁ h₂
  obtain ⟨hp,hq,h2,hlt,hh⟩ := filas (p,q) hm
  exact ⟨p,q,hm,hp,hq,hY,hlt,hqY,hh,producto hp hq h2 hlt hh⟩

theorem cobertura_real (Y : ℝ) (h₁ : 4096 ≤ Y) (h₂ : Y < (limite : ℝ)) :
    ∃ p q : ℕ, (p,q) ∈ lista ∧ p.Prime ∧ q.Prime ∧ Y < (p : ℝ) ∧ p < q ∧
      (q : ℝ) ≤ 2*Y ∧ ((q-p)! : ZMod q) = 1 ∧ p*q ∣ (p-1)! + 1 := by
  have h₀ : 0 ≤ Y := by linarith
  have hL : 4096 ≤ ⌊Y⌋₊ := Nat.le_floor (by norm_num; exact h₁)
  have hU : ⌊Y⌋₊ < limite := (Nat.floor_lt h₀).mpr h₂
  obtain ⟨p,q,hm,hp,hq,hl,hlt,hu,hh,hd⟩ := cobertura _ hL hU
  refine ⟨p,q,hm,hp,hq,(Nat.floor_lt h₀).mp hl,hlt,?_,hh,hd⟩
  have hc : (q : ℝ) ≤ 2*(⌊Y⌋₊ : ℝ) := by exact_mod_cast hu
  linarith [Nat.floor_le h₀]

theorem hasta_35 (Y : ℝ) (h₁ : 4096 ≤ Y) (h₂ : Y ≤ 2^35) :
    ∃ p q : ℕ, (p,q) ∈ lista ∧ p.Prime ∧ q.Prime ∧ Y < (p : ℝ) ∧ p < q ∧
      (q : ℝ) ≤ 2*Y ∧ ((q-p)! : ZMod q) = 1 ∧ p*q ∣ (p-1)! + 1 :=
  cobertura_real Y h₁ (lt_of_le_of_lt h₂ (by norm_num [limite]))

#print axioms residuo_correcto
#print axioms comprueba_correcto
#print axioms todas
#print axioms recorre
#print axioms certificado
#print axioms filas
#print axioms cobertura
#print axioms cobertura_real
#print axioms hasta_35
end Cadena1073

