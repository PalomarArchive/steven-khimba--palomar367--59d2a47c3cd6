module

public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# Erdős Problem 367, part (i)

For a positive integer `m`, `B 2 m` retains the full prime powers in `m`
whose exponents are at least two.  For every fixed positive block length `k`,
the product of these powerful parts over `n, ..., n + k - 1` is at most
`n^(2 + o(1))`.
-/

@[expose] public section

open Filter Asymptotics

namespace Erdos367

noncomputable def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i,
    i ^ n.factorization i

theorem erdos_367.parts.i : ∀ k : ℕ, 1 ≤ k →
    ∃ e : ℕ → ℝ, e =o[atTop] (1 : ℕ → ℝ) ∧
      ∀ᶠ n in atTop, ((∏ m ∈ Finset.Ico n (n + k), B 2 m : ℕ) : ℝ) ≤
        (n : ℝ) ^ (2 + e n) := by
  sorry

end Erdos367
