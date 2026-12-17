import Mathlib

noncomputable def unitDistancePairs {d : ℕ} (points : Finset (EuclideanSpace ℝ (Fin d))) : ℕ := by
  classical
  exact ((points.powersetCard 2).filter fun pair =>
    ∃ x ∈ pair, ∃ y ∈ pair, dist x y = 1).card

noncomputable def maxUnitDistances (d n : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ points : Finset (EuclideanSpace ℝ (Fin d)),
    points.card = n ∧ unitDistancePairs points = k}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → maxUnitDistances 1 n = n - 1
