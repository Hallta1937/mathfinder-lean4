# Fixed Theorem 3: Strict Growth for Positive Indices and Weak Growth for All Naturals

- **Type:** Debug and Fix (`AI-solo`) — *honest label: `bug fix` (scored separately from disproved original Theorem 3)*
- **Status:** `closed` (`fixed`)
- **Paper Section:** Section 3 — Theorem 3 (separate repaired claims)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `triangular_pos_of_pos`, `shiftedTriangular_gt_triangular_add_of_pos`, `shiftedTriangular_gt_triangular_add_iff`, `shiftedTriangular_ge_triangular_add`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Lemma 2: Triangular Decomposition and Zero-Shift Parity](lemma-2-triangular-decomposition-and-parity.md) *(closed)*
  - [Theorem 3: Strict Growth Above Triangular Shift (Original Claim)](theorem-3-strict-growth-bound.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Verified Repaired Claims (scored apart from original Theorem 3):**
  1. `triangular_pos_of_pos`: $0 < n \to 0 < T(n)$.
  2. `shiftedTriangular_gt_triangular_add_of_pos`: $0 < n \to Q_c(n) > T(n) + c$.
  3. `shiftedTriangular_gt_triangular_add_iff`: $Q_c(n) > T(n) + c \iff 0 < n$.
  4. `shiftedTriangular_ge_triangular_add`: $\forall c, n \in \mathbb{N},\; Q_c(n) \ge T(n) + c$.
- **Axiom Audit (`#print axioms`):**
  - `triangular_pos_of_pos`, `shiftedTriangular_gt_triangular_add_of_pos`, `shiftedTriangular_gt_triangular_add_iff`, `shiftedTriangular_ge_triangular_add`: `[propext, Classical.choice, Quot.sound]`
