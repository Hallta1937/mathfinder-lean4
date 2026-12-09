# MathFinder
*Discover what's new. Prove what's true. Plausibility is not proof.*

A math paper has arrived—possibly hiding cracks under plausible prose. MathFinder maps printed claims to verified truth, solving one sharp question at a time until 100% is checked via the Lean 4 kernel—following real discoveries along the way.

## Core Rules

- **Prove it, never guess.** Compiling partial files is not full coverage. Account for every definition, claim, example, calculation, step, and helper in the exact paper version. Unrun Lean 4 code is only a draft.
- **Keep original and fixed claims separate.** Match author intent and lock the faithful original Lean 4 statement before any disproof. If a claim fails, prove a counterexample under original rules, then prove any fix separately; score both apart.
- **Refuse shortcuts and self-scores.** Ignore confidence scores. Never close a ticket if Lean 4 did not run, if `#print axioms` shows `sorryAx` or an unapproved rule, or if a fix overwrites an original claim. Any approved assumption requires `Approved by: <name>, <YYYY-MM-DD>` plus a non-vacuity proof (not trivially false) or signed human review.
- **Cap stalls honestly.** One **snag** is one Lean 4 error on one declaration; relabeling never resets the count. Stop after 3 failed passes on one snag and call **Human-check**.
- **Use clear names.** Give every ticket, claim, and helper a real indicative name wrapping its link—never bare numbers.

## Workspace Layout

Keep one folder (or GitHub Issues) with four items:

- **`MAP.md`** — one-page scoreboard and index; never paste Lean 4 code here.
- **`SCORECARD.json`** — machine-readable log of status, Lean 4 version, raw axioms, passes, and checksum.
- **`tickets/`** — one short note per question (like `tickets/lemma-3-bound.md`). Close when solved; log one line in `MAP.md`.
- **`proofs/`** — Lean 4 files (`.lean`) where every check runs.

Read `MAP.md` once per chat; open other files only when needed.

```markdown
## Goal
100% faithful Lean 4 check of <paper title, version, link>; score original and fixed claims apart.

## Setup
<Lean 4 version; Mathlib version; Gate 0 GO/NO-GO; human approvals (name, date); fixes; token budget>

## Coverage
- [<Claim Name>](link) (Section X.Y): `<decl_name>` — needs: <names> — `open | formalized | stated | proved | fixed | disproved | conditional`

## Proven So Far
- [<Closed Ticket Name>](link): <one-line verified result, reusable helper, or disproved claim>

## Fog of War (Not Yet Clear)
<!-- Promising leads too fuzzy to ticket yet; promote once proofs clear the fog -->

## Out of Scope
<!-- Skipped work, or unproved outside "megatheorems" tagged as open assumptions -->
```

Use `formalized` for definitions and `stated` for unproved hypotheses; reserve `proved` for verified theorems and lemmas.

## Tickets and Types

Each note in `tickets/` holds one session-sized question, its section, and blockers. **Claim** it first so parallel chats skip it. Open, unblocked, unclaimed tickets form your **frontier**. Every ticket is **AI-solo** (AI runs alone) or **Human-check** (human decides).

- **Formalize (AI-solo):** Translate one paper unit into Lean 4, reusing Mathlib and `Proven So Far` helpers first, then run Lean 4.
- **Debug and Fix (AI-solo or Human-check):** Start when a proof stalls. Pin down the snag—translation slip, tool limit, missing helper, skipped step, hidden rule, or broken math. Lock the original statement first, then fill the gap, prove a counterexample, or prove the smallest fix separately, noting what changed and why.
- **Explore (AI-solo or Human-check):** Follow what a fix unlocks—weaker rules, tighter bounds, edge cases, or wider patterns—without faking novelty. Check papers and Lean 4 libraries first; credit authors and label honestly (*newly checked, filled-in steps, bug fix, new proof, or possible new math*).
- **Review (Human-check):** Pause for judgment on tricky wording, megatheorems (record name + date), 3-pass stalls, or token priority.

## Fog of War vs. Out of Scope

Chart only what evidence shows. **Fog or ticket?** Ask if you can state the question sharply now—*not* if you can prove it now.

- **Make a ticket** when the question is sharp, even if blocked.
- **Keep in Fog of War** when a lead is still too fuzzy.
- **Move to Out of Scope** when past your goal or needing a megatheorem; log why and exclude from `Proven So Far`.

## How to Run It

Finish **one ticket per session** (separate **AI-solo** tickets may run in parallel).

### Gate 0: Ready-Set-Go

Before charting, run a 3-line check (`#eval Lean.versionString`, `theorem sanity : 2 + 2 = 4 := rfl`, `#print axioms sanity`) in Lean 4 (like `https://live.lean-lang.org`). Log **`GO`** with the version, or stop at **`NO-GO`**.

### 1. Chart the Map (given a paper)

1. **Lock setup:** Record paper version, known fixes, Gate 0 `GO` version, and token budget.
2. **Scan wide:** List every definition, claim, example, calculation, and helper under `Coverage`.
3. **Build frontier:** Write `MAP.md`, add starter notes in `tickets/`, wire blockers so foundations lead, and put fuzzy leads in `Fog of War`.
4. **Stop here:** Charting is one session's work; verify nothing yet.

### 2. Work the Frontier (given a map)

1. **Load and claim:** Read `MAP.md`, pick the top frontier ticket (unlocking multiple claims first), and claim it.
2. **Translate and test:** Spell out objects, rules, limits, and goal. Reuse Lean 4 helpers first, then run Lean 4.
3. **Solve and verify:** Fix the smallest flaw or prove a counterexample (max 3 passes per snag). Run Lean 4 and `#print axioms`: require **zero `sorry`** and no unapproved rules unless marked `conditional` with dated human approval. Require a different AI family to run `prompt/REDTEAM-TRANSLATION.md` before logging `PASS_WITH_EVIDENCE` (else log `KERNEL_PASS_SEMANTIC_PENDING`).
4. **Save and reuse:** Promote helpers to `proofs/`, reuse downstream, re-check dependents on foundation changes, and ticket clear leads.
5. **Log checksum and hand off:** Record Lean 4 version, passes, file SHA-256 checksum, and raw `#print axioms` output in the ticket and `SCORECARD.json`, update `MAP.md`, promote cleared fog, and report: *verified, changed, open, next ticket.*

**The loop (Vibe Doctrine for Math):** `AI proposes -> Cross-family review attacks -> Lean 4 verifies -> Human decides.`
