import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker MatrixOrder Matrix.Norms.L2Operator

/-- A Hilbert–Schmidt orthonormal basis of the real space of Hermitian matrices. -/
def CorrelationMinorNormFNFTarget.IsHermBasis {n m : ℕ}
    (a : Fin m → Matrix (Fin n) (Fin n) ℂ) : Prop :=
  (∀ i, (a i).IsHermitian) ∧ m = n ^ 2 ∧
    ∀ i j, (a i * a j).trace = if i = j then 1 else 0

/-- A finite convex combination of tensor products of local density matrices. -/
def CorrelationMinorNormFNFTarget.IsSeparable {X Y : Type*} [Fintype X] [Fintype Y]
    (ρ : Matrix (X × Y) (X × Y) ℂ) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ) (σ : Fin n → Matrix X X ℂ) (τ : Fin n → Matrix Y Y ℂ),
    (∀ t, 0 ≤ p t) ∧
      (∑ t, p t = 1) ∧
      (∀ t, ((σ t).PosSemidef ∧ (σ t).trace = 1) ∧ ((τ t).PosSemidef ∧ (τ t).trace = 1)) ∧
      ρ = ∑ t, (p t : ℂ) • (σ t ⊗ₖ τ t)

/-- Correlation coefficients in the two local bases. -/
def CorrelationMinorNormFNFTarget.corr {da db ma mb : ℕ}
    (ρ : Matrix (Fin da × Fin db) (Fin da × Fin db) ℂ)
    (a : Fin ma → Matrix (Fin da) (Fin da) ℂ)
    (b : Fin mb → Matrix (Fin db) (Fin db) ℂ) : Matrix (Fin ma) (Fin mb) ℝ :=
  fun i j => (ρ * (a i ⊗ₖ b j)).trace.re

/-- The order-h compound, using increasing row and column indices in each minor. -/
def CorrelationMinorNormFNFTarget.compound {m n : ℕ} (h : ℕ) (c : Matrix (Fin m) (Fin n) ℝ) :
    Matrix {r : Finset (Fin m) // r.card = h} {s : Finset (Fin n) // s.card = h} ℝ :=
  fun r s => (c.submatrix (r.val.orderEmbOfFin r.property)
    (s.val.orderEmbOfFin s.property)).det

/-- The Schatten infinity norm, i.e. the Euclidean operator norm of the compound. -/
noncomputable def CorrelationMinorNormFNFTarget.cmnInf {m n : ℕ}
    (h : ℕ) (c : Matrix (Fin m) (Fin n) ℝ) : ℝ := by
  classical
  exact ‖CorrelationMinorNormFNFTarget.compound h c‖

/-- The bound in equation (12) of arXiv:2005.12079v2. -/
noncomputable def CorrelationMinorNormFNFTarget.bound (da db h : ℕ) : ℝ :=
  1 / Real.sqrt ((max da db : ℝ) * (min da db : ℝ)) *
    (((max da db : ℝ) - 1) / ((max da db : ℝ) * ((h : ℝ) - 1)) *
      (((min da db : ℝ) - 1) / ((min da db : ℝ) * ((h : ℝ) - 1)))) ^
      (((h : ℝ) - 1) / 2)

/-- The conjecture following Theorem 3, with arbitrary separable states. -/
def wishpool_target_prop : Prop :=
  ∀ da db h : ℕ, 2 ≤ da → 2 ≤ db →
    max da db * min da db ≤ h ^ 2 → h ≤ (min da db) ^ 2 →
    ∀ (ρ : Matrix (Fin da × Fin db) (Fin da × Fin db) ℂ),
      CorrelationMinorNormFNFTarget.IsSeparable ρ →
    ∀ (a : Fin (da ^ 2) → Matrix (Fin da) (Fin da) ℂ)
      (b : Fin (db ^ 2) → Matrix (Fin db) (Fin db) ℂ),
      CorrelationMinorNormFNFTarget.IsHermBasis a →
      CorrelationMinorNormFNFTarget.IsHermBasis b →
      CorrelationMinorNormFNFTarget.cmnInf h (CorrelationMinorNormFNFTarget.corr ρ a b) ≤
        CorrelationMinorNormFNFTarget.bound da db h
