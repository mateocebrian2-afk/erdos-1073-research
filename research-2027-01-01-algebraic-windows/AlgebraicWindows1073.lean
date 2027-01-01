import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

namespace AlgebraicWindows1073

theorem eqOfSmallDvd {q x : ℤ} (hq : 0 < q)
    (hl : -q < x) (hu : x < q) (hd : q ∣ x) : x = 0 := by
  obtain ⟨k, hk⟩ := hd
  rcases lt_trichotomy k 0 with hn | hz | hp
  · have hh : k ≤ -1 := by omega
    have hm := mul_le_mul_of_nonneg_left hh (le_of_lt hq)
    rw [hk] at hl
    nlinarith only [hm, hl]
  · simpa [hz] using hk
  · have hh : 1 ≤ k := by omega
    have hm := mul_le_mul_of_nonneg_left hh (le_of_lt hq)
    rw [hk] at hu
    nlinarith only [hm, hu]

theorem thirdBelow {q L A C e : ℤ}
    (hq : 0 < q) (he : e = 1 ∨ e = -1)
    (hL : L ≡ 1 [ZMOD 3]) (hA : A ≡ 1 [ZMOD 3])
    (hC : C ≡ 0 [ZMOD 3])
    (hl : -q < e * L * A^3 - C) (hu : e * L * A^3 - C < q)
    (hd : q ∣ e * L * A^3 - C) : False := by
  have hz := eqOfSmallDvd hq hl hu hd
  have hh : e * L * A^3 = C := by omega
  have hm : e * L * A^3 ≡ e [ZMOD 3] := by
    simpa using ((Int.ModEq.refl e).mul hL).mul (hA.pow 3)
  rw [hh] at hm
  have hb := hm.symm.trans hC
  rcases he with rfl | rfl <;> norm_num [Int.ModEq] at hb

theorem thirdAbove {q L B C e s : ℤ}
    (hq : 0 < q) (hs : s = 1 ∨ s = -1)
    (hB : B ≡ s [ZMOD 3]) (hC : C ≡ 0 [ZMOD 3])
    (hl : -q < e * L * C - B^3) (hu : e * L * C - B^3 < q)
    (hd : q ∣ e * L * C - B^3) : False := by
  have hz := eqOfSmallDvd hq hl hu hd
  have hh : e * L * C = B^3 := by omega
  have hm : e * L * C ≡ 0 [ZMOD 3] := by
    simpa using (Int.ModEq.refl (e * L)).mul hC
  rw [hh] at hm
  have hb := (hB.pow 3).symm.trans hm
  rcases hs with rfl | rfl <;> norm_num [Int.ModEq] at hb

theorem quarterAbove {q b B C e : ℤ}
    (hq : 0 < q) (he : e = 1 ∨ e = -1)
    (hB : B ≡ 1 [ZMOD 2])
    (hl : -q < 2*b*C-e*B^2) (hu : 2*b*C-e*B^2 < q)
    (hd : q ∣ 2*b*C-e*B^2) : False := by
  have hz := eqOfSmallDvd hq hl hu hd
  have hh : 2*b*C = e*B^2 := by omega
  have h2 : (2:ℤ) ≡ 0 [ZMOD 2] := by decide
  have he2 : e ≡ 1 [ZMOD 2] := by
    rcases he with rfl | rfl <;> decide
  have hm : 2*b*C ≡ 0 [ZMOD 2] := by
    simpa using (h2.mul (Int.ModEq.refl b)).mul (Int.ModEq.refl C)
  have hn : e*B^2 ≡ 1 [ZMOD 2] := by
    simpa using he2.mul (hB.pow 2)
  rw [hh] at hm
  have hb := hn.symm.trans hm
  norm_num [Int.ModEq] at hb

theorem quarterBelowLargeOffset {q b A C e : ℤ}
    (hq : 0 < q) (he : e = 1 ∨ e = -1)
    (hA : A ≡ 0 [ZMOD 5]) (hC : C ≡ 1 [ZMOD 5])
    (hl : -q < 2*b*A^2-e*C) (hu : 2*b*A^2-e*C < q)
    (hd : q ∣ 2*b*A^2-e*C) : False := by
  have hz := eqOfSmallDvd hq hl hu hd
  have hh : 2*b*A^2 = e*C := by omega
  have hm : 2*b*A^2 ≡ 0 [ZMOD 5] := by
    simpa using (Int.ModEq.refl (2*b)).mul (hA.pow 2)
  have hn : e*C ≡ e [ZMOD 5] := by
    simpa using (Int.ModEq.refl e).mul hC
  rw [hh] at hm
  have hb := hn.symm.trans hm
  rcases he with rfl | rfl <;> norm_num [Int.ModEq] at hb

theorem quarterOne {q b e : ℤ} (hq : 0 < q) (he : e=1 ∨ e= -1)
    (hl : -q < 2*b-e*16) (hu : 2*b-e*16 < q)
    (hd : q ∣ 2*b-e*16) : b=8 ∨ b= -8 := by
  have hz := eqOfSmallDvd hq hl hu hd
  omega

theorem quarterCenter {q b e : ℤ} (hq : 0 < q) (he : e=1 ∨ e= -1)
    (hl : -q < 2*b-e) (hu : 2*b-e < q)
    (hd : q ∣ 2*b-e) : False := by
  have hz := eqOfSmallDvd hq hl hu hd
  omega

theorem pairFive (a p q : ℤ) (hq : q=a*a+64) (hp : 2*p=a*a+61)
    (hpn : p%5≠0) (hqn : q%5≠0) : a%5=0 := by
  have hh := Int.emod_nonneg a (by decide : (5:ℤ) ≠ 0)
  have hj := Int.emod_lt_of_pos a (by decide : (0:ℤ)<5)
  have ha : a%5=0 ∨ a%5=1 ∨ a%5=2 ∨ a%5=3 ∨ a%5=4 := by omega
  have hmul := Int.mul_emod a a 5
  rcases ha with h | h | h | h | h
  · exact h
  all_goals
    rw [h] at hmul
    norm_num at hmul
    omega

#print axioms eqOfSmallDvd
#print axioms thirdBelow
#print axioms thirdAbove
#print axioms quarterAbove
#print axioms quarterBelowLargeOffset
#print axioms quarterOne
#print axioms quarterCenter
#print axioms pairFive

end AlgebraicWindows1073
