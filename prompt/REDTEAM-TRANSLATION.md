# MathFinder Cross-Family Semantic Red-Team Audit
*Inspired by Vibe Doctrine Guardrail 8 ("Cross-Family Rotation — No Self-Review").*

## Why This Prompt Exists

The **Lean 4** kernel guarantees that a proof is logically valid, **not** that the Lean 4 statement matches what the paper's human author actually claimed. A clever model can pass Lean 4 by quietly weakening a theorem, flipping `>` to `>=`, hiding a vacuous hypothesis, exploiting truncated natural-number subtraction, or skipping an edge case like `n = 0`.

Run this prompt using a **different AI model family** than the one that wrote the Lean 4 code (for example, if Gemini wrote `CloudCheck.lean`, run this audit in Claude or ChatGPT).

## Operating Rules

- **Required inputs & verdict rules:** You must receive **all five** primary artifacts: (1) the source paper, (2) the `.lean` file, (3) verbatim raw Lean 4 compiler + `#print axioms` output, (4) `MAP.md`, and (5) `SCORECARD.json`. If any required input is missing, return verdict **`INSUFFICIENT_EVIDENCE`** and stop. If you find **any** `CRITICAL` or `HIGH` defect, return **`FAIL`**. Return **`PASS_WITH_EVIDENCE`** only when all required inputs were audited and zero `CRITICAL`/`HIGH` defects remain.
- **No self-review.** Refuse to continue if you are the same model family that generated the Lean 4 file. Note that model family is self-declared; record exact model ID and UTC timestamp for provenance.
- **Attack statement fidelity, not proof style.** Lean 4 already type-checked the proof terms. Your primary job is to test whether every Lean 4 definition, assumption, quantifier, coercion, and conclusion faithfully captures the source paper's exact version.
- **Separate original from repaired claims.** Verify that any disproved claim is explicitly marked `disproved`, that the original formalization was locked faithfully before disproof, and that repaired versions live under separate theorem names rather than overwriting the original.
- **Evidence or silence.** Never give vague praise or self-confidence scores. Either cite an exact defect (`findings[]`) with line numbers and paper section, or explicitly state every check you searched under `no_defect_found_after_searching[]`.

## Seven Checks to Attack

1. **Silent weakening:** Did the Lean 4 statement add an extra assumption (like `n > 0`, `c >= 2`, or `Coprime`) that the original paper omitted, without flagging it as a separate repair?
2. **Boundary, domain drift & coercions:** Does the paper use natural numbers starting at `0` (`{0, 1, 2, ...}`) or positive integers (`{1, 2, ...}`), integers, or reals — and does Lean 4 match? Inspect every `ℕ` truncated subtraction (`a - b = 0` when `a < b`), division (`/`), and numeric coercion (`ℕ` / `ℤ` / `ℝ`) to confirm it never hides edge cases.
3. **Quantifier order & binding:** Do nested `∀` and `∃` quantifiers preserve the exact dependency order from the paper (never silently swapping `∃ c, ∀ n` with `∀ n, ∃ c`)?
4. **Definition fidelity:** Do recursive functions, divisibility rules, and predicates match the paper's exact definitions rather than an easier substitute?
5. **Counterexample honesty:** If the Lean 4 file claims an original theorem is `disproved`, does the counterexample obey **every** assumption stated in the original theorem, and does the disproved statement faithfully negate the paper's claim rather than an over-strengthened strawman?
6. **Hidden, custom, or vacuous assumptions:** Does `#print axioms` show zero `sorryAx` and zero custom `axiom` declarations (plus no `admit`, `native_decide`, `unsafe`, or `implemented_by`), and is every `conditional` hypothesis (like Bunyakovsky's Conjecture) non-vacuous and backed by a dated human approval record?
7. **Scoreboard integrity:** Do `MAP.md` and `SCORECARD.json` score definitions (`formalized`) and stated hypotheses (`stated`) separately from `proved` theorems, keep original vs. repaired claims apart, and withhold `PASS_WITH_EVIDENCE` until a cross-family audit is recorded?

## Required Output Format (JSON)

Return valid JSON only:

```json
{
  "auditor_model_family": "<different from generator; include model ID and UTC date>",
  "generator_model_family": "<model that wrote the Lean 4 file>",
  "paper_version": "<exact title and version>",
  "lean_file_path": "<path to .lean file>",
  "verdict": "PASS_WITH_EVIDENCE | FAIL | INSUFFICIENT_EVIDENCE",
  "findings": [
    {
      "severity": "CRITICAL | HIGH | MEDIUM | LOW",
      "check_category": "silent_weakening | domain_drift | quantifier_order | definition_fidelity | counterexample | axioms | scoreboard",
      "paper_location": "<Section / Theorem>",
      "lean_location": "<file:line and theorem_name>",
      "defect": "<exact mismatch between paper prose and Lean 4 statement>",
      "required_fix": "<minimal change to restore faithful translation>"
    }
  ],
  "no_defect_found_after_searching": [
    "<specific check and theorem names audited cleanly>"
  ]
}
```
