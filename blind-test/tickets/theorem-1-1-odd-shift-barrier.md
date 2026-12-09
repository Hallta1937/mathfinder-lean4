# Theorem 1(1): Odd-Shift Parity Barrier

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`proved`)
- **Paper Section:** Section 2 — Theorem 1, Part (1)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `shiftedTriangular_odd_of_odd`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Lemma 2: Triangular Decomposition and Zero-Shift Parity](lemma-2-triangular-decomposition-and-parity.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Verified Claim:** $\forall c, n \in \mathbb{N},\; \mathrm{Odd}(c) \to \mathrm{Odd}(Q_c(n))$.
- **Axiom Audit (`#print axioms`):**
  - `shiftedTriangular_odd_of_odd`: `[propext]`
