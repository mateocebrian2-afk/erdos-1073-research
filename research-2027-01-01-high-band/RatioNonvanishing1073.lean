import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Int.Basic

namespace RatioNonvanishing1073

/-- If B = R(A-1)+1, A,R≥2, any nonzero positive rational equality
s B = t A has numerator t at least A. This is sharper than bounding
s,t and requiring A larger than the square of the frequency range. -/
theorem ratioNumeratorLower {A B R s t : ℕ}
    (hA : 2 ≤ A) (hR : 2 ≤ R) (hs : 0 < s)
    (hB : B = R*(A-1)+1) (heq : s*B=t*A) : A ≤ t := by
  have hRA : R*A=R*(A-1)+R := by
    calc
      R*A=R*((A-1)+1) := by rw [Nat.sub_add_cancel (by omega : 1≤A)]
      _=R*(A-1)+R := by simp [Nat.mul_add]
  have hbR : B+(R-1)=R*A := by
    rw [hB,hRA]
    omega
  have hsR : s*R=s+s*(R-1) := by
    calc
      s*R=s*((R-1)+1) := by rw [Nat.sub_add_cancel (by omega : 1≤R)]
      _=s+s*(R-1) := by rw [Nat.mul_add,Nat.mul_one,Nat.add_comm]
  have hsum : t*A+s*(R-1)=s*R*A := by
    calc
      t*A+s*(R-1)=s*B+s*(R-1) := by rw [heq]
      _=s*(B+(R-1)) := by rw [Nat.mul_add]
      _=s*(R*A) := by rw [hbR]
      _=s*R*A := by rw [Nat.mul_assoc]
  have hdiv : A ∣ s*(R-1) :=
    (Nat.dvd_add_iff_right (Nat.dvd_mul_left A t)).mpr
      (by rw [hsum]; exact Nat.dvd_mul_left A (s*R))
  obtain ⟨u,hu⟩ := hdiv
  have hu_pos : 0<u := by
    have hz : 0 < s*(R-1) := Nat.mul_pos hs (by omega)
    rw [hu] at hz
    by_contra! h
    have : u=0 := by omega
    simp [this] at hz
  have ht_u : t+u=s+A*u := by
    apply Nat.eq_of_mul_eq_mul_right (by omega : 0<A)
    calc
      (t+u)*A=t*A+u*A := by rw [Nat.add_mul]
      _=t*A+s*(R-1) := by rw [hu,Nat.mul_comm u A]
      _=s*R*A := hsum
      _=(s+A*u)*A := by rw [←hu,←hsR]
  have hAu : A*u=A+A*(u-1) := by
    calc
      A*u=A*((u-1)+1) := by rw [Nat.sub_add_cancel (by omega : 1≤u)]
      _=A+A*(u-1) := by rw [Nat.mul_add,Nat.mul_one,Nat.add_comm]
  have hu_mul : u-1 ≤ A*(u-1) := Nat.le_mul_of_pos_left _ (by omega)
  omega

/-- Applied to two different factorial-plus-one values. -/
theorem factorialRatioLower {n m s t : ℕ} (hn : 0<n) (hm : n<m)
    (hs : 0<s) (he : s*(m.factorial+1)=t*(n.factorial+1)) :
    n.factorial+1 ≤ t := by
  obtain ⟨R,hR⟩ := Nat.factorial_dvd_factorial (Nat.le_of_lt hm)
  have hl := (Nat.factorial_lt hn).mpr hm
  have hr : 2≤R := by
    by_contra! h
    have hz : R=0 ∨ R=1 := by omega
    rcases hz with h0 | h1
    · simp [hR,h0] at hl
    · simp [hR,h1] at hl
  have hb : m.factorial+1=R*((n.factorial+1)-1)+1 := by
    rw [hR]
    simp [Nat.mul_comm]
  exact ratioNumeratorLower (by have := Nat.factorial_pos n; omega) hr hs hb he

theorem signedFactorialNonzero {n m : ℕ} {s t : ℤ}
    (hn : 0<n) (hm : n<m) (hs : s≠0) (ht : t.natAbs<n.factorial+1) :
    s*((m.factorial+1 : ℕ):ℤ) - t*((n.factorial+1 : ℕ):ℤ) ≠ 0 := by
  intro hz
  have he : s*((m.factorial+1 : ℕ):ℤ) = t*((n.factorial+1 : ℕ):ℤ) := by omega
  have ha := congrArg Int.natAbs he
  simp only [Int.natAbs_mul, Int.natAbs_natCast] at ha
  have hpos : 0<s.natAbs := Int.natAbs_pos.mpr hs
  exact (Nat.not_le_of_lt ht) (factorialRatioLower hn hm hpos ha)

#print axioms ratioNumeratorLower
#print axioms factorialRatioLower
#print axioms signedFactorialNonzero
end RatioNonvanishing1073
