import Mathlib

open EuclideanGeometry

open Classical in
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ∀ X : Finset (EuclideanSpace ℝ (Fin 2)), X.card = n →
        (∀ x ∈ X, ∀ r : ℝ, 0 < r →
          (Metric.sphere x r ∩ (X : Set _)).ncard ≤ 2) →
        (∀ a ∈ X, ∀ b ∈ X, ∀ d ∈ X,
          a ≠ b → b ≠ d → a ≠ d → ¬ Collinear ℝ ({a, b, d} : Set _)) →
        (∀ T : Set (EuclideanSpace ℝ (Fin 2)), T ⊆ (X : Set _) →
          T.ncard = 4 → ¬ Cospherical T) →
        let distances := X.offDiag.image (fun pair => dist pair.1 pair.2)
        (1 + c) * (n : ℝ) / 2 ≤ (distances.card : ℝ)
