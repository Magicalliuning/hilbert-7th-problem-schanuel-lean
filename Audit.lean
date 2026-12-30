module

public import F382.Hilbert7

/-!
# Verbatim Statement & Axiom Audit for Hilbert's Seventh Problem

Verifies exact signature alignment with `FormalConjectures/HilbertProblems/7.lean`
(`Hilbert7.hilbert_7th_problem` and `Hilbert7.hilbert_7th_problem_real`) and guards
`#print axioms` strictly to `[propext, Classical.choice, Quot.sound]`.
-/

@[expose] public section

namespace Audit

/-- Exact statement of `Hilbert7.hilbert_7th_problem` from
`google-deepmind/formal-conjectures`. -/
theorem hilbert_7th_problem (hSchanuel : F382.Upstream.SchanuelStatement)
    (a b : ℂ)
    (ha : IsAlgebraic ℚ a) (ha0 : a ≠ 0) (ha1 : a ≠ 1)
    (hb : IsAlgebraic ℚ b) (hb' : ∀ q : ℚ, (q : ℂ) ≠ b) :
    ∀ w : ℂ, Complex.exp w = a → Transcendental ℚ (Complex.exp (b * w)) :=
  F382.Hilbert7.hilbert_7th_problem_of_schanuel hSchanuel a b ha ha0 ha1 hb hb'

/-- Exact statement of `Hilbert7.hilbert_7th_problem_real` from
`google-deepmind/formal-conjectures`. -/
theorem hilbert_7th_problem_real (hSchanuel : F382.Upstream.SchanuelStatement)
    (a b : ℝ)
    (ha : IsAlgebraic ℚ a) (ha0 : 0 < a) (ha1 : a ≠ 1)
    (hb : IsAlgebraic ℚ b) (hb' : Irrational b) :
    Transcendental ℚ (a ^ b) :=
  F382.Hilbert7.hilbert_7th_problem_real_of_schanuel hSchanuel a b ha ha0 ha1 hb hb'

/-- info: 'Audit.hilbert_7th_problem' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms hilbert_7th_problem

/-- info: 'Audit.hilbert_7th_problem_real' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms hilbert_7th_problem_real

end Audit
