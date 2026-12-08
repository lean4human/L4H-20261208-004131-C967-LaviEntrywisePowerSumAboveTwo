import Mathlib.Analysis.Convex.DoublyStochasticMatrix
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Matrix.Rank

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (n r : ℕ) (p : ℝ), 1 ≤ r → r ≤ n → 2 < p →
    let fiberSize (c : Fin n → Fin r) (b : Fin r) : ℕ :=
      (Finset.univ.filter (fun i => c i = b)).card
    let blockMatrix (c : Fin n → Fin r) : Matrix (Fin n) (Fin n) ℝ :=
      fun i j => if c j = c i then (fiberSize c (c i) : ℝ)⁻¹ else 0
    let M := (r : ℝ) - 1 + ((n : ℝ) - (r : ℝ) + 1) ^ (2 - p)
    (∀ A : Matrix (Fin n) (Fin n) ℝ,
      A ∈ doublyStochastic ℝ (Fin n) → A.rank ≤ r → (∑ i, ∑ j, A i j ^ p) ≤ M) ∧
    (∃ (c : Fin n → Fin r) (large : Fin r),
      fiberSize c large = n - r + 1 ∧
      (∀ b : Fin r, b ≠ large → fiberSize c b = 1) ∧
      blockMatrix c ∈ doublyStochastic ℝ (Fin n) ∧
      (blockMatrix c).rank ≤ r ∧
      (∑ i, ∑ j, blockMatrix c i j ^ p) = M)
