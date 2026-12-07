-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.CompleteSets.AgamaPowerSets

open D5.S3.Arith.CompleteSets.AgamaPowerSets

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨-2, 2, by decide, ?_⟩
  exact (complete_powerSet_iff (-2) 2 (by decide)).2
    (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)))
