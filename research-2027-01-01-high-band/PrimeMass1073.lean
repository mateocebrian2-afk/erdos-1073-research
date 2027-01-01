import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset

open scoped BigOperators
open Finset

namespace PrimeMass1073

theorem distinctPrimeProductDvd (S : Finset ℕ) (M : ℕ)
    (hp : ∀ p ∈ S, p.Prime) (hd : ∀ p ∈ S, p ∣ M) :
    (∏ p ∈ S,p) ∣ M := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert p S hnot ih =>
    have hpp := hp p (Finset.mem_insert_self _ _)
    have hdp := hd p (Finset.mem_insert_self _ _)
    have hps : ∀ q ∈ S, q.Prime := fun q hq => hp q (Finset.mem_insert_of_mem hq)
    have hds : ∀ q ∈ S, q ∣ M := fun q hq => hd q (Finset.mem_insert_of_mem hq)
    have hcop : Nat.Coprime p (∏ q ∈ S,q) := Nat.coprime_prod_right_iff.mpr (by
      intro q hq
      exact (Nat.coprime_primes hpp (hps q hq)).mpr (by
        intro he
        exact hnot (he ▸ hq)))
    rw [Finset.prod_insert hnot]
    exact hcop.mul_dvd_of_dvd_of_dvd hdp (ih hps hds)

/-- The integer form of the logarithmic prime-divisor mass bound, for
a nonzero integer magnitude M and distinct primes each at least L. -/
theorem primeDivisorPowerBound (S : Finset ℕ) (L M : ℕ) (hM : 0<M)
    (hp : ∀ p ∈ S, p.Prime) (hL : ∀ p ∈ S, L≤p)
    (hd : ∀ p ∈ S, p ∣ M) : L^S.card ≤ M := by
  calc
    L^S.card=∏ _p ∈ S,L := by simp
    _≤∏ p ∈ S,p := Finset.prod_le_prod' hL
    _≤M := Nat.le_of_dvd hM (distinctPrimeProductDvd S M hp hd)

#print axioms distinctPrimeProductDvd
#print axioms primeDivisorPowerBound
end PrimeMass1073
