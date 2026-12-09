# Remark 1 (Algebra): Polynomial Bridge, Negative Discriminant, and Integer Irreducibility

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`proved`)
- **Paper Section:** Section 3 — Remark 1 (second sentence)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `shiftedQuadPoly`, `shiftedQuadPoly_eval_nat`, `shiftedQuadPoly_coeff_zero`, `shiftedQuadPoly_coeff_one`, `shiftedQuadPoly_coeff_two`, `shiftedQuadPoly_coeff_of_gt_two`, `shiftedQuadPoly_natDegree`, `shiftedQuadPoly_leadingCoeff`, `shiftedQuadPoly_monic`, `shiftedQuadPoly_disc_eq`, `shiftedQuadPoly_disc_neg`, `shiftedQuadPoly_irreducible_int`
- **Blockers:** [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:**
  - **Pass 1:** 1 error (`rcases hla with h1 | hm1 <;> rw [h1]` scoping typo in `shiftedQuadPoly_irreducible_int`) and unused-tactic warnings on `first | omega | ring`.
  - **Pass 2:** Fixed `rcases` bullets and replaced `split_ifs <;> first | omega | ring` with `if_neg` — 0 errors; 5 deprecation hints (`if_neg` → `ite_eq_right`).
  - **Pass 3:** Replaced all 5 `if_neg` calls with `ite_eq_right` — spotless (**0 errors, 0 warnings**).
- **Verified Claims:** Integer polynomial $X^2 + X + c \in \mathbb{Z}[X]$ agrees with $Q_c(n)$ on $\mathbb{N}$, is monic of degree $2$ (leading coefficient $1$), has quadratic discriminant $b^2 - 4ac = 1 - 4c < 0$, and is irreducible in `Polynomial ℤ` for all $c \ge 1$ (in particular all odd $c \ge 1$; fills in the paper's unproved irreducibility claim via degree/leading-coeff analysis and $(2r + 1)^2 = 1 - 4c < 0$).
- **Axiom Audit (`#print axioms`):**
  - All 11 theorems (`shiftedQuadPoly_eval_nat` through `shiftedQuadPoly_irreducible_int`): `[propext, Classical.choice, Quot.sound]`
