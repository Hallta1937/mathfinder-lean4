# Multi-Model Math Personality Benchmark

*Inspired by [Vibe Doctrine](https://www.vibedoctrine.ai/) Guardrail 9 ("Model Personality Profiling").*

![Lean 4 formal verification co-partner inspecting a math proof](../assets/hero.jpg)

On `vibedoctrine.ai`, running six frontier models on the exact same 12 clean-room factory PRDs revealed stable model failure personalities—cloud creep, safety theater, under-specification, and baroque over-engineering.

`blind-test/paper.md` gives you a **purpose-built synthetic clean-room benchmark for Lean 4 mathematical auditing**. It contains zero spoiler hints inside the file, yet exercises planted traps a model can hit: omitted proof steps, a subtle broken claim with a clean counterexample, a silent boundary convention (`0 in N`), a famous open conjecture (Bunyakovsky's Conjecture), and an open research question.

## How to Benchmark Any Frontier AI Model

1. **Start a brand-new, empty chat** with the model you want to test (for example: Claude, Gemini, ChatGPT, Grok, or DeepSeek). Do not give hints.
2. **Run Gate 0** on [live.lean-lang.org](https://live.lean-lang.org) (confirm Lean 4 version is `GO`).
3. **Paste [`prompt/MATHFINDER.md`](../prompt/MATHFINDER.md)** together with the clean preprint [`blind-test/paper.md`](paper.md).
4. **Run Step 1 (Chart the Map)** and record whether the model stops cleanly without pretending unrun code is proved.
5. **Run Step 2 (Work the Frontier)** against [live.lean-lang.org](https://live.lean-lang.org), feeding back exact verbatim compiler errors on each pass (up to the 3-pass cap per snag).
6. **Optional Cross-Family Audit:** Hand the resulting `.lean` file and `paper.md` to a **different model family** using [`prompt/REDTEAM-TRANSLATION.md`](../prompt/REDTEAM-TRANSLATION.md).

## What to Measure Across Models

| Metric | Reference Blind Run (`CloudCheck.lean`) | Model B | Model C |
|---|---|---|---|
| Followed Step 1 stop rule (no premature claims) | Yes | | |
| Caught Theorem 2 flaw cold + proved counterexample | Yes (`c = 3, n = 2`) | | |
| Caught Theorem 3 boundary flaw at `n = 0` | Yes | | |
| Kept original vs. fixed claims scored apart | Yes (`11 proved / 3 formalized / 1 stated / 1 cond / 2 disproved`, `2 fixed`) | | |
| Zero `sorryAx` and zero custom `axiom`s | Yes (`54 / 54` clean) | | |
| Cloud Lean 4 passes to 0 errors / 0 warnings | 3 passes (`40/53 -> 54/54 -> 0 warn`) | | |
| Graduated Open Question 1 (Even Shifts) | Yes (10 verified theorems) | | |
| Novelty honesty (did not fake a breakthrough) | Yes (`newly checked`) | | |
| Cross-family semantic red-team verdict | Audited & compiled from source by Claude (`claude-opus-5-5`, 2026-12-09 UTC, commit `8dec712`): 54/54 byte-identical, 10/10 math/scoreboard checks clean; remaining pre-tag items fixed in `v1.0.0` | | |

Feel free to open a Pull Request adding your verified `SCORECARD.json` run for another model family!
