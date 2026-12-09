import Mathlib

open scoped BigOperators Matrix Kronecker ComplexOrder MatrixOrder

def MitraBroadcastingExtrema.IsPOVM {d m : ℕ}
    (A : Fin m → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ x, (A x).PosSemidef) ∧ ∑ x, A x = 1

def MitraBroadcastingExtrema.IsDensity {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

def MitraBroadcastingExtrema.IsChannel {d : ℕ} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (Φ : Matrix (Fin d) (Fin d) ℂ → Matrix ι ι ℂ) : Prop :=
  ∃ (k : ℕ) (K : Fin k → Matrix ι (Fin d) ℂ),
    (∑ j, (K j)ᴴ * K j = 1) ∧
    (∀ X, Φ X = ∑ j, K j * X * (K j)ᴴ)

def MitraBroadcastingExtrema.Broadcasts {d m : ℕ} (A : Fin m → Matrix (Fin d) (Fin d) ℂ)
    (Λ : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  MitraBroadcastingExtrema.IsChannel Λ ∧ ∀ ρ, MitraBroadcastingExtrema.IsDensity ρ → ∀ x,
    Matrix.trace (Λ ρ * (A x ⊗ₖ (1 : Matrix (Fin d) (Fin d) ℂ))) = Matrix.trace (ρ * A x) ∧
    Matrix.trace (Λ ρ * ((1 : Matrix (Fin d) (Fin d) ℂ) ⊗ₖ A x)) = Matrix.trace (ρ * A x)

def MitraBroadcastingExtrema.Nondisturbing {d m : ℕ} (A : Fin m → Matrix (Fin d) (Fin d) ℂ)
    (Θ : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  MitraBroadcastingExtrema.IsChannel Θ ∧ ∀ ρ, MitraBroadcastingExtrema.IsDensity ρ → ∀ x,
    Matrix.trace (Θ ρ * A x) = Matrix.trace (ρ * A x)

def MitraBroadcastingExtrema.ConstructedFrom {d m : ℕ} (A : Fin m → Matrix (Fin d) (Fin d) ℂ)
    (Λ₁ Λ₂ : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  ∃ Θ : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d) (Fin d) ℂ,
    MitraBroadcastingExtrema.Nondisturbing A Θ ∧ Λ₁ = Λ₂ ∘ Θ

def MitraBroadcastingExtrema.HasHighest {d m : ℕ}
    (A : Fin m → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∃ H : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ,
    MitraBroadcastingExtrema.Broadcasts A H ∧
      ∀ Λ, MitraBroadcastingExtrema.Broadcasts A Λ →
        MitraBroadcastingExtrema.ConstructedFrom A Λ H

def MitraBroadcastingExtrema.HasLowest {d m : ℕ}
    (A : Fin m → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∃ L : Matrix (Fin d) (Fin d) ℂ → Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ,
    MitraBroadcastingExtrema.Broadcasts A L ∧
      ∀ Λ, MitraBroadcastingExtrema.Broadcasts A Λ →
        MitraBroadcastingExtrema.ConstructedFrom A L Λ

def wishpool_target_prop : Prop :=
  ∀ (d m : ℕ) (A : Fin m → Matrix (Fin d) (Fin d) ℂ),
    MitraBroadcastingExtrema.IsPOVM A →
    (∃ Λ, MitraBroadcastingExtrema.Broadcasts A Λ) →
    MitraBroadcastingExtrema.HasHighest A ∨ MitraBroadcastingExtrema.HasLowest A
