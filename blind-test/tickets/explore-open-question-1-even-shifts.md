# Explore Open Question 1: Even-Shift Consecutive GCD

- **Type:** Explore (`AI-solo`) — promoted from `Fog of War` (Section 4, Open Question 1)
- **Status:** `closed` (`proved`)
- **Honest Discovery Classification:** **`newly checked`** *(elementary Euclidean-algorithm and parity characterization resolving Section 4 Open Question 1 of this preprint — standard elementary number theory, not a novel mathematical breakthrough).*
- **Literature / Library Search Note:** Web search on consecutive GCDs of $n^2 + n + c$ confirmed that reducing $\gcd(Q_c(n), Q_c(n + 1)) = \gcd(Q_c(n), 2(n + 1))$ via the Euclidean algorithm is standard elementary arithmetic; notably, informal online explanations often over-simplify $\gcd(n(n + 1) + c, 2(n + 1))$ to $\gcd(c, 2(n + 1))$, which fails for odd $n$ and even $c$ (e.g., $n = 1, c = 2$ gives $\gcd(4, 8) = 4 \neq 2$). Our Lean 4 check formally establishes the exact parity split and shows the consecutive GCD attains $2c$ at $n = c - 1$ for even $c \ge 2$ (ruling out universal $\gcd = 2$).
- **Paper Section:** Section 4 — Open Question 1 ("How does $\gcd(Q_c(n), Q_c(n + 1))$ behave when $c$ is even?")
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `shiftedTriangular_even_of_even`, `two_dvd_gcd_consecutive_of_even`, `shiftedTriangular_not_coprime_consecutive_of_even`, `shiftedTriangular_gcd_consecutive_two_mul`, `shiftedTriangular_gcd_consecutive_of_even_n`, `shiftedTriangular_gcd_consecutive_of_odd_n`, `shiftedTriangular_gcd_consecutive_even_even`, `shiftedTriangular_gcd_consecutive_two_mul_eq_two_iff`, `shiftedTriangular_gcd_consecutive_even_peak`, `shiftedTriangular_no_universal_gcd_two_of_even`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Lemma 2: Triangular Decomposition and Zero-Shift Parity](lemma-2-triangular-decomposition-and-parity.md) *(closed)*
  - [Fixed Theorem 2: Exact Odd-Shift Consecutive GCD and Coprimality Criteria](fix-theorem-2-consecutive-coprimality.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:**
  - **Pass 1:** 1 `omega` atom-matching error (`2 + 1` vs `3`) in `shiftedTriangular_no_universal_gcd_two_of_even`, plus transitive dependency on `gcd_mul_add_eq`.
  - **Pass 2:** Matched `(2 + 1)` verbatim (`rw [hgcd] at h2; omega`) — 0 errors.
  - **Pass 3:** Spotless (**0 errors, 0 warnings**).
- **Verified Resolution of Open Question 1:**
  1. For even $c$, $Q_c(n)$ is always even, $2 \mid \gcd(Q_c(n), Q_c(n + 1))$, and consecutive values are never coprime.
  2. Exact triangular form for $c = 2k$: $\gcd(Q_{2k}(n), Q_{2k}(n + 1)) = 2 \cdot \gcd(T(n) + k, n + 1)$.
  3. Universal parity-split closed forms (all $c, n \in \mathbb{N}$):
     - Even $n$: $\gcd(Q_c(n), Q_c(n + 1)) = \gcd(c, 2(n + 1))$ (for $c = 2k$: $2 \cdot \gcd(k, n + 1)$).
     - Odd $n$: $\gcd(Q_c(n), Q_c(n + 1)) = \gcd(c + (n + 1), 2(n + 1))$.
  4. Minimal even-shift GCD criterion: $\gcd(Q_{2k}(n), Q_{2k}(n + 1)) = 2 \iff \mathrm{Coprime}(T(n) + k, n + 1)$.
  5. Striking contrast with odd $c = 1$: for every even $c \ge 2$, $\gcd(Q_c(c - 1), Q_c(c)) = 2c \ge 4$ (and for $c = 0$, $\gcd(Q_0(2), Q_0(3)) = 6$), so **no** even $c \in \mathbb{N}$ achieves $\gcd = 2$ universally over all $n \in \mathbb{N}$.
- **Axiom Audit (`#print axioms`):**
  - `shiftedTriangular_even_of_even`: `[propext]`
  - All other 9 theorems (`two_dvd_gcd_consecutive_of_even` through `shiftedTriangular_no_universal_gcd_two_of_even`): `[propext, Classical.choice, Quot.sound]`
