import Mathlib

/-- Lemma (Rank filtration), note §1: for a finite semigroup `S`, a function
`ℓ : S → ℤ` with `ℓ(xy) ≤ min(ℓ x, ℓ y)`, a complete mapping `α` (a permutation such that
`θ : x ↦ x α(x)` is a permutation), both `α` and `θ` preserve every level of `ℓ`. -/
def wishpool_target_prop : Prop :=
  ∀ (S : Type) [Semigroup S] [Finite S] (ℓ : S → ℤ),
    (∀ x y : S, ℓ (x * y) ≤ min (ℓ x) (ℓ y)) →
    ∀ α : S ≃ S, Function.Bijective (fun x => x * α x) →
      ∀ x : S, ℓ (α x) = ℓ x ∧ ℓ (x * α x) = ℓ x
