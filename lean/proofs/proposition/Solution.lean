-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.ArithSums.BalaEvenStepFibonacciPolynomialIntegrality

open D5.S3.Arith.Primes.FibonacciRecurrencePolynomialCoefficients
  (fibonacciRecurrencePolynomial)
open D5.S3.ArithSums.BalaEvenStepFibonacciPolynomialIntegrality
  (claim numerator denominator result)

private theorem balaA349272Fib_eq (j : ℕ) :
    balaA349272Fib j = fibonacciRecurrencePolynomial j := by
  induction j using Nat.twoStepInduction with
  | zero => simp only [balaA349272Fib, fibonacciRecurrencePolynomial]
  | one => simp only [balaA349272Fib, fibonacciRecurrencePolynomial]
  | more n previous next =>
      simp only [balaA349272Fib, fibonacciRecurrencePolynomial, previous, next]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, balaA349272Numerator, balaA349272Denominator,
    balaA349272Fib_eq, claim, numerator, denominator] using result
