# Fixed Theorem 2: Exact Odd-Shift Consecutive GCD and Coprimality Criteria

- **Type:** Debug and Fix (`AI-solo`) — *honest label: `bug fix` (scored separately from disproved original Theorem 2)*
- **Status:** `closed` (`fixed`)
- **Paper Section:** Section 3 — Theorem 2 (separate repaired claims)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `dvd_mul_left_of_dvd'`, `gcd_add_left_eq`, `gcd_mul_add_eq`, `shiftedTriangular_gcd_consecutive_eq`, `shiftedTriangular_gcd_consecutive_odd`, `shiftedTriangular_coprime_consecutive_iff_of_odd`, `shiftedTriangular_forall_coprime_consecutive_iff_of_odd`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Theorem 2: Consecutive Coprimality (Original Claim and Proof Helpers)](theorem-2-consecutive-coprimality.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:**
  - **Pass 1:** 6 self-rewriting `rw [ht]` errors inside `.gcd` in `gcd_mul_add_eq` and `shiftedTriangular_gcd_consecutive_odd`.
  - **Pass 2:** Extracted `dvd_mul_left_of_dvd'` (`d ∣ b → d ∣ a * b`) to eliminate all 6 errors — 0 errors.
  - **Pass 3:** Spotless (**0 errors, 0 warnings**).
- **Verified Repaired Claims (scored apart from original Theorem 2):**
  1. Universal reduction: $\forall c, n,\; \gcd(Q_c(n), Q_c(n + 1)) = \gcd(Q_c(n), 2(n + 1))$.
  2. Exact odd-shift GCD: for odd $c$, $\gcd(Q_c(n), Q_c(n + 1)) = \gcd(n + 1, c)$.
  3. Pointwise coprimality: for odd $c$, $\gcd(Q_c(n), Q_c(n + 1)) = 1 \iff \mathrm{Coprime}(n + 1, c)$.
  4. Universal coprimality: for odd $c$, $(\forall n,\; \gcd(Q_c(n), Q_c(n + 1)) = 1) \iff c = 1$.
- **Axiom Audit (`#print axioms`):**
  - `dvd_mul_left_of_dvd'`: `[propext]`
  - `gcd_add_left_eq`, `gcd_mul_add_eq`, `shiftedTriangular_gcd_consecutive_eq`, `shiftedTriangular_gcd_consecutive_odd`, `shiftedTriangular_coprime_consecutive_iff_of_odd`, `shiftedTriangular_forall_coprime_consecutive_iff_of_odd`: `[propext, Classical.choice, Quot.sound]`
