# Lemma 2: Triangular Decomposition and Zero-Shift Parity

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`proved`)
- **Paper Section:** Section 2 — Lemma 2
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `shiftedTriangular_eq_two_mul_triangular_add`, `shiftedTriangular_zero_even`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Lemma 1: Doubled Triangular Identity](lemma-1-doubled-triangular-identity.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Verified Claims:** $\forall c, n \in \mathbb{N},\; Q_c(n) = 2 T(n) + c$, and $\forall n \in \mathbb{N},\; \mathrm{Even}(Q_0(n))$.
- **Axiom Audit (`#print axioms`):**
  - `shiftedTriangular_eq_two_mul_triangular_add`: `[propext]`
  - `shiftedTriangular_zero_even`: `[propext]`
