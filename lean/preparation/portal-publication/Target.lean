import Mathlib

/-- The greatest prime factor, with value zero when there is no prime factor. -/
def erdos683GreatestPrimeFactor (m : ℕ) : ℕ :=
  m.primeFactors.sup id

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ n k : ℕ, 0 < k → k ≤ n / 2 →
      min ((n - k + 1 : ℕ) : ℝ) (Real.exp (c * Real.sqrt (k : ℝ))) <
        (erdos683GreatestPrimeFactor (n.choose k) : ℝ)
