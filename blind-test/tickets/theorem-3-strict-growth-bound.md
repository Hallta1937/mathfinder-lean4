# Theorem 3: Strict Growth Above Triangular Shift (Original Claim)

- **Type:** Formalize / Debug and Fix (`AI-solo`)
- **Status:** `closed` (**`disproved`**)
- **Paper Section:** Section 3 — Theorem 3
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `shiftedTriangular_zero_eq_triangular_zero_add`, `theorem3_original_disproved`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Lemma 2: Triangular Decomposition and Zero-Shift Parity](lemma-2-triangular-decomposition-and-parity.md) *(closed)*
- **Follow-up Separate Repair Ticket:** [Fixed Theorem 3: Strict Growth for Positive Indices and Weak Growth for All Naturals](fix-theorem-3-strict-growth-bound.md)

## Verification Record & Defect Diagnosis

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Root Cause of Original Failure (Boundary Defect):** Section 1 explicitly defines $\mathbb{N} = \{0, 1, 2, \dots\}$ and Definition 1 sets $T(0) = 0$. The paper's proof asserts "triangular numbers are positive," failing at $n = 0$ where $Q_c(0) = c = T(0) + c$ for every $c \in \mathbb{N}$.
- **Verified Counterexample (`theorem3_original_disproved`):** Fails at $c = 0, n = 0$ (and in fact every $c \in \mathbb{N}$ at $n = 0$ via `shiftedTriangular_zero_eq_triangular_zero_add`).
- **Axiom Audit (`#print axioms`):**
  - `shiftedTriangular_zero_eq_triangular_zero_add`: `[propext]`
  - `theorem3_original_disproved`: `[propext, Classical.choice, Quot.sound]`
