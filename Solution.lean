module

public import Transfer367
public import Bridge367

/-!
# Erdős Problem 367, part (i)

The proof transfers the powerful-part estimate for a consecutive product from
Erdős Problem 935(i), raises it to integer powers, and then constructs the
vanishing exponent required by the statement.
-/

@[expose] public section

open Filter Asymptotics

namespace Erdos367

theorem integer_bound : OMA.R_Erdos367_erdos_367_parts_i_R2.H2 :=
  power_bound Erdos935.erdos_935.parts.i

theorem erdos_367.parts.i : ∀ k : ℕ, 1 ≤ k →
    ∃ e : ℕ → ℝ, e =o[atTop] (1 : ℕ → ℝ) ∧
      ∀ᶠ n in atTop, ((∏ m ∈ Finset.Ico n (n + k), B 2 m : ℕ) : ℝ) ≤
        (n : ℝ) ^ (2 + e n) :=
  OMA.bridge367 integer_bound

end Erdos367
