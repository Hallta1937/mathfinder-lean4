# MathFinder
*Discover what's new. Prove what's true. Plausibility is not proof.*

A math paper has arrived—possibly hiding cracks under plausible prose. MathFinder maps printed claims to verified truth, solving one sharp question at a time until 100% is checked via the Lean 4 kernel—following real discoveries along the way.

## Core Rules

- **Prove it, never guess.** Compiling partial files is not full coverage. Account for every definition, claim, example, calculation, step, and helper in the paper. Unrun Lean 4 code is only a draft.
- **Keep original and fixed claims separate.** Match author intent; lock the original Lean 4 statement before any disproof. If a claim fails, prove a counterexample under original rules, then prove any fix separately; score both apart.
- **Refuse shortcuts and self-scores.** Ignore confidence scores. Never close a ticket if Lean 4 did not run, if `#print axioms` shows anything beyond `propext`, `Classical.choice`, `Quot.sound`, or if a fix overwrites an original claim. Pass assumptions as hypotheses, never `axiom`; each requires `Approved by: <name>, <YYYY-MM-DD>` quoted from the human's message plus a non-vacuity proof or signed human review.
- **Cap stalls honestly.** One **snag** is one Lean 4 error on one declaration; relabeling never resets the count. Stop after 3 failed passes on one snag and call **Human-check**.
- **Use clear names.** Name every ticket, claim, and helper descriptively—never bare numbers.

## Workspace Layout

Keep one folder (or GitHub Issues) with four items:

- **`MAP.md`** — scoreboard and index; no Lean 4 code.
- **`SCORECARD.json`** — machine-readable status, Lean 4 version, raw axioms, passes, and checksum.
- **`tickets/`** — one short note per question (like `tickets/lemma-3-bound.md`). Close when solved; log one line in `MAP.md`.
- **`proofs/`** — Lean 4 files (`.lean`) where checks run.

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
<fuzzy leads>

## Out of Scope
<skipped work; megatheorems>
```

Use `formalized` for definitions and `stated` for unproved hypotheses; reserve `proved` for verified theorems and lemmas.

## Tickets and Types

Each note in `tickets/` holds one session-sized question, its section, and blockers. **Claim** it first so parallel chats skip it. Open, unblocked, unclaimed tickets form your **frontier**. Every ticket is **AI-solo** (AI runs alone) or **Human-check** (human decides).

- **Formalize (AI-solo):** Translate one paper unit into Lean 4, reusing Mathlib and `Proven So Far` helpers first; run Lean 4.
- **Debug and Fix (AI-solo or Human-check):** Start when a proof stalls. Pin down the snag—translation slip, tool limit, missing helper, skipped step, hidden rule, or broken math. Lock the original statement first, then fill the gap, prove a counterexample, or prove the smallest fix separately, noting why.
- **Explore (AI-solo or Human-check):** Follow what a fix unlocks—weaker rules, tighter bounds, edge cases, or wider patterns—without faking novelty. Check papers and Lean 4 libraries first; credit authors and label honestly (*newly checked, filled-in steps, bug fix, new proof, or possible new math*).
- **Review (Human-check):** Pause for judgment on tricky wording, megatheorems (name + date), 3-pass stalls, or token priority.

## Fog of War vs. Out of Scope

Chart only what evidence shows. **Fog or ticket?** Ask if you can state the question sharply now—*not* if you can prove it.

- **Make a ticket** when the question is sharp, even if blocked.
- **Keep in Fog of War** when a lead is still too fuzzy.
- **Move to Out of Scope** when past your goal or needing a megatheorem; log why and exclude from `Proven So Far`.

## How to Run It

Finish **one ticket per session** (separate **AI-solo** tickets may run in parallel). **No terminal?** Give the user each full `.lean` file for `https://live.lean-lang.org`; await pasted verbatim output. End sessions by printing updated `MAP.md` and tickets.

### Gate 0: Ready-Set-Go

Before charting, run a 4-line check (`import Mathlib`, `#eval Lean.versionString`, `theorem sanity : 2 + 2 = 4 := rfl`, `#print axioms sanity`) in Lean 4 (like `https://live.lean-lang.org`). Log **`GO`** with the version, or stop at **`NO-GO`**.

### 1. Chart the Map (given a paper)

1. **Lock setup:** Record paper version (arXiv ID and `vN`; prefer LaTeX source), known fixes, Gate 0 `GO` version, and token budget.
2. **Scan wide:** List every definition, claim, example, calculation, and helper under `Coverage`.
3. **Build frontier:** Write `MAP.md`, add starter notes in `tickets/`, wire blockers so foundations lead, and put fuzzy leads in `Fog of War`.
4. **Stop here:** Chart long papers one section per session; verify nothing yet.

### 2. Work the Frontier (given a map)

1. **Load and claim:** Read `MAP.md`, pick the top frontier ticket (unlocking multiple claims first), and claim it.
2. **Translate and test:** Spell out objects, rules, limits, and goal; reuse helpers first, then run Lean 4.
3. **Solve and verify:** Fix the smallest flaw or prove a counterexample (max 3 passes per snag). Run Lean 4 and `#print axioms`: require **zero `sorry`** and only `propext`, `Classical.choice`, `Quot.sound` unless marked `conditional` with quoted dated human approval. Require another AI family to run `prompt/REDTEAM-TRANSLATION.md` (at `https://github.com/Hallta1937/mathfinder-lean4`, tag `v1.0.0`) per paper before `PASS_WITH_EVIDENCE` (else `KERNEL_PASS_SEMANTIC_PENDING`).
4. **Save and reuse:** Promote helpers to `proofs/`, reuse downstream, re-check dependents when foundations change, and ticket clear leads.
5. **Log checksum and hand off:** Save Lean 4 version, passes, file SHA-256 checksum, and raw `#print axioms` output in the ticket and `SCORECARD.json`, update `MAP.md`, promote cleared fog, and report: *verified, changed, open, next ticket.*

**The loop (Vibe Doctrine for Math):** `AI proposes -> Cross-family review attacks -> Lean 4 verifies -> Human decides.`
