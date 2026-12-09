import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

open scoped BigOperators ComplexOrder MatrixOrder

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- Real powers of positive definite matrices by spectral functional calculus. -/
noncomputable def HiaiProblem320.matrixPower (A : Matrix n n ℂ) (p : ℝ) : Matrix n n ℂ :=
  cfc (fun t : ℝ => t ^ p) A

/-- The weighted geometric mean in Hiai's equation (2.1). -/
noncomputable def HiaiProblem320.weightedGeometricMean
    (A B : Matrix n n ℂ) (α : ℝ) : Matrix n n ℂ :=
  HiaiProblem320.matrixPower A (1 / 2) *
    HiaiProblem320.matrixPower
      (HiaiProblem320.matrixPower A (-1 / 2) * B * HiaiProblem320.matrixPower A (-1 / 2)) α *
    HiaiProblem320.matrixPower A (1 / 2)

/-- The weighted spectral geometric mean in equation (2.3). -/
noncomputable def HiaiProblem320.spectralGeometricMean
    (A B : Matrix n n ℂ) (α : ℝ) : Matrix n n ℂ :=
  let L := HiaiProblem320.weightedGeometricMean A⁻¹ B (1 / 2)
  HiaiProblem320.matrixPower L α * A * HiaiProblem320.matrixPower L α

/-- The quasi-extension in equation (2.4). -/
noncomputable def HiaiProblem320.SG (α p : ℝ) (A B : Matrix n n ℂ) : Matrix n n ℂ :=
  HiaiProblem320.matrixPower
    (HiaiProblem320.spectralGeometricMean
      (HiaiProblem320.matrixPower A p) (HiaiProblem320.matrixPower B p) α) (1 / p)

/-- The Log-Euclidean mean on positive definite matrices in §2(vii). -/
noncomputable def HiaiProblem320.LE (α : ℝ) (A B : Matrix n n ℂ) : Matrix n n ℂ :=
  cfc Real.exp ((1 - α) • cfc Real.log A + α • cfc Real.log B)

/-- For positive spectra, the subset-product inequalities are equivalent to the
inequalities for the products of the largest eigenvalues of each cardinality. -/
def HiaiProblem320.LogMajorized {m : ℕ} (X Y : Matrix (Fin m) (Fin m) ℂ)
    (hX : X.IsHermitian) (hY : Y.IsHermitian) : Prop :=
  (∀ s : Finset (Fin m), ∃ t : Finset (Fin m), t.card = s.card ∧
    ∏ i ∈ s, hX.eigenvalues i ≤ ∏ i ∈ t, hY.eigenvalues i) ∧ X.det = Y.det

/-- Problem 3.20 on positive definite inputs, the equivalent formulation by
Proposition 2.1(2). The dimension-zero instance consists of empty products. -/
def wishpool_target_prop : Prop :=
  ∀ (α p : ℝ) (m : ℕ) (A B : Matrix (Fin m) (Fin m) ℂ),
    1 < α → 0 < p → A.PosDef → B.PosDef →
    ∀ (hX : (HiaiProblem320.SG α p A B).IsHermitian)
      (hY : (HiaiProblem320.LE α A B).IsHermitian),
      HiaiProblem320.LogMajorized (HiaiProblem320.SG α p A B) (HiaiProblem320.LE α A B) hX hY
