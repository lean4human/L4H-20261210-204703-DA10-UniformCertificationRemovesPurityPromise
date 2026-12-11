-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Measurement.UniformCertification.Refutation

open Matrix BigOperators
open scoped Matrix ComplexOrder
open D5.S3.Quantum.Measurement.UniformCertification

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro implication
  unfold wishpool_target_prop at implication
  dsimp only at implication
  obtain ⟨_, positive, traceOne, uniquePure, sameLaws, mixedFidelity⟩ := six_qubit_exact
  have promised :
      ∀ ρ : Matrix (Bits 6) (Bits 6) ℂ, (ρ.PosSemidef ∧ trace ρ = 1) →
        (∃ w : Bits 6 → ℂ, mass w = 1 ∧ ρ = pureMatrix w) →
        (∀ U : Matrix (Fin 2) (Fin 2) ℂ, U ∈ Matrix.unitaryGroup (Fin 2) ℂ →
          ∀ b : Bits 6, born U (pureMatrix target) b = born U ρ b) →
        ρ = pureMatrix target := by
    intro ρ _ pure sameData
    obtain ⟨v, _, rfl⟩ := pure
    exact uniquePure v
      (fun b => (sameData 1 (one_mem _) b).symm)
      (fun b => (sameData hadamard hadamard_unitary b).symm)
  have identified := implication 6 (by decide) target target_mass promised
  have equal : competitor = pureMatrix target :=
    identified competitor ⟨positive, traceOne⟩ sameLaws
  have targetFidelity : fidelity target (pureMatrix target) = 1 := by
    rw [pure_fidelity, ← mass_eq_normSq, target_mass]
    norm_num
  rw [equal, targetFidelity] at mixedFidelity
  norm_num at mixedFidelity
