import HalfCenter1073
import Mathlib.Data.Finset.Card

namespace OddReflectionLower1073
open HalfCenter1073

/-- Count actual composite factorial values, without assuming that odd
factorials plus one are usually composite. -/
def oddWitness (h : ℕ) : ℕ :=
  if (h.factorial+1).Prime then h.factorial-h else h

theorem factorialSubStrict {a b : ℕ} (ha : 3≤a) (hab : a<b) :
    a.factorial-a < b.factorial-b := by
  have hb : 2≤b-1 := by omega
  have h2 : 2≤(b-1).factorial := by
    exact (by decide : 2≤(2:ℕ).factorial).trans (Nat.factorial_le hb)
  have hfact : b.factorial=b*(b-1).factorial := by
    conv_lhs => rw [show b=b-1+1 by omega, Nat.factorial_succ]
    rw [show b-1+1=b by omega]
  have hlow : 2*b≤b.factorial := by
    rw [hfact]; simpa [Nat.mul_comm] using Nat.mul_le_mul_left b h2
  have hm : 2*a.factorial≤b.factorial := by
    calc
      _ ≤ (a+1)*a.factorial := Nat.mul_le_mul_right _ (by omega)
      _ = (a+1).factorial := (Nat.factorial_succ a).symm
      _ ≤ b.factorial := Nat.factorial_le (by omega)
  have hapos : 0<a := by omega
  omega

/-- In the prime case the reflected index is odd, above K, and
its factorial plus one is composite by the prime proper divisor h!+1. -/
theorem oddWitnessGood (K h : ℕ) (hh : 3≤h) (ho : Odd h)
    (hle : h≤K) (hlarge : K<h.factorial-h) :
    Odd (oddWitness h) ∧ 2≤oddWitness h ∧ oddWitness h≤K.factorial ∧
       ¬( (oddWitness h).factorial+1).Prime := by
  unfold oddWitness
  split_ifs with hp
  · let q := h.factorial+1
    let m := h.factorial-h
    letI : Fact q.Prime := ⟨hp⟩
    have hm : 0<m := by dsimp [m]; omega
    have hsum : m+h=q-1 := by dsimp [m,q]; omega
    have hd2 : 2∣h.factorial := Nat.dvd_factorial (by decide) (by omega)
    have hmo : Odd m := by
      obtain ⟨a,ha⟩ := ho
      obtain ⟨b,hb⟩ := hd2
      refine ⟨m/2,?_⟩
      dsimp [m] at *
      omega
    have hpow : (-1:ZMod q)^(h+1)=1 := by
      obtain ⟨a,ha⟩ := ho
      rw [ha,show 2*a+1+1=2*(a+1) by omega,pow_mul]
      norm_num
    have hpdiv : q∣h.factorial+1 := dvd_rfl
    have hhit := (natHitIff q h).mp hpdiv
    have H := reflectedProduct q h m hsum
    rw [hhit,hpow,mul_neg_one] at H
    have hmh : (m.factorial:ZMod q)= -1 := by
      linear_combination -H
    have hmdiv := (natHitIff q m).mpr hmh
    have hlt : q<m.factorial+1 := by
      dsimp [q,m]
      have h := Nat.factorial_lt_of_lt (by omega : 0<h) (by omega : h<h.factorial-h)
      omega
    refine ⟨hmo,by omega,?_,?_⟩
    · exact (Nat.sub_le _ _).trans (Nat.factorial_le hle)
    · intro hmprime
      exact (Nat.ne_of_lt hlt) ((Nat.prime_dvd_prime_iff_eq hp hmprime).mp hmdiv)
  · exact ⟨ho,by omega,hle.trans (Nat.self_le_factorial K),hp⟩

theorem oddWitnessInjective (K a b : ℕ)
    (ha : 3≤a) (hb : 3≤b) (haK : a≤K) (hbK : b≤K)
    (hla : K<a.factorial-a) (hlb : K<b.factorial-b)
    (he : oddWitness a=oddWitness b) : a=b := by
  unfold oddWitness at he
  split_ifs at he with hpa hpb
  · rcases lt_trichotomy a b with h | h | h
    · exact False.elim ((Nat.ne_of_lt (factorialSubStrict ha h)) he)
    · exact h
    · exact False.elim ((Nat.ne_of_lt (factorialSubStrict hb h)) he.symm)
  · omega
  · omega
  · exact he

def values (n : ℕ) : ℕ := n.factorial+1
theorem valuesStrict {a b : ℕ} (ha : 0<a) (hab : a<b) : values a<values b := by
  unfold values
  have h := Nat.factorial_lt_of_lt ha hab
  omega

theorem wilsonComposite (p : ℕ) (hp : p.Prime) (hp5 : 5≤p) :
    Even (p-1) ∧ 2≤p-1 ∧ ¬(values (p-1)).Prime := by
  letI : Fact p.Prime := ⟨hp⟩
  have hw := (natHitIff p (p-1)).mpr (ZMod.wilsons_lemma p)
  have hv : p<values (p-1) := by
    have h := Nat.self_le_factorial (p-2)
    have hh : (p-1).factorial = (p-1)*(p-2).factorial := by
      conv_lhs => rw [show p-1=p-2+1 by omega, Nat.factorial_succ]
      rw [show p-2+1=p-1 by omega]
    unfold values
    rw [hh]
    have htwo : 2≤(p-2).factorial := by omega
    have hm := Nat.mul_le_mul_left (p-1) htwo
    rw [Nat.mul_comm (p-1) 2] at hm
    omega
  have po := hp.odd_of_ne_two (by omega)
  have he : Even (p-1) := by
    obtain ⟨a,ha⟩ := po
    exact ⟨a,by omega⟩
  refine ⟨he,by omega,?_⟩
  intro hvp
  exact (Nat.ne_of_lt hv) ((Nat.prime_dvd_prime_iff_eq hp hvp).mp hw)

