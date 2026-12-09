# Review: Formal Statement of Bunyakovsky's Conjecture

- **Type:** Review (`Human-check`)
- **Status:** `closed` (`stated` — approved open-assumption signature, zero custom `axiom`s)
- **Human Approval:** `Approved by: Harold Clampitt, 2026-12-08`
- **Paper Section:** Section 3 — Remark 1 (third sentence)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifier:** `ShiftedTriangular.BunyakovskyConjecture`
- **Blockers:** None

## Human-Check Approval & Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Approved Formal Signature (`def BunyakovskyConjecture : Prop`):**
  ```lean
  ∀ f : Polynomial ℤ,
    0 < f.leadingCoeff →
    0 < f.natDegree →
    Irreducible f →
    (∀ p : ℕ, Nat.Prime p → ∃ n : ℕ, ¬ ((p : ℤ) ∣ f.eval (n : ℤ))) →
    Set.Infinite {n : ℕ | (f.eval (n : ℤ)).natAbs.Prime}
  ```
- **Mathlib Literature Check:** Web search of `leanprover-community.github.io/mathlib4_docs` confirms Mathlib 4 contains no existing `BunyakovskyConjecture` declaration (only Cauchy–Bunyakovsky–Schwarz).
- **Cloud Verification:** Compiles cleanly in Pass 1 → Pass 2 → Pass 3 (**0 errors, 0 warnings**), passed purely as an explicit hypothesis parameter (`zero custom axiom declarations`; proving Bunyakovsky's Conjecture remains in `Out of Scope`).
