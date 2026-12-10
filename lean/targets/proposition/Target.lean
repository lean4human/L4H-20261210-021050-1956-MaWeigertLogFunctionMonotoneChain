import Mathlib

open Polynomial Set

noncomputable def MaWeigertLogFunctions.logFunction (p : Polynomial ℝ) (x : ℝ) : ℝ :=
  p.eval (Real.log x) / x

def MaWeigertLogFunctions.derivativeRegion (n k : ℕ) : Set (Polynomial ℝ) :=
  {p | p.natDegree ≤ n ∧ ∀ x : ℝ, 0 < x →
    0 ≤ (-1 : ℝ) ^ k * iteratedDeriv k (MaWeigertLogFunctions.logFunction p) x}

def MaWeigertLogFunctions.completelyMonotone (f : ℝ → ℝ) : Prop :=
  ∀ k : ℕ, ∀ x : ℝ, 0 < x → 0 ≤ (-1 : ℝ) ^ k * iteratedDeriv k f x

/-- Ma–Weigert Conjecture 4.6, arXiv:2505.04225v2, p. 16. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∀ k : ℕ, 1 ≤ k →
      MaWeigertLogFunctions.derivativeRegion n (k + 1) ⊆
        MaWeigertLogFunctions.derivativeRegion n k) ∧
    ∀ p : Polynomial ℝ, p.natDegree ≤ n →
      ((∀ k : ℕ, 1 ≤ k → p ∈ MaWeigertLogFunctions.derivativeRegion n k) ↔
        MaWeigertLogFunctions.completelyMonotone (MaWeigertLogFunctions.logFunction p))
