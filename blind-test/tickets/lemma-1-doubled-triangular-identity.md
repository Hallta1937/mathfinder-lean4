# Lemma 1: Doubled Triangular Identity

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`proved`)
- **Paper Section:** Section 2 — Lemma 1
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `two_mul_triangular`
- **Blockers:** [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Verified Claim:** $\forall n \in \mathbb{N},\; 2 T(n) = n(n + 1)$, proved by induction matching the paper's exact algebra.
- **Axiom Audit (`#print axioms`):**
  - `two_mul_triangular`: `[propext]`
