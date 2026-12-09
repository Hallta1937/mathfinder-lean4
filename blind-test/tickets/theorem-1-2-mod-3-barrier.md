# Theorem 1(2): Mod-3 Barrier and Quadratic Residue Helper

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`proved`)
- **Paper Section:** Section 2 — Theorem 1, Part (2) (including modular-residue proof step)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `sq_add_self_mod_three_ne_one`, `shiftedTriangular_threeFree_of_mod_three_eq_two`
- **Blockers:** [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Verified Claims:**
  - `sq_add_self_mod_three_ne_one`: $\forall n \in \mathbb{N},\; (n^2 + n) \bmod 3 \neq 1$ (explicitly fills in the paper's "clearly checking remainders modulo 3" step).
  - `shiftedTriangular_threeFree_of_mod_three_eq_two`: $\forall c, n \in \mathbb{N},\; c \bmod 3 = 2 \to \mathrm{IsThreeFree}(Q_c(n))$.
- **Axiom Audit (`#print axioms`):**
  - `sq_add_self_mod_three_ne_one`: `[propext, Classical.choice, Quot.sound]`
  - `shiftedTriangular_threeFree_of_mod_three_eq_two`: `[propext, Classical.choice, Quot.sound]`
