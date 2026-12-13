import Mathlib

def wishpool_target_prop : Prop := (
∀ c : ℝ, (1 / 2 : ℝ) < c →
  ∃ N : ℕ, ∀ p : ℕ, N ≤ p → Nat.Prime p →
    ∀ u : ℕ, ∃ a b : ℕ,
      u < a ∧ (a : ℝ) < (u : ℝ) + Real.rpow (p : ℝ) c ∧
      u < b ∧ (b : ℝ) < (u : ℝ) + Real.rpow (p : ℝ) c ∧
      Nat.ModEq p (a * b) 1
)
