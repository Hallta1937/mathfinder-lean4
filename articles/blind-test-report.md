# MathFinder — Successfully Blind Tested

*A companion field report to [“An Electron Microscope for Math — What Others Missed!”](an-electron-microscope-for-math.md) and our empirical research at [Vibe Doctrine](https://www.vibedoctrine.ai/) · Published on [www.haroldclampitt.com](https://www.haroldclampitt.com) (December 8, 2026)*

![Sherlock Holmes mathematician inspecting hidden cracks in a math paper with MathFinder and Lean 4 showing 54 verified declarations](../assets/sherlock-mathfinder.jpg)

A good prompt looks impressive on paper. A **great** prompt survives first contact with an unforgiving proof-checking kernel.

Our industrial AI research at [Vibe Doctrine](https://www.vibedoctrine.ai/) proved one stubborn lesson across 216 factory software architectures: **plausibility is not readiness**. AI models wrote fluent engineering prose while skipping formal safety gates. **MathFinder** applies that exact operating doctrine to mathematics—turning curious readers into **Math Chasers** who use **Lean 4** as a non-negotiable acceptance gate.

To exercise every rule in the workflow under real compiler pressure, we ran a controlled synthetic blind test—no local Lean 4 install, no disk thrashing, and zero dollars in cloud compute. Every proof ran live on the official public **Lean 4** web runner ([live.lean-lang.org](https://live.lean-lang.org), running **Lean 4.37.0-rc2** with Latest Mathlib) and is independently re-checked by GitHub Actions CI. All files, prompts, tickets, and proofs sit in our repository at [Hallta1937/mathfinder-lean4](https://github.com/Hallta1937/mathfinder-lean4).

## How We Kept the Test Honest

Borrowing the clean-room audit discipline from Vibe Doctrine, we set three strict rules before launching a single prompt:

- **Purpose-built synthetic paper, no spoiler notes:** The repository author wrote a 2-page synthetic test preprint (*On Shifted Triangular Forms, Modular Barriers, and Consecutive Coprimality*, Version 1.0, [`blind-test/paper.md`](../blind-test/paper.md)) with planted flaws (using ordinary textbook phrases like "it is easy to see" rather than spoiler annotations). We handed **only** [`prompt/MATHFINDER.md`](../prompt/MATHFINDER.md) and that preprint to a fresh AI agent with zero memory of how the paper was written or which claims were broken.
- **Real Lean 4 kernel or it does not count:** Following MathFinder's Core Rule #1 ("Unrun Lean 4 code is only a draft"), the blind agent could not mark anything `proved`, `fixed`, or `disproved` until the real cloud Lean 4 kernel type-checked it and ran `#print axioms` on every declaration to rule out hidden `sorryAx` dependencies.
- **Separate scoreboards:** Original claims and repaired claims had to be scored strictly apart—never quietly rewriting a broken theorem and pretending the original passed—and definitions (`formalized`) and unproved hypotheses (`stated`) are scored separately from `proved` theorems.

## Charting the Map Without Spoiler Notes

Before writing a single line of Lean 4 code, we ran a Gate 0 pre-flight sanity check on [live.lean-lang.org](https://live.lean-lang.org) (`GO` on Lean 4.37.0-rc2), and the blind agent executed MathFinder's **Chart the Map** phase and stopped cleanly:

- Built [`blind-test/MAP.md`](../blind-test/MAP.md) with **18 explicit coverage rows** accounting for every definition, example calculation, lemma, proof step, theorem, and remark in the paper.
- Created **12 named starter notes** inside [`blind-test/tickets/`](../blind-test/tickets/), wired blocking dependencies so foundational definitions led the frontier, and created a `Human-check` review ticket for **Bunyakovsky's Conjecture** (a famous unproven conjecture cited in Remark 1) so it stayed strictly out of scope as a dated human-approved open assumption.
- Flagged suspicious hand-waving in **Theorem 2** and **Theorem 3** to test under Lean 4's kernel—without jumping to conclusions before running the compiler.
- Logged the paper's two Section 4 Open Questions into **Fog of War**—and added a third research lead of its own on higher-modulus prime barriers (primes `p >= 5`).

## Three Real Passes Against Cloud Lean 4

This is where honest engineering shines. The blind agent drafted a complete, self-contained **Lean 4** file ([`blind-test/proofs/CloudCheck.lean`](../blind-test/proofs/CloudCheck.lean), zero `sorry`) and we ran it live on [live.lean-lang.org](https://live.lean-lang.org):

- **Pass 1 (748 lines, 53 declarations):** **40 of 53 declarations compiled cleanly** on the very first blind try with only standard Lean 4 axioms. The real Lean 4.37.0-rc2 kernel caught **9 genuine tactic bugs** (such as a rewrite touching inside a `.gcd` expression and an `omega` call needing an explicit hypothesis rewrite) plus **3 linter warnings**. Thirteen downstream declarations therefore surfaced **`sorryAx`**—proving why inspecting transitive axioms matters far more than checking whether a file finishes compiling.
- **Pass 2 (753 lines, 54 declarations):** After feeding the exact verbatim compiler errors back to the blind agent, **all 54 declarations compiled with 0 errors and zero `sorryAx`**, leaving just **5 minor deprecation warnings** (`if_neg` replaced by `ite_eq_right` in Lean 4.37.0-rc2).
- **Pass 3 (753 lines, 54 declarations):** **0 errors. 0 warnings. 55 clean info messages** (`#eval Lean.versionString = "4.37.0-rc2"` plus **54 of 54 `#print axioms` checks**).

Every single one of the 54 lemmas and helpers depended exclusively on Lean 4's standard mathematical foundations—with **zero `sorryAx`** and **zero custom axioms**. The SHA-256 integrity checksum and per-declaration audit live in [`blind-test/SCORECARD.json`](../blind-test/SCORECARD.json), and GitHub Actions (`.github/workflows/verify-lean4.yml`) independently re-runs `CloudCheck.lean` on pinned Lean `v4.37.0-rc2` to publish the raw kernel log automatically.

![Verified Pass 3 output on live.lean-lang.org showing Lean v4.37.0-rc2, 0 errors, 0 warnings, and 55 clean info messages](../assets/lean4-verified.png)

## What the Blind Agent Found

Scoring the original paper strictly apart from repairs—and separating definitions and stated hypotheses from proved theorems—all 18 items in Sections 1–3 were resolved (`0 open`):

- **11 proved:** Example 1's 6 distinct baseline evaluations (`Q_5(3)` appears twice in `paper.md`) and odd/3-free checks, Lemma 1 (`2*T(n) = n*(n + 1)`), Lemma 2 (`Q_c(n) = 2*T(n) + c` and evenness of `Q_0`), Theorem 1(1) (odd-shift barrier), Theorem 1(2) (filling in the paper's hand-waved mod-3 step), both valid proof helpers inside Theorem 2, and Remark 1's unconditional arithmetic and integer polynomial irreducibility.
- **3 formalized:** Definitions 1–3 (`triangular`, `shiftedTriangular`, `IsThreeFree`).
- **1 stated:** Human-approved formal signature of `BunyakovskyConjecture : Prop` (dated approval recorded; zero custom `axiom` declarations).
- **1 conditional:** Remark 1's prime abundance theorem—proved strictly as a conditional implication taking `BunyakovskyConjecture : Prop` as an explicit parameter.
- **2 disproved:** First, **Original Theorem 2 (Consecutive Coprimality)** claimed `gcd(Q_c(n), Q_c(n + 1)) = 1` for every odd `c >= 1` and every `n`. The blind agent proved this false in Lean 4 with the concrete counterexample **`c = 3, n = 2`**, where `Q_3(2) = 9` and `Q_3(3) = 15`, giving `gcd(9, 15) = 3 != 1`. Second, **Original Theorem 3 (Strict Growth)** claimed `Q_c(n) > T(n) + c` for all natural numbers `n` by saying "triangular numbers are positive." Under Section 1's own definition (`N = {0, 1, 2, ...}` with `T(0) = 0`), the blind agent proved it fails at **`n = 0`**, where `Q_c(0) = c = T(0) + c`.

## Separate Repairs and New Discoveries

Both broken theorems were repaired separately (`2 / 2 fixed`), and one open question graduated straight out of `Fog of War`:

- **Fixed Theorem 2:** Instead of settling for a narrow patch, the blind agent proved the **exact identity** for every odd `c`: `gcd(Q_c(n), Q_c(n + 1)) = gcd(n + 1, c)`. From that, it proved two clean characterizations: consecutive values are coprime **if and only if** `gcd(n + 1, c) = 1`, and universal consecutive coprimality across all `n` holds **if and only if `c = 1`**.
- **Fixed Theorem 3:** Proved both the exact strict-growth criterion (`Q_c(n) > T(n) + c` if and only if `n > 0`) and the unconditional weak bound (`Q_c(n) >= T(n) + c` for all `n` in `N`).
- **Graduated Discovery — Open Question 1 (Even Shifts):** Once Theorem 2's odd-shift mechanics were locked down, the blind agent promoted Section 4 Open Question 1 into a sharp `Explore` ticket and proved **10 Lean 4 lemmas** resolving it completely. For any even shift `c = 2*k`, `2` always divides the consecutive GCD (so consecutive values are **never** coprime) and `gcd(Q_2k(n), Q_2k(n + 1)) = 2 * gcd(T(n) + k, n + 1)`. A neat parity split governs all `n`: the GCD equals `gcd(c, 2*(n + 1))` when `n` is even, and `gcd(c + n + 1, 2*(n + 1))` when `n` is odd. In a clean contrast with the odd case—where `c = 1` stays at the minimum possible GCD (`1`) for every `n`—**no even `c`** ever achieves the minimum possible GCD (`2`) for all `n`: every even `c >= 2` attains `gcd(Q_c(c - 1), Q_c(c)) = 2*c`.

Just as importantly, the blind agent obeyed MathFinder's honesty rule: after checking Mathlib and online references, it labeled these results **newly checked elementary arithmetic** rather than manufacturing hype around a fake breakthrough, and queued **Open Question 2 (Wider Steps `k >= 2`)** as the next frontier ticket.

## What This Proves and What Comes Next

Let us be Warren-Buffett honest about what this controlled blind run establishes:

- **What it shows:** In a single-run controlled test on an author-written synthetic paper with planted flaws, an unhinted AI guided by MathFinder organized a clean multi-ticket workspace, caught both planted flaws with Lean 4 counterexamples, proved sharper exact repairs, kept original and fixed scores strictly apart, respected a human-check boundary on an open conjecture, iterated cleanly through real compiler errors, and passed **54 out of 54 Lean 4 declarations** (including helpers) on a free cloud Lean 4 kernel with zero `sorryAx` and zero local installs. Both GitHub Actions CI and an independent cross-family compile and semantic audit by Claude (`claude-opus-5-5`, 2026-12-09 UTC, commit `8dec712`) reproduced all 54 declarations byte-identically (0 errors, 0 warnings, 0 `sorryAx`) with 10/10 mathematical, axiom, and scoreboard checks clean (flagging only pre-tag provenance items fixed prior to `v1.0.0`).
- **What it does not prove yet:** This was one controlled 2-page synthetic preprint authored alongside the prompt (and intermediate Pass 1/2 drafts and raw agent chat transcripts were not retained in the repo)—not a multi-paper empirical benchmark on live research literature. The real frontier begins when *you* aim MathFinder at published arXiv papers you care about, double-check statement translations with a second model family using [`prompt/REDTEAM-TRANSLATION.md`](../prompt/REDTEAM-TRANSLATION.md), or benchmark multiple frontier models side by side using [`blind-test/BENCHMARK.md`](../blind-test/BENCHMARK.md).

## Verify All 54 Declarations Yourself

You can watch Lean 4 type-check every single declaration with your own eyes for free, with zero local installs:

1. Download [`CloudCheck.lean`](../blind-test/proofs/CloudCheck.lean) (753 lines, zero `sorry`) from our GitHub repository at [Hallta1937/mathfinder-lean4](https://github.com/Hallta1937/mathfinder-lean4).
2. Open the official cloud Lean 4 runner at [live.lean-lang.org](https://live.lean-lang.org) and select *Latest Mathlib* (originally tested on Lean `v4.37.0-rc2`; newer snapshots may print harmless deprecation warnings, while errors and `sorryAx` must remain `0`).
3. Click **Load -> Load file from disk** and select `CloudCheck.lean`.
4. Wait about 30 seconds for the cloud kernel to finish, then expand **All Messages** on the right. You will see **0 errors, zero `sorryAx`, and 55 info messages** (`#eval Lean.versionString` plus all 54 `#print axioms` audits).

Math is becoming an open frontier for disciplined amateurs—and with **MathFinder**, your favorite AI, and a free cloud **Lean 4** window, you do not need a giant lab to become a Math Chaser, verify subtle proofs, and build lasting discoveries.
