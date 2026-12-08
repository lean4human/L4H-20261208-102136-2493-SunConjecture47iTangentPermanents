import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.LinearAlgebra.Matrix.Permanent

/-- The normalized tangent permanent in Sun's equation (1.22). -/
noncomputable def sunTangentPermanent (n : ℕ) : ℝ :=
  1 / Real.sqrt n *
    (Matrix.of fun j k : Fin ((n - 1) / 2) =>
      Real.tan (Real.pi * (j.val + 1 : ℝ) * (k.val + 1 : ℝ) / n)).permanent

/-- Sun's Conjecture 4.7(i) for odd composite orders. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n → Odd n → ¬Nat.Prime n →
    ∃ T : ℤ, sunTangentPermanent n = (T : ℝ) ∧ (n : ℤ) ∣ T
