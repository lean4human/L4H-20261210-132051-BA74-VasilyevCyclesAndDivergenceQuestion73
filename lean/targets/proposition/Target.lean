import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Order.Filter.AtTopBot.Basic

open scoped Function

/- The definitions of P, U, D, and T follow the Apache-2.0 TrureTuring module
   D5.S1.Dynamics.Recurrence.VasilyevForceDivergenceRefutation. -/

/-- The positive integers inside the natural numbers. -/
def VasilyevQuestion73.P : Set ℕ := {x | 0 < x}

/-- The ceiling of three halves of the input, using natural division. -/
def VasilyevQuestion73.U (x : ℕ) : ℕ := (3 * x + 1) / 2

/-- The ceiling of half of the input, using natural division. -/
def VasilyevQuestion73.D (x : ℕ) : ℕ := (x + 1) / 2

/-- The map goes up at members of S and down elsewhere. -/
noncomputable def VasilyevQuestion73.T (S : Set ℕ) (x : ℕ) : ℕ := by
  classical
  exact if x ∈ S then VasilyevQuestion73.U x else VasilyevQuestion73.D x

/-- The proposition asked in Question 7.3 of arXiv:2611.20344v2. -/
def wishpool_target_prop : Prop :=
  ∃ S : Set ℕ, S ⊆ VasilyevQuestion73.P ∧
    (∃ x : ℕ, 0 < x ∧
      Filter.Tendsto (fun n : ℕ => (VasilyevQuestion73.T S)^[n] x)
        Filter.atTop Filter.atTop) ∧
    Set.Infinite (Function.periodicOrbit (VasilyevQuestion73.T S) ''
      {x : ℕ | 0 < x ∧ x ∈ Function.periodicPts (VasilyevQuestion73.T S)})
