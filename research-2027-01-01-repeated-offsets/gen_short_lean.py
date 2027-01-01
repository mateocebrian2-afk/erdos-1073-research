import sympy as s
from pathlib import Path
x=s.Symbol('x')
factors=[2]*10+[3]*2+[7]+[11]*3+[19]*2+[23]+[31]*2+[89,199]+[239]*2+[1423]
out="""import RepeatedOffsets1073
import Mathlib.Tactic
namespace TripleShort1073
open HalfCenter1073 RepeatedOffsets1073

def factors : List ℕ := """+str(factors)+"""
def candidates : List ℕ := [2,3,7,11,19,23,31,89,199,239,1423]

theorem shortCandidateDvd (q k h l : ℕ) [Fact q.Prime]
    (hh : h=2 ∨ h=4) (hl : l=2 ∨ l=4)
    (ha : (tailProd k h : ZMod q)=2^h ∨ (tailProd k h : ZMod q)=-(2^h))
    (hb : (tailProd (k+h) l : ZMod q)=2^l ∨ (tailProd (k+h) l : ZMod q)=-(2^l)) :
    q∣factors.prod := by
  rcases hh with rfl | rfl <;> rcases hl with rfl | rfl <;>
      rcases ha with ha | ha <;> rcases hb with hb | hb <;>
      simp only [tailProd, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] at ha hb
"""
def form(poly):
    expr=str(poly.as_expr()).replace('**','^').replace('x','(k:ZMod q)')
    return '('+expr+')'
for h in (2,4):
 for l in (2,4):
  for u in (1,-1):
   for v in (1,-1):
    f=s.Poly(s.prod(2*x+2*j-1 for j in range(1,h+1))-u*2**h,x)
    g=s.Poly(s.prod(2*(x+h)+2*j-1 for j in range(1,l+1))-v*2**l,x)
    a,b,c=s.gcdex(f,g)
    d=s.ilcm(*[z.q for z in a.all_coeffs()+b.all_coeffs()])
    a=a*d;b=b*d
    assert (a*f+b*g).as_expr()==d
    out+=f"""  · have hz : ({d}:ZMod q)=0 := by
      linear_combination {form(a)}*ha+{form(b)}*hb
    exact ((ZMod.natCast_eq_zero_iff {d} q).mp (by exact_mod_cast hz)).trans (by decide)
"""
out+="""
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
    rcases hm with """+" | ".join(["rfl"]*11)+""" <;> decide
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
"""
out=out.replace("import Mathlib.Tactic\n","import Mathlib.Tactic.Tauto\n")
Path(__file__).with_name('TripleShort1073.lean').write_text(out)
