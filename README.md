# Hilbert's Seventh Problem (Gelfond–Schneider Theorem) via Schanuel's Conjecture (Lean 4)

A self-contained Lean 4 (`v4.34.1`, Mathlib `d13f23b7`) formalization proving both the complex and real forms of Hilbert's seventh problem (`FormalConjectures/HilbertProblems/7.lean`: `Hilbert7.hilbert_7th_problem` and `Hilbert7.hilbert_7th_problem_real`) verbatim from OpenAI's MIT-verified Schanuel's Conjecture (`OAI.NumberTheory.Transcendence.schanuel` in `openai/math@0a7d702b`, independently verified at [`https://math.mit.edu/~drew/schanuel/`](https://math.mit.edu/~drew/schanuel/)).

## Proof Sketch

Given algebraic $a \neq 0, 1$, irrational algebraic $b$, and $w \in \mathbb{C}$ with $e^w = a$:
1. $w \neq 0$ and $(w, b w)$ are $\mathbb{Q}$-linearly independent.
2. Schanuel's conjecture gives $\operatorname{trdeg}_{\mathbb{Q}} \mathbb{Q}(w, bw, a, e^{bw}) \ge 2$.
3. Since $a, b$ are algebraic over $\mathbb{Q}$, if $e^{bw}$ were algebraic then $\mathbb{Q}(w, bw, a, e^{bw})$ would be algebraic over $\mathbb{Q}(w)$ (transcendence degree $\le 1$), contradiction.
4. The real statement `a ^ b` follows immediately by embedding into $\mathbb{C}$ with $w = \log a$.

## Verification

```bash
chmod +x replay.sh && ./replay.sh
```

- Zero `sorry`, `admit`, `native_decide`, or custom `axiom` declarations.
- `#print axioms` strictly `[propext, Classical.choice, Quot.sound]`.
