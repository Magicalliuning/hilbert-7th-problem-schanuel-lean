module

public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
public import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.NumberTheory.Real.Irrational

/-!
# Palomar Challenge: Hilbert's Seventh Problem (Gelfond–Schneider) via Schanuel
-/

@[expose] public section

namespace F382.Upstream

open IntermediateField

def SchanuelStatement : Prop :=
  ∀ (n : ℕ) (z : Fin n → ℂ), LinearIndependent ℚ z →
    (n : Cardinal) ≤ Algebra.trdeg ℚ (adjoin ℚ (Set.range z ∪ Set.range (Complex.exp ∘ z)))

def FourExponentialsStatement : Prop :=
  ∀ (x : Fin 2 → ℂ) (y : Fin 2 → ℂ),
    LinearIndependent ℚ x → LinearIndependent ℚ y →
    ∃ i j : Fin 2, Transcendental ℚ (Complex.exp (x i * y j))

end F382.Upstream

namespace F382.Hilbert7

theorem hilbert_7th_problem_of_schanuel (hSchanuel : F382.Upstream.SchanuelStatement)
    (a b : ℂ)
    (ha : IsAlgebraic ℚ a) (ha0 : a ≠ 0) (ha1 : a ≠ 1)
    (hb : IsAlgebraic ℚ b) (hb' : ∀ q : ℚ, (q : ℂ) ≠ b) :
    ∀ w : ℂ, Complex.exp w = a → Transcendental ℚ (Complex.exp (b * w)) := by
  sorry

theorem hilbert_7th_problem_real_of_schanuel (hSchanuel : F382.Upstream.SchanuelStatement)
    (a b : ℝ)
    (ha : IsAlgebraic ℚ a) (ha0 : 0 < a) (ha1 : a ≠ 1)
    (hb : IsAlgebraic ℚ b) (hb' : Irrational b) :
    Transcendental ℚ (a ^ b) := by
  sorry

end F382.Hilbert7

end
