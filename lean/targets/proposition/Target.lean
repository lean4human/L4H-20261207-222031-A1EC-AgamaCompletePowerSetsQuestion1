import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Int.Defs
import Mathlib.Order.Interval.Finset.Nat

open scoped BigOperators

/-- The finite set of the first positive powers of the fixed integer base. -/
def agamaPowerSet (r : ℤ) (n : ℕ) : Finset ℤ :=
  (Finset.Icc 1 n).image (fun i => r ^ i)

/-- Agama, Complete Sets, arXiv:1802.05124v2, §5 Question 1 and Definition 3.1. -/
def wishpool_target_prop : Prop :=
  ∃ (r : ℤ) (n : ℕ), 0 < n ∧
    (∑ a ∈ agamaPowerSet r n, a) ∣ (∏ a ∈ agamaPowerSet r n, a)
