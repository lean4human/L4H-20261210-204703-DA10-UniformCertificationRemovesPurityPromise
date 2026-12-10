import Mathlib

open Matrix BigOperators
open scoped Matrix ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    let Bits := Fin n → Fin 2
    let State := Matrix Bits Bits ℂ
    let mass : (Bits → ℂ) → ℝ := fun w =>
      ∑ b : Bits, Complex.normSq (w b)
    let projector : (Bits → ℂ) → State := fun w =>
      Matrix.vecMulVec w (star w)
    let density : State → Prop := fun ρ =>
      Matrix.PosSemidef ρ ∧ Matrix.trace ρ = 1
    let pure : State → Prop := fun ρ =>
      ∃ w : Bits → ℂ, mass w = 1 ∧ ρ = projector w
    let uniformLawsAgree : State → State → Prop := fun σ ρ =>
      ∀ U : Matrix (Fin 2) (Fin 2) ℂ, U ∈ Matrix.unitaryGroup (Fin 2) ℂ →
        let parallel : State := Matrix.of fun b c =>
          ∏ j : Fin n, U (b j) (c j)
        ∀ b : Bits,
          ((parallel * σ * parallelᴴ) b b).re =
            ((parallel * ρ * parallelᴴ) b b).re
    ∀ v : Bits → ℂ, mass v = 1 →
      (∀ ρ : State, density ρ → pure ρ →
        uniformLawsAgree (projector v) ρ → ρ = projector v) →
      ∀ ρ : State, density ρ →
        uniformLawsAgree (projector v) ρ → ρ = projector v
