import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (s : ℕ) [NeZero s] (a : Fin s → ℕ) (ℓ : ℝ),
    (∀ i : Fin s, 0 < a i) → 0 ≤ ℓ →
    ((∃ x : Fin s → ℝ, ∀ i : Fin s,
      0 ≤ x i ∧ x i ≤ (a i : ℝ) ∧
        x i - x (i + Fin.ofNat s 1) ≤ (a i : ℝ) - ℓ) ↔
      (s : ℝ) * ℓ ≤ (∑ i : Fin s, (a i : ℝ)) ∧
      ∀ (i : Fin s) (k : ℕ), k < s →
        (k : ℝ) * ℓ ≤ (∑ r ∈ Finset.range (k + 1), (a (i - Fin.ofNat s r) : ℝ)))
