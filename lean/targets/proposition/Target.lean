import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

/-- The real adjacency matrix of the path on `n` vertices. -/
def BouthatChavezShengPath.adj (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of (fun i j => if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then 1 else 0)

theorem BouthatChavezShengPath.adjHermitian (n : ℕ) :
    (BouthatChavezShengPath.adj n).IsHermitian := by
  classical
  simpa only [BouthatChavezShengPath.adj, SimpleGraph.adjMatrix, SimpleGraph.pathGraph_adj] using
    (SimpleGraph.pathGraph n).isHermitian_adjMatrix ℝ

/-- The CHS polynomial of degree `d` evaluated on the path's adjacency eigenvalues. -/
noncomputable def BouthatChavezShengPath.chs (n d : ℕ) : ℝ :=
  MvPolynomial.eval (BouthatChavezShengPath.adjHermitian n).eigenvalues
    (MvPolynomial.hsymm (Fin n) ℝ d)

/-- The final single-term formula in Remark 4.3, including `d / 2 = n + 1`. -/
def wishpool_target_prop : Prop :=
  ∀ n d : ℕ, 1 ≤ n → 2 ≤ d → Even d → d / 2 ≤ n + 1 →
    BouthatChavezShengPath.chs n d =
      ((n : ℝ) ^ 2 + n - d) / ((n + d) * (n + d + 1)) *
        (Nat.choose (n + d + 1) (d / 2) : ℝ)
