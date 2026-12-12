import Mathlib

universe uF uA

def wishpool_target_prop : Prop :=
  ∀ (F : Type uF) [Field F] (A : Type uA) [AddCommGroup A] [Module F A]
    [FaithfulSMul F A] (α β : F) (L : A →ₗ[F] Module.End F A),
    (2 : F) ≠ 0 →
    (α ≠ 0 ∧ α ≠ 1 ∧ β ≠ 0 ∧ β ≠ 1 ∧ α ≠ β) →
    (∀ u v, L u v = L v u) →
    let inSpectrum : F → Prop := fun r => r = 0 ∨ r = 1 ∨ r = α ∨ r = β
    let eigenspace : A → F → Submodule F A := fun a r => Module.End.eigenspace (L a) r
    let fuses : A → F → F → Submodule F A → Prop :=
      fun a r s output =>
        ∀ u ∈ eigenspace a r, ∀ v ∈ eigenspace a s, L u v ∈ output
    let isMonsterAxis : A → Prop := fun a =>
      a ≠ 0 ∧ L a a = a ∧
      (L a - (0 : F) • 1) * (L a - (1 : F) • 1) *
        (L a - α • 1) * (L a - β • 1) = 0 ∧
      fuses a 0 0 (eigenspace a 0) ∧
      fuses a 0 1 ⊥ ∧
      fuses a 0 α (eigenspace a α) ∧
      fuses a 0 β (eigenspace a β) ∧
      fuses a 1 1 (eigenspace a 1) ∧
      fuses a 1 α (eigenspace a α) ∧
      fuses a 1 β (eigenspace a β) ∧
      fuses a α α (eigenspace a 0 ⊔ eigenspace a 1) ∧
      fuses a α β (eigenspace a β) ∧
      fuses a β β (eigenspace a 0 ⊔ eigenspace a 1 ⊔ eigenspace a α)
    let monsterGenerators : Set A → Prop := fun X =>
      X.Countable ∧ (∀ a ∈ X, isMonsterAxis a) ∧
      (∀ U : Submodule F A, X ⊆ (U : Set A) →
        (∀ u ∈ U, ∀ v ∈ U, L u v ∈ U) → U = ⊤)
    let admissible : Set A → (A → A → Prop) → Prop := fun X R =>
      (∀ a ∈ X, ∀ r : F, inSpectrum r → ∀ s : F, inSpectrum s → r ≠ s →
        ∀ u ∈ eigenspace a r, ∀ v ∈ eigenspace a s, R u v) ∧
      (∀ u v, R u v ↔ R v u) ∧
      (∀ (n : ℕ) (v : Fin n → A) (c : Fin n → F) (w : A),
        (∀ i, R (v i) w) → R ((Finset.univ : Finset (Fin n)).sum (fun i => c i • v i)) w) ∧
      (∀ u y v, R u (L y v) → R (L y u) v)
    let orthogonal : Set A → A → A → Prop := fun X u v =>
      ∀ R : A → A → Prop, admissible X R → R u v
    (∃ X₀ : Set A, monsterGenerators X₀) →
      ∃ X : Set A, monsterGenerators X ∧
        ∀ a ∈ X, ¬ (∀ v ∈ eigenspace a 1, orthogonal X a v)
