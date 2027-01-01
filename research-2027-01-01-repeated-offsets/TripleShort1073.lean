import RepeatedOffsets1073
import Mathlib.Tactic.Tauto
namespace TripleShort1073
open HalfCenter1073 RepeatedOffsets1073

def factors : List ℕ := [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 7, 11, 11, 11, 19, 19, 23, 31, 31, 89, 199, 239, 239, 1423]
def candidates : List ℕ := [2,3,7,11,19,23,31,89,199,239,1423]

theorem shortCandidateDvd (q k h l : ℕ) [Fact q.Prime]
    (hh : h=2 ∨ h=4) (hl : l=2 ∨ l=4)
    (ha : (tailProd k h : ZMod q)=2^h ∨ (tailProd k h : ZMod q)=-(2^h))
    (hb : (tailProd (k+h) l : ZMod q)=2^l ∨ (tailProd (k+h) l : ZMod q)=-(2^l)) :
    q∣factors.prod := by
  rcases hh with rfl | rfl <;> rcases hl with rfl | rfl <;>
      rcases ha with ha | ha <;> rcases hb with hb | hb <;>
      simp only [tailProd, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] at ha hb
  · have hz : (4:ZMod q)=0 := by
      linear_combination (-(k:ZMod q) - 4)*ha+((k:ZMod q))*hb
    exact ((ZMod.natCast_eq_zero_iff 4 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (32:ZMod q)=0 := by
      linear_combination (2*(k:ZMod q) + 7)*ha+(1 - 2*(k:ZMod q))*hb
    exact ((ZMod.natCast_eq_zero_iff 32 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (32:ZMod q)=0 := by
      linear_combination (2*(k:ZMod q) + 9)*ha+(-2*(k:ZMod q) - 1)*hb
    exact ((ZMod.natCast_eq_zero_iff 32 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (28:ZMod q)=0 := by
      linear_combination ((k:ZMod q) + 4)*ha+(-(k:ZMod q))*hb
    exact ((ZMod.natCast_eq_zero_iff 28 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (3184:ZMod q)=0 := by
      linear_combination (108*(k:ZMod q)^3 + 1496*(k:ZMod q)^2 + 6877*(k:ZMod q) + 10612)*ha+(4 - 27*(k:ZMod q))*hb
    exact ((ZMod.natCast_eq_zero_iff 3184 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (1152:ZMod q)=0 := by
      linear_combination (24*(k:ZMod q)^3 + 332*(k:ZMod q)^2 + 1522*(k:ZMod q) + 2329)*ha+(1 - 6*(k:ZMod q))*hb
    exact ((ZMod.natCast_eq_zero_iff 1152 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (22768:ZMod q)=0 := by
      linear_combination (84*(k:ZMod q)^3 + 1240*(k:ZMod q)^2 + 6251*(k:ZMod q) + 11136)*ha+(-21*(k:ZMod q) - 16)*hb
    exact ((ZMod.natCast_eq_zero_iff 22768 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (46208:ZMod q)=0 := by
      linear_combination (168*(k:ZMod q)^3 + 2476*(k:ZMod q)^2 + 12446*(k:ZMod q) + 22017)*ha+(-42*(k:ZMod q) - 31)*hb
    exact ((ZMod.natCast_eq_zero_iff 46208 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (3184:ZMod q)=0 := by
      linear_combination (27*(k:ZMod q) + 166)*ha+(-108*(k:ZMod q)^3 - 448*(k:ZMod q)^2 - 589*(k:ZMod q) - 122)*hb
    exact ((ZMod.natCast_eq_zero_iff 3184 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (22768:ZMod q)=0 := by
      linear_combination (21*(k:ZMod q) + 110)*ha+(-84*(k:ZMod q)^3 - 272*(k:ZMod q)^2 - 443*(k:ZMod q) + 126)*hb
    exact ((ZMod.natCast_eq_zero_iff 22768 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (1152:ZMod q)=0 := by
      linear_combination (6*(k:ZMod q) + 37)*ha+(-24*(k:ZMod q)^3 - 100*(k:ZMod q)^2 - 130*(k:ZMod q) - 35)*hb
    exact ((ZMod.natCast_eq_zero_iff 1152 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (46208:ZMod q)=0 := by
      linear_combination (42*(k:ZMod q) + 221)*ha+(-168*(k:ZMod q)^3 - 548*(k:ZMod q)^2 - 878*(k:ZMod q) + 189)*hb
    exact ((ZMod.natCast_eq_zero_iff 46208 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (1048064:ZMod q)=0 := by
      linear_combination (300*(k:ZMod q)^3 + 6000*(k:ZMod q)^2 + 39961*(k:ZMod q) + 88932)*ha+(-300*(k:ZMod q)^3 - 1200*(k:ZMod q)^2 - 1561*(k:ZMod q) - 356)*hb
    exact ((ZMod.natCast_eq_zero_iff 1048064 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (1756584992:ZMod q)=0 := by
      linear_combination (432008*(k:ZMod q)^3 + 8618080*(k:ZMod q)^2 + 57168438*(k:ZMod q) + 126258359)*ha+(-432008*(k:ZMod q)^3 - 1705952*(k:ZMod q)^2 - 2224694*(k:ZMod q) - 490679)*hb
    exact ((ZMod.natCast_eq_zero_iff 1756584992 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (1756584992:ZMod q)=0 := by
      linear_combination (432008*(k:ZMod q)^3 + 8662240*(k:ZMod q)^2 + 57874998*(k:ZMod q) + 129314041)*ha+(-432008*(k:ZMod q)^3 - 1750112*(k:ZMod q)^2 - 2224694*(k:ZMod q) - 720121)*hb
    exact ((ZMod.natCast_eq_zero_iff 1756584992 q).mp (by exact_mod_cast hz)).trans (by decide)
  · have hz : (1362944:ZMod q)=0 := by
      linear_combination (300*(k:ZMod q)^3 + 6000*(k:ZMod q)^2 + 39929*(k:ZMod q) + 88548)*ha+(-300*(k:ZMod q)^3 - 1200*(k:ZMod q)^2 - 1529*(k:ZMod q) - 484)*hb
    exact ((ZMod.natCast_eq_zero_iff 1362944 q).mp (by exact_mod_cast hz)).trans (by decide)

theorem primeDvdList (q : ℕ) (hq : q.Prime) (L : List ℕ) (hd : q∣L.prod) :
    ∃ r∈L, q∣r := by
  induction L with
  | nil => exact False.elim (hq.not_dvd_one (by simpa using hd))
  | cons a L ih =>
      rw [List.prod_cons] at hd
      rcases hq.dvd_mul.mp hd with hd | hd
      · exact ⟨a,by simp,hd⟩
      · obtain ⟨r,hr,hrd⟩ := ih hd
        exact ⟨r,by simp [hr],hrd⟩

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem candidateMem (q : ℕ) [Fact q.Prime] (hd : q∣factors.prod) : q∈candidates := by
  have hp : q.Prime := Fact.out
  obtain ⟨r,hr,hrd⟩ := primeDvdList q hp factors hd
  have hm : r∈candidates := by
    simp [factors,candidates] at hr ⊢
    tauto
  have hrp : r.Prime := by
    simp [candidates] at hm
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  rwa [(Nat.prime_dvd_prime_iff_eq hp hrp).mp hrd]

/-- Search fixed candidate primes after the algebraic reduction. -/
def bad (q k h l : ℕ) : Prop :=
  0<k ∧ k+h+l<(q-1)/2 ∧ ((q-1)/2+k)%2=0 ∧
  (q:ℤ)∣norm k ∧ (q:ℤ)∣norm (k+h) ∧ (q:ℤ)∣norm (k+h+l)

instance (q k h l : ℕ) : Decidable (bad q k h l) := by
  unfold bad
  infer_instance

def check : Bool :=
  candidates.all fun q => (List.range ((q-1)/2)).all fun k =>
    [2,4].all fun h => [2,4].all fun l => !decide (bad q k h l)

theorem checkTrue : check=true := by native_decide

theorem signsFromDvd (q a h : ℕ) :
    ((q:ℤ)∣((tailProd a h:ℤ)-(2:ℤ)^h) ∨ (q:ℤ)∣((tailProd a h:ℤ)+(2:ℤ)^h)) →
    (tailProd a h:ZMod q)=2^h ∨ (tailProd a h:ZMod q)=-(2^h) := by
  rw [←ZMod.intCast_zmod_eq_zero_iff_dvd,←ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast
  exact Or.imp sub_eq_zero.mp eq_neg_of_add_eq_zero_left

/-- Global exclusion: three positive nonendpoint norm hits cannot have
both successive gaps in {2,4}. -/
theorem noTripleShort (q m k h l : ℕ) [Fact q.Prime]
    (hq : q=2*m+1) (hq2 : 2<q) (hk : 0<k) (hr : k+h+l<m)
    (hh : h=2 ∨ h=4) (hl : l=2 ∨ l=4) (he : Even (m+k))
    (n1 : (q:ℤ)∣norm k) (n2 : (q:ℤ)∣norm (k+h)) (n3 : (q:ℤ)∣norm (k+h+l)) : False := by
  have hhe : Even h := by rcases hh with rfl | rfl <;> decide
  have hle : Even l := by rcases hl with rfl | rfl <;> decide
  have he2 : Even (m+(k+h)) := by simpa [Nat.add_assoc] using he.add hhe
  have ha := signsFromDvd q k h ((repeatedNormIff q m k h hq2 he hhe n1).mp n2)
  have hb := signsFromDvd q (k+h) l ((repeatedNormIff q m (k+h) l hq2 he2 hle n2).mp n3)
  have hqmem := candidateMem q (shortCandidateDvd q k h l hh hl ha hb)
  have hm : (q-1)/2=m := by omega
  have hmod : (m+k)%2=0 := by obtain ⟨a,ha⟩ := he; omega
  have chk := (List.all_eq_true.mp checkTrue) q hqmem
  have hkmem : k∈List.range ((q-1)/2) := by rw [List.mem_range,hm]; omega
  have chk := (List.all_eq_true.mp chk) k hkmem
  have hhm : h∈([2,4]:List ℕ) := by simpa using hh
  have hlm : l∈([2,4]:List ℕ) := by simpa using hl
  have chk := (List.all_eq_true.mp chk) h hhm
  have chk := (List.all_eq_true.mp chk) l hlm
  have hb : bad q k h l := by
    unfold bad
    rw [hm]
    exact ⟨hk,hr,hmod,n1,n2,n3⟩
  simp [hb] at chk

#print axioms shortCandidateDvd
#print axioms checkTrue
#print axioms noTripleShort
end TripleShort1073