/-- Exact finite lower bound: any set of odd inputs whose reflected
prime-case witness leaves the input range supplies one new composite
per input, disjoint from all ordinary Wilson values. -/
theorem lowerFinite (K N : ℕ) (S W : Finset ℕ)
    (hKN : K.factorial≤N)
    (hs : ∀ h∈S, 3≤h ∧ Odd h ∧ h≤K ∧ K<h.factorial-h)
    (hw : ∀ p∈W, p.Prime ∧ 5≤p ∧ p-1≤N) :
    ∃ T : Finset ℕ, T.card=S.card+W.card ∧
      ∀ d∈T, 1<d ∧ ¬d.Prime ∧ d<N.factorial+2 ∧
        ∃ n : ℕ, 1≤n ∧ d∣n.factorial+1 := by
  let O := S.image (fun h => values (oddWitness h))
  let V := W.image (fun p => values (p-1))
  have ho : O.card=S.card := by
    apply Finset.card_image_of_injOn
    intro a ha b hb he
    obtain ⟨haa,hao,haK,hal⟩ := hs a ha
    obtain ⟨hbb,hbo,hbK,hbl⟩ := hs b hb
    have ga := oddWitnessGood K a haa hao haK hal
    have gb := oddWitnessGood K b hbb hbo hbK hbl
    apply oddWitnessInjective K a b haa hbb haK hbK hal hbl
    rcases lt_trichotomy (oddWitness a) (oddWitness b) with h | h | h
    · exact False.elim ((Nat.ne_of_lt (valuesStrict (by omega) h)) he)
    · exact h
    · exact False.elim ((Nat.ne_of_lt (valuesStrict (by omega) h)) he.symm)
  have hv : V.card=W.card := by
    apply Finset.card_image_of_injOn
    intro a ha b hb he
    obtain ⟨_,ha5,_⟩ := hw a ha
    obtain ⟨_,hb5,_⟩ := hw b hb
    rcases lt_trichotomy a b with h | h | h
    · exact False.elim ((Nat.ne_of_lt (valuesStrict (by omega : 0<a-1) (by omega : a-1<b-1))) he)
    · exact h
    · exact False.elim ((Nat.ne_of_lt (valuesStrict (by omega : 0<b-1) (by omega : b-1<a-1))) he.symm)
  have hd : Disjoint O V := by
    rw [Finset.disjoint_left]
    intro d hod hvd
    obtain ⟨h,hh,hd₁⟩ := Finset.mem_image.mp hod
    obtain ⟨p,hp,hd₂⟩ := Finset.mem_image.mp hvd
    obtain ⟨h3,ho',hK,hl⟩ := hs h hh
    obtain ⟨hp',hp5,_⟩ := hw p hp
    have gh := oddWitnessGood K h h3 ho' hK hl
    have gp := wilsonComposite p hp' hp5
    have he : oddWitness h=p-1 := by
      rcases lt_trichotomy (oddWitness h) (p-1) with h | h | h
      · exact False.elim ((Nat.ne_of_lt (valuesStrict (by omega) h)) (hd₁.trans hd₂.symm))
      · exact h
      · exact False.elim ((Nat.ne_of_lt (valuesStrict (by omega) h)) (hd₂.trans hd₁.symm))
    obtain ⟨a,ha⟩ := gp.1
    obtain ⟨b,hb⟩ := gh.1
    omega
  refine ⟨O∪V,by rw [Finset.card_union_of_disjoint hd,ho,hv],?_⟩
  intro d hmem
  rcases Finset.mem_union.mp hmem with hmem | hmem
  · obtain ⟨h,hh,rfl⟩ := Finset.mem_image.mp hmem
    obtain ⟨h3,ho',hK,hl⟩ := hs h hh
    obtain ⟨_,hn,hnK,hcomp⟩ := oddWitnessGood K h h3 ho' hK hl
    have hbound := Nat.factorial_le (hnK.trans hKN)
    have hpos := Nat.factorial_pos (oddWitness h)
    exact ⟨by unfold values;omega,hcomp,by unfold values;omega,oddWitness h,by omega,dvd_rfl⟩
  · obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hmem
    obtain ⟨hp',hp5,hpN⟩ := hw p hp
    obtain ⟨_,hn,hcomp⟩ := wilsonComposite p hp' hp5
    have hbound := Nat.factorial_le hpN
    have hpos := Nat.factorial_pos (p-1)
    exact ⟨by unfold values;omega,hcomp,by unfold values;omega,p-1,by omega,dvd_rfl⟩

#print axioms oddWitnessGood
#print axioms oddWitnessInjective
#print axioms lowerFinite
end OddReflectionLower1073
