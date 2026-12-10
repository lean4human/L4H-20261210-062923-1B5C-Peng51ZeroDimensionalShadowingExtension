import Mathlib

open TopologicalSpace Set Function

def PengShadowing.PseudoOrbit {X : Type*} [TopologicalSpace X] (f : X → X)
    (C : Finset (Opens X)) (x : ℕ → X) : Prop :=
  ∀ n, ∃ U ∈ C, f (x n) ∈ U ∧ x (n + 1) ∈ U

def PengShadowing.Shadows {X : Type*} [TopologicalSpace X] (f : X → X)
    (C : Finset (Opens X)) (x : ℕ → X) (z : X) : Prop :=
  ∀ n, ∃ U ∈ C, f^[n] z ∈ U ∧ x n ∈ U

def PengShadowing.HasShadowing {X : Type*} [TopologicalSpace X] (f : X → X) : Prop :=
  ∀ C : Finset (Opens X), IsOpenCover (fun U : C => U.1) →
    ∃ D : Finset (Opens X), IsOpenCover (fun U : D => U.1) ∧
      ∀ x : ℕ → X, PengShadowing.PseudoOrbit f D x → ∃ z, PengShadowing.Shadows f C x z

def wishpool_target_prop : Prop :=
  ∀ (X : Type) (tX : TopologicalSpace X) (cX : @CompactSpace X tX)
    (hX : @T2Space X tX) (f : X → X),
    letI := tX
    letI := cX
    letI := hX
    Continuous f → PengShadowing.HasShadowing f →
      ∃ (Y : Type) (tY : TopologicalSpace Y) (cY : @CompactSpace Y tY)
        (hY : @T2Space Y tY) (zY : @ZeroDimensionalSpace Y tY),
        letI := tY
        letI := cY
        letI := hY
        letI := zY
        ∃ (τ : Y → Y), Continuous τ ∧ PengShadowing.HasShadowing τ ∧
          ∃ q : Y → X, Continuous q ∧ Function.Surjective q ∧ Semiconj q τ f
