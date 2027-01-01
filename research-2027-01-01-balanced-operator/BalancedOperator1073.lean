import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

open scoped BigOperators
namespace BalancedOperator1073

def strip (a l : ℕ) : ℕ := ∏ i ∈ Finset.range l, (a+i)

theorem stripSucc (a l : ℕ) : strip a (l+1)=strip a l*(a+l) := by
  simp only [strip, Finset.prod_range_succ]

theorem stripPos {a : ℕ} (ha : 0<a) (l : ℕ) : 0<strip a l := by
  induction l with
  | zero => simp [strip]
  | succ l ih =>
    rw [stripSucc]
    exact Nat.mul_pos ih (by omega)

theorem stripStartMono {a b : ℕ} (h : a≤b) (l : ℕ) : strip a l≤strip b l := by
  induction l with
  | zero => simp [strip]
  | succ l ih =>
    rw [stripSucc,stripSucc]
    exact Nat.mul_le_mul ih (by omega)

theorem stripStartStrict {a b l : ℕ} (ha : 0<a) (h : a<b) (hl : 0<l) :
    strip a l < strip b l := by
  cases l with
  | zero => omega
  | succ k =>
    rw [stripSucc,stripSucc]
    calc
      strip a k*(a+k) < strip a k*(b+k) :=
        Nat.mul_lt_mul_of_pos_left (by omega) (stripPos ha k)
      _ ≤ strip b k*(b+k) := Nat.mul_le_mul_right _ (stripStartMono (le_of_lt h) k)

theorem stripLenMono {a l L : ℕ} (ha : 0<a) (h : l≤L) : strip a l≤strip a L := by
  induction L generalizing l with
  | zero =>
    have hh : l=0 := by omega
    subst l
    exact Nat.le_refl _
  | succ L ih =>
    by_cases he : l=L+1
    · subst l
      exact Nat.le_refl _
    · have hL : l≤L := by omega
      calc
        strip a l ≤ strip a L := ih hL
        _ ≤ strip a (L+1) := by
          rw [stripSucc]
          have hh : 1≤a+L := by omega
          have hm := Nat.mul_le_mul_left (strip a L) hh
          simpa using hm

theorem rectangleStrict {d1 d2 t1 t2 : ℕ}
    (hd0 : 0<d1) (ht0 : 0<t1) (hd : d1<d2) (ht : t1<t2) :
    strip (d1*t1) ((d2-d1)*t1) < strip (d1*t2) ((d2-d1)*t2) := by
  have hc : 0<d2-d1 := by omega
  have ht2 : 0<t2 := by omega
  have hstart : d1*t1<d1*t2 := Nat.mul_lt_mul_of_pos_left ht hd0
  have hlen : (d2-d1)*t1≤(d2-d1)*t2 := Nat.mul_le_mul_left _ (le_of_lt ht)
  exact lt_of_lt_of_le
    (stripStartStrict (Nat.mul_pos hd0 ht0) hstart (Nat.mul_pos hc ht0))
    (stripLenMono (Nat.mul_pos hd0 ht2) hlen)

theorem rectNonzero {d1 d2 t1 t2 : ℕ}
    (hd0 : 0<d1) (ht0 : 0<t1) (hd : d1<d2) (ht : t1<t2) :
    0 < strip (d1*t2) ((d2-d1)*t2) - strip (d1*t1) ((d2-d1)*t1) := by
  have h := rectangleStrict hd0 ht0 hd ht
  omega

theorem balancedSaving : (1:ℚ) - (1/2)/8 = 15/16 := by ring

theorem markovSaving (a : ℚ) : 4*(1-a/8)-4*(1-a/16) = -a/4 := by ring

#print axioms stripSucc
#print axioms stripPos
#print axioms stripStartMono
#print axioms stripStartStrict
#print axioms stripLenMono
#print axioms rectangleStrict
#print axioms rectNonzero
#print axioms balancedSaving
#print axioms markovSaving
end BalancedOperator1073
