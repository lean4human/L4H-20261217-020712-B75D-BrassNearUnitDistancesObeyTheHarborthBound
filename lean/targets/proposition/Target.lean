import Mathlib

def wishpool_target_prop : Prop :=
  ∃ ε : ℝ, 0 < ε ∧
    ∀ (n : ℕ) (points : Fin n → EuclideanSpace ℝ (Fin 2)),
      2 ≤ n →
      (∀ i j : Fin n, i ≠ j → 1 ≤ dist (points i) (points j)) →
      (∃ i j : Fin n, i ≠ j ∧ dist (points i) (points j) = 1) →
      let isNearPair : Fin n × Fin n → Prop := fun pair =>
        pair.1 ≠ pair.2 ∧ dist (points pair.1) (points pair.2) < 1 + ε
      letI : DecidablePred isNearPair := fun pair => Classical.propDecidable (isNearPair pair)
      ((Finset.univ.filter isNearPair).card : ℤ) ≤
        2 * Int.floor (3 * (n : ℝ) - Real.sqrt (12 * (n : ℝ) - 3))
