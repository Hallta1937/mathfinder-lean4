# Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`formalized`)
- **Paper Section:** Section 1 — Convention ($\mathbb{N} = \{0, 1, 2, \dots\}$), Definition 1, Definition 2, Definition 3
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `ShiftedTriangular.triangular`, `ShiftedTriangular.shiftedTriangular`, `ShiftedTriangular.IsThreeFree`
- **Blockers:** None

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:**
  - **Pass 1:** Compiled cleanly with 0 errors and 0 warnings.
  - **Pass 2:** 0 errors across the full file.
  - **Pass 3:** Spotless full-file build — **0 errors, 0 warnings**, `All Messages (ⓘ 55)`, zero `sorryAx`, zero custom axioms.
- **Faithfulness Check:** `triangular` uses exact recursion ($T(0) = 0$, $T(n + 1) = T(n) + (n + 1)$); `shiftedTriangular c n := n ^ 2 + n + c` over `ℕ = {0, 1, 2, ...}`; `IsThreeFree m := ¬ (3 ∣ m)`.
