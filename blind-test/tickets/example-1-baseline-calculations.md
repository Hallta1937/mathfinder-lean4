# Example 1: Baseline Calculations and Modular Checks

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`proved`)
- **Paper Section:** Section 1 — Example 1
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `example1_evals`, `example1_odd_threeFree`
- **Blockers:** [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Verified Claims:** $T(6) = 21$, $Q_5(3) = 17$, $Q_5(4) = 25$, $Q_5(0) = 5$, $Q_5(1) = 7$, $Q_5(2) = 11$, and `Odd ∧ IsThreeFree` for $Q_5(0), Q_5(1), Q_5(2), Q_5(3)$.
- **Axiom Audit (`#print axioms`):**
  - `example1_evals`: `[propext]`
  - `example1_odd_threeFree`: `[propext, Classical.choice, Quot.sound]`
