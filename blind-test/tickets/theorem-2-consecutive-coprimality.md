# Theorem 2: Consecutive Coprimality (Original Claim and Proof Helpers)

- **Type:** Formalize / Debug and Fix (`AI-solo`)
- **Status:** `closed` (Proof-step helpers: `proved`; Original Theorem 2 claim: **`disproved`**)
- **Paper Section:** Section 3 — Theorem 2
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:**
  - Helpers (`proved`): `shiftedTriangular_succ_eq_add`, `shiftedTriangular_succ_sub`, `dvd_succ_of_dvd_consecutive`
  - Original Claim (`disproved`): `theorem2_original_disproved`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Theorem 1(1): Odd-Shift Parity Barrier](theorem-1-1-odd-shift-barrier.md) *(closed)*
- **Follow-up Separate Repair Ticket:** [Fixed Theorem 2: Exact Odd-Shift Consecutive GCD and Coprimality Criteria](fix-theorem-2-consecutive-coprimality.md)

## Verification Record & Defect Diagnosis

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:**
  - **Pass 1:** Helpers `shiftedTriangular_succ_eq_add`, `shiftedTriangular_succ_sub`, `dvd_succ_of_dvd_consecutive` passed clean; `theorem2_original_disproved` had 1 `omega` atom-matching error (`2 + 1` vs `3`).
  - **Pass 2:** Rewrote concrete `decide` hypothesis to match `(2 + 1)` verbatim (`rw [hgcd] at h3; omega`) — 0 errors.
  - **Pass 3:** Spotless (**0 errors, 0 warnings**).
- **Root Cause of Original Failure (Broken Math):** Steps 1–2 of the paper's proof hold ($Q_c(n + 1) - Q_c(n) = 2(n + 1)$ and $d \mid n + 1$ for odd $c$), but Step 3 falsely asserts that $n + 1$ shares no nontrivial factor with $Q_c(n) = n(n + 1) + c$. In fact $\gcd(n + 1, Q_c(n)) = \gcd(n + 1, c)$.
- **Verified Counterexample (`theorem2_original_disproved`):** Under exact original rules (`Odd c`, `1 ≤ c`, `n ∈ ℕ`), $c = 3, n = 2$ gives $Q_3(2) = 9$, $Q_3(3) = 15$, $\gcd(9, 15) = 3 \neq 1$.
- **Axiom Audit (`#print axioms`):**
  - `shiftedTriangular_succ_eq_add`: `[propext]`
  - `shiftedTriangular_succ_sub`: `[propext, Classical.choice, Quot.sound]`
  - `dvd_succ_of_dvd_consecutive`: `[propext, Classical.choice, Quot.sound]`
  - `theorem2_original_disproved`: `[propext, Classical.choice, Quot.sound]`
