import Mathlib

open Polynomial
open scoped BigOperators

/-- OEIS A349272 uses the Fibonacci polynomials with initial values zero and one. -/
noncomputable def balaA349272Fib : ℕ → ℤ[X]
  | 0 => 0
  | 1 => 1
  | n + 2 => X * balaA349272Fib (n + 1) + balaA349272Fib n

noncomputable def balaA349272Numerator (m n : ℕ) : ℤ[X] :=
  ∏ k ∈ Finset.Icc 1 (2 * n + 1), balaA349272Fib (m * k)

noncomputable def balaA349272Denominator (m n : ℕ) : ℤ[X] :=
  ∑ k ∈ Finset.Icc 1 (2 * n + 1), balaA349272Fib (m * k)

/-- The quotient for each positive even step is an integer polynomial in the rational function field. -/
def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ), 2 ≤ m → Even m →
    balaA349272Denominator m n ≠ 0 ∧
      ∃ H : ℤ[X],
        algebraMap ℚ[X] (RatFunc ℚ) ((balaA349272Numerator m n).map (Int.castRingHom ℚ)) /
            algebraMap ℚ[X] (RatFunc ℚ) ((balaA349272Denominator m n).map (Int.castRingHom ℚ)) =
          algebraMap ℚ[X] (RatFunc ℚ) (H.map (Int.castRingHom ℚ))
