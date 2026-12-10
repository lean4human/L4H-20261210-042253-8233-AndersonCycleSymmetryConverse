import Mathlib

open Matrix

def LindbladGuerreroAnderson.nonvanishingEigenvectors {L : ℕ}
    (H : Matrix (Fin L) (Fin L) ℂ) : Prop :=
  ∀ (μ : ℂ) (z : Fin L → ℂ), z ≠ 0 → H *ᵥ z = μ • z → ∀ j, z j ≠ 0

def LindbladGuerreroAnderson.bad {L : ℕ} (v : Fin L → ℝ) : Prop :=
  ∀ t : ℝ, ¬ ((∀ μ : ℂ,
      ((SimpleGraph.cycleGraph L).lapMatrix ℂ +
        (t : ℂ) • Matrix.diagonal (fun j => (v j : ℂ))).charpoly.IsRoot μ →
      ((SimpleGraph.cycleGraph L).lapMatrix ℂ +
        (t : ℂ) • Matrix.diagonal (fun j => (v j : ℂ))).charpoly.rootMultiplicity μ = 1) ∧
    LindbladGuerreroAnderson.nonvanishingEigenvectors ((SimpleGraph.cycleGraph L).lapMatrix ℂ +
      (t : ℂ) • Matrix.diagonal (fun j => (v j : ℂ))))

def LindbladGuerreroAnderson.sharedSymmetry {L : ℕ} (v : Fin L → ℝ) : Prop :=
  ∃ O : Matrix (Fin L) (Fin L) ℝ, O ∈ Matrix.orthogonalGroup (Fin L) ℝ ∧
    O ≠ 1 ∧ O ≠ -1 ∧
    O * (SimpleGraph.cycleGraph L).lapMatrix ℝ =
      (SimpleGraph.cycleGraph L).lapMatrix ℝ * O ∧
    O * Matrix.diagonal v = Matrix.diagonal v * O

def wishpool_target_prop : Prop :=
  ∀ (L : ℕ), 2 < L → ∀ v : Fin L → ℝ,
    (∀ j, v j = -1 ∨ v j = 1) →
    LindbladGuerreroAnderson.bad v → LindbladGuerreroAnderson.sharedSymmetry v
