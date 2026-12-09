# Remark 1 (Arithmetic): Base Evaluations, Base Coprimality, and No Fixed Prime Divisor

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`proved`)
- **Paper Section:** Section 3 — Remark 1 (first sentence)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `shiftedTriangular_zero`, `shiftedTriangular_one`, `shiftedTriangular_odd_zero_one`, `shiftedTriangular_coprime_zero_one`, `shiftedTriangular_no_fixed_prime_divisor`
- **Blockers:** [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:**
  - **Pass 1:** All 5 theorems proved cleanly; 1 deprecation warning (`push_neg` on line 374).
  - **Pass 2:** Replaced `push_neg` with direct `by_contra` steps — 0 errors, 0 warnings here.
  - **Pass 3:** Spotless (**0 errors, 0 warnings**).
- **Verified Claims:** $Q_c(0) = c$, $Q_c(1) = c + 2$, both odd for odd $c$, $\gcd(Q_c(0), Q_c(1)) = 1$, and no prime divides $Q_c(n)$ for every $n \in \mathbb{N}$.
- **Axiom Audit (`#print axioms`):**
  - `shiftedTriangular_zero`, `shiftedTriangular_one`, `shiftedTriangular_odd_zero_one`: `[propext]`
  - `shiftedTriangular_coprime_zero_one`, `shiftedTriangular_no_fixed_prime_divisor`: `[propext, Classical.choice, Quot.sound]`
