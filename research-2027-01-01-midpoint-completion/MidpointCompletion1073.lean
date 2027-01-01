import ReflectedCollisions1073
import Mathlib.Data.Finset.Card

namespace MidpointCompletion1073
open HalfCenter1073 ReflectedCollisions1073

def reflectedIndex (p a : ℕ) := p-1-a
def midpointPrime (p a : ℕ) := 2*reflectedIndex p a+1

/-- The second factor comes from a midpoint sign, not a second
arbitrary factorial incidence. Mordell's external theorem is one
way to certify the sign; this Lean implication assumes/uses it
only in the explicit form of factorial divisibility. -/
theorem midpointCompletion (p a : ℕ) (hp : p.Prime)
    (ha : Odd a) (hap : a<p)
    (hq : (midpointPrime p a).Prime) (hpq : p<midpointPrime p a)
    (hpa : p∣a.factorial+1)
    (hs : midpointPrime p a∣(reflectedIndex p a).factorial+1) :
    p*midpointPrime p a∣(reflectedIndex p a).factorial+1 := by
  letI : Fact p.Prime := ⟨hp⟩
  have hr := reflectOdd p a (reflectedIndex p a) ha (by unfold reflectedIndex; omega) hpa
  exact ((Nat.coprime_primes hp hq).mpr (Nat.ne_of_lt hpq)).mul_dvd_of_dvd_of_dvd hr hs

theorem midpointInjective {p a r b : ℕ}
    (hp : p.Prime) (hq : (midpointPrime p a).Prime)
    (hr : r.Prime) (hs : (midpointPrime r b).Prime)
    (hap : a<p) (hbr : b<r)
    (hpq : p<midpointPrime p a) (hrs : r<midpointPrime r b)
    (he : p*midpointPrime p a=r*midpointPrime r b) :
    p=r ∧ a=b := by
  obtain ⟨hpr,hqs⟩ := orderedProducts hp hq hr hs hpq hrs he
  subst r
  unfold midpointPrime reflectedIndex at hqs
  exact ⟨rfl,by omega⟩

/-- Distinct (p,a) inputs give distinct composite divisors below 8Q²+1
for p<=2Q. No assumption on average class number signs. -/
theorem midpointCount (E : Finset (ℕ × ℕ)) (H Q : ℕ)
    (hE : ∀ e∈E, e.1.Prime ∧ Odd e.2 ∧ e.2<e.1 ∧ e.2≤H ∧
        e.1≤2*Q ∧ (midpointPrime e.1 e.2).Prime ∧
        e.1<midpointPrime e.1 e.2 ∧ e.1∣e.2.factorial+1 ∧
        midpointPrime e.1 e.2∣(reflectedIndex e.1 e.2).factorial+1) :
    ∃ T : Finset ℕ, T.card=E.card ∧
      ∀ d∈T, 1<d ∧ ¬d.Prime ∧ d<8*Q^2+1 ∧
        ∃ m : ℕ, d∣m.factorial+1 := by
  let f := fun e : ℕ × ℕ => e.1*midpointPrime e.1 e.2
  have hf : Set.InjOn f (↑E : Set (ℕ × ℕ)) := by
    intro x hx y hy he
    obtain ⟨hp,_,ha,_,_,hq,hpq,_,_⟩ := hE x hx
    obtain ⟨hr,_,hb,_,_,hs,hrs,_,_⟩ := hE y hy
    exact Prod.ext (midpointInjective hp hq hr hs ha hb hpq hrs he).1
      (midpointInjective hp hq hr hs ha hb hpq hrs he).2
  refine ⟨E.image f,Finset.card_image_of_injOn hf,?_⟩
  intro d hd
  obtain ⟨e,he,rfl⟩ := Finset.mem_image.mp hd
  obtain ⟨hp,ha,hap,_,hpQ,hq,hpq,hpa,hs⟩ := hE e he
  have hproper : e.1<e.1*midpointPrime e.1 e.2 := by
    have h := Nat.mul_le_mul_left e.1 hq.two_le
    have hp0 := hp.pos
    omega
  have hdvd : e.1∣e.1*midpointPrime e.1 e.2 := dvd_mul_right _ _
  have hqQ : midpointPrime e.1 e.2≤4*Q := by
    unfold midpointPrime reflectedIndex
    omega
  have hbound := Nat.mul_le_mul hpQ hqQ
  have hsq : (2*Q)*(4*Q)=8*Q^2 := by ring
  change 1<e.1*midpointPrime e.1 e.2 ∧ ¬(e.1*midpointPrime e.1 e.2).Prime ∧
    e.1*midpointPrime e.1 e.2<8*Q^2+1 ∧ _
  refine ⟨by have hp2 := hp.two_le; omega,?_,by omega,?_⟩
  · intro hdP
    exact (Nat.ne_of_lt hproper) ((Nat.prime_dvd_prime_iff_eq hp hdP).mp hdvd)
  · exact ⟨reflectedIndex e.1 e.2,midpointCompletion e.1 e.2 hp ha hap hq hpq hpa hs⟩

#print axioms midpointCompletion
#print axioms midpointInjective
#print axioms midpointCount
end MidpointCompletion1073
