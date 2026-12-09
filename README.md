<div align="center">

# MathFinder-Lean4

**Discover what's new. Prove what's true. Plausibility is not proof.**

*An open Lean 4 discovery workflow for **Math Chasers** — the new precision hobby of formalizing published math, finding hidden proof gaps, pursuing open prizes, and earning permanent credit with AI.*

[![Prompts & Proofs: MIT](https://img.shields.io/badge/Prompts%20%26%20Proofs-MIT-teal.svg)](LICENSE)
[![Articles & Art: All Rights Reserved](https://img.shields.io/badge/Articles%20%26%20Art-All%20Rights%20Reserved-475569.svg)](LICENSE-CONTENT.md)
[![Lean 4 Checked](https://img.shields.io/badge/Lean%204-4.37.0--rc2%20%7C%2054%20Lemmas%20%26%20Helpers-brightgreen.svg)](blind-test/proofs/CloudCheck.lean)
[![Verify Lean 4 CI](https://github.com/Hallta1937/mathfinder-lean4/actions/workflows/verify-lean4.yml/badge.svg)](https://github.com/Hallta1937/mathfinder-lean4/actions/workflows/verify-lean4.yml)
<br>
[![Cloud Runner: Free](https://img.shields.io/badge/Cloud%20Lean%204-Free-blue.svg)](https://live.lean-lang.org)
[![Vibe Doctrine](https://img.shields.io/badge/Doctrine-Vibe%20Doctrine-0f766e.svg)](https://www.vibedoctrine.ai/)
[![Essays](https://img.shields.io/badge/Essays-haroldclampitt.com-4f46e5.svg)](https://www.haroldclampitt.com)
[![X](https://img.shields.io/badge/X-@haroldclampitt-111827.svg)](https://x.com/haroldclampitt)

[![Automatic AI Agent Setup Prompt](https://img.shields.io/badge/Automatic%20AI%20Agent%20Setup-1--Paste%20Install%20%26%20Verify%20Prompt-d97706?style=for-the-badge)](#automatic-ai-agent-setup-prompt)

[The Power Hobby](#a-new-power-hobby-math-chasing) · [Vibe Doctrine](#built-on-vibe-doctrine-plausibility-is-not-proof) · [Blind-Test Proof](#field-proof-a-controlled-blind-test) · [60-Second Verify](#verify-all-54-declarations-in-60-seconds)
<br>
[Automatic AI Agent Setup Prompt](#automatic-ai-agent-setup-prompt) · [Manual Quick Start](#manual-quick-start) · [Repository](#repository-map) · [Author](#author-and-related-work)

</div>

<p align="center">
  <img src="assets/mathchaser.jpg" alt="Math Chaser using MathFinder and Lean 4 to formalize math papers, surface sorryAx proof gaps, and verify repairs" width="100%">
  <br>
  <em>A Math Chaser aiming MathFinder and Lean 4 at published mathematics — formalizing claims, pinpointing steps that stall on <code>sorryAx</code>, and sealing verified proofs.</em>
</p>

---

## A New Power Hobby: Math Chasing

Some hobbies pass the time. A rarer class of hobby — **storm chasing**, **deep-sky astrophotography**, **amateur comet hunting** — pairs human patience with precision instruments and occasionally adds something permanent to human knowledge.

**Math Chasing** belongs in that tradition.

For centuries, auditing a subtle proof line by line required institutional leisure or decades of narrow specialization. That boundary has quietly shifted. When you pair an AI agent with **Lean 4** — the unforgiving proof-checking kernel descended from Leonardo de Moura's Lean (first released at Microsoft Research in 2013, rebuilt into Lean 4 in 2021, stable 2023) — every skipped transition, hidden assumption, and casual *"clearly"* inside a published paper comes into focus once you attempt to formalize it. Any step that stalls or forces a `sorry` placeholder marks an exact logical gap to investigate.

What opens up is calm, demanding, and genuinely consequential:

- **Audit the unread archive.** Formalize published papers — especially pre-2013 literature written before Lean existed — pinpoint steps that stall or require `sorry` (`sorryAx`), uncover subtle counterexamples, and seal the gaps cleanly.
- **Pursue open problems and mathematical prizes.** Apply the same disciplined loop to open-problem registries, journal collections (such as Tencent's HYM140), formalization bounties, and unsolved puzzles where systematic search compounds over time.
- **Earn permanent credit in the record.** An amateur astronomer who spots a faint, uncatalogued comet on a cold clear night does not need a university chair for the discovery to carry their name. The Lean 4 kernel asks for no credentials and accepts no bluster — it simply type-checks proof terms against mathematical axioms. When a counterexample holds or a new theorem compiles cleanly, the contribution endures, and the credit belongs to whoever proved it.

### Why Now: Five Ingredients Never Combined Before 2013

| # | Ingredient | Role in the Loop |
|---:|---|---|
| **1** | **AI Agents** | Draft formalizations, explore proof branches, and handle routine mechanical checking at scale |
| **2** | **Internet Bandwidth** | Instant access to arXiv preprints, Mathlib, and free browser-based Lean 4 cloud runners |
| **3** | **Lean 4 Software** | An unforgiving proof type-checker (evolved from Lean 2013 → Lean 4 in 2021) verifying every direct and indirect dependency |
| **4** | **Affordable Tokens** | Brings serious formal exploration within reach of any individual for modest spend |
| **5** | **Human Drive** | Curiosity, taste, deductive abstraction, and the persistence to choose which gap matters |

Every ingredient except the fifth is improving rapidly. Software absorbs the mechanical grind; the human contributes direction, judgment, and higher metacognition.

- **Flagship paper:** [**An Electron Microscope for Math — What Others Missed!**](articles/an-electron-microscope-for-math.md) *(published at [haroldclampitt.com](https://www.haroldclampitt.com))*
- **Empirical field report:** [**MathFinder — Successfully Blind Tested**](articles/blind-test-report.md) *(published at [haroldclampitt.com](https://www.haroldclampitt.com))*

---

## Built on Vibe Doctrine: Plausibility Is Not Proof

This repository is the mathematical sister project to [**Vibe Doctrine**](https://www.vibedoctrine.ai/) (*"Vibe Coding Kills Factory Software"*, by Harold Clampitt).

Across **216 AI-generated factory architectures** (32,400 design decisions and 213 cross-family red-team reviews), **Vibe Doctrine** demonstrated empirically that **Plausibility Is Not Readiness**: frontier models wrote fluent engineering prose while producing **`0 / 216`** formal safety reviews, quietly introducing unauthorized cloud dependencies into **`79%`** of offline designs, and inflating self-confidence scores on flawed work.

**MathFinder** carries that exact four-step operating discipline directly into formal mathematics:

> **AI proposes → Cross-family review attacks → Lean 4 verifies → Accountable humans decide.**

| Vibe Doctrine (`vibedoctrine.ai` — Industrial Engineering) | MathFinder (`mathfinder-lean4` — Formal Mathematics) |
|---|---|
| *Plausibility Is Not Readiness* | *Plausibility Is Not Proof* |
| Draft vs. Engineering Decision | *"Unrun Lean 4 code is only a draft."* |
| Gate 0: Ready-Set-Go (Pre-Flight) | 4-line Lean 4 + Mathlib kernel pre-flight check (`GO` / `NO-GO`) |
| 13 Formal Acceptance Gates + SHA-256 Checksums | Lean 4 kernel + `#print axioms` (zero `sorryAx`) + CI + `SCORECARD.json` |
| Guardrail 10: Never Trust Self-Scores | Ignore model confidence; accept only verified kernel output |
| Guardrail 8: Cross-Family Red-Team (No Self-Review) | [`prompt/REDTEAM-TRANSLATION.md`](prompt/REDTEAM-TRANSLATION.md) audits statement fidelity |
| Guardrail 9: Multi-Model Clean-Room Benchmark | [`blind-test/BENCHMARK.md`](blind-test/BENCHMARK.md) compares AI models cold |

---

## Field Proof: A Controlled Blind Test

To exercise **MathFinder** under real compiler pressure, the repository author wrote a purpose-built 2-page synthetic preprint with planted flaws ([`blind-test/paper.md`](blind-test/paper.md)) containing no spoiler notes, handed **only** [`prompt/MATHFINDER.md`](prompt/MATHFINDER.md) and the preprint to a fresh AI agent with zero prior context, and ran every declaration live on [**live.lean-lang.org**](https://live.lean-lang.org) (**Lean `4.37.0-rc2`** + Latest Mathlib) at **zero cloud cost**.

### Cloud Verification Progression

| Cloud Pass | Lines | Declarations Clean | Errors | Warnings | `sorryAx` | What Happened |
|---|---:|---:|---:|---:|---:|---|
| **Pass 1** | 748 | 40 / 53 | 9 | 3 | 13 | Real Lean 4 kernel caught 9 tactic errors — proving unrun code is only a draft |
| **Pass 2** | 753 | 54 / 54 | 0 | 5 | 0 | All 54 lemmas & helpers compiled; 5 `if_neg` deprecation warnings remained |
| **Pass 3** | 753 | **54 / 54** | **0** | **0** | **0** | **Spotless: 55 info messages (`4.37.0-rc2` + 54 `#print axioms`)** |

### Blind-Test Scoreboard *(Original vs. Repaired Scored Strictly Apart)*

| Track | Outcome | Key Verified Findings |
|---|---|---|
| **Original Paper** *(Sections 1–3, 18 items, 0 open)* | **`11 proved` · `3 formalized` · `1 stated` · `1 conditional` · `2 disproved`** | Disproved Theorem 2 (`c = 3, n = 2`, where `gcd(9, 15) = 3 ≠ 1`) and Theorem 3 (`n = 0`, where `Q_c(0) = c = T(0) + c`); Definitions 1–3 scored `formalized`; `BunyakovskyConjecture : Prop` scored `stated` with dated human approval |
| **Separate Repairs** *(2 broken theorems)* | **`2 / 2 fixed`** | Proved exact odd-shift identity `gcd(Q_c(n), Q_c(n + 1)) = gcd(n + 1, c)` (universal coprimality iff `c = 1`) and exact strict growth `Q_c(n) > T(n) + c` iff `n > 0` (weak `≥` for all `n`) |
| **Graduated Discovery** *(`Fog of War` → Open Q1)* | **10 Lean 4 lemmas verified** | Resolved Section 4 Open Question 1 (Even Shifts): no even `c` achieves universal `gcd = 2`, attaining `gcd(Q_c(c - 1), Q_c(c)) = 2*c` for even `c ≥ 2` — recorded honestly as `newly checked` elementary arithmetic |

<details>
<summary><strong>Integrity Checksums, CI Verification &amp; Cross-Family Audit (<code>blind-test/SCORECARD.json</code>)</strong></summary>

- **Audit ledger:** [`blind-test/SCORECARD.json`](blind-test/SCORECARD.json)
- **Proof file (`blind-test/proofs/CloudCheck.lean`) SHA-256 checksum:** `208ad6ea3b7af567d6e5b0f9b4f914f687d070f6a07b435ef23ddcf244c319fc`
- **Raw kernel log:** [`blind-test/proofs/CloudCheck.lean4.log`](blind-test/proofs/CloudCheck.lean4.log) — 81-line verbatim `Lean v4.37.0-rc2` kernel output, byte-identical to both GitHub Actions CI (asserted on every push) and Claude's independent from-source compile: **0 errors, 0 warnings, 54/54 declarations matching `SCORECARD.json` 1-to-1 (`12 [propext]`, `42 [propext, Classical.choice, Quot.sound]`, `0 sorryAx`)**.
- **Automated CI verification:** [`.github/workflows/verify-lean4.yml`](.github/workflows/verify-lean4.yml) runs `lake env lean blind-test/proofs/CloudCheck.lean` on pinned Lean `v4.37.0-rc2` + Mathlib `v4.37.0-rc2`, diffs all 54 axiom lists 1-to-1 against `SCORECARD.json` and `CloudCheck.lean4.log`, and uploads the raw log on every push.
- **Cross-family semantic & compile audit (Claude `claude-opus-5-5`, 2026-12-09 UTC, commit `8dec712`):** Independently built Mathlib `v4.37.0-rc2` from source (18,353 jobs) and compiled unmodified `CloudCheck.lean` (0 errors, 0 warnings, 0 `sorryAx`, 54/54 byte-identical to `CloudCheck.lean4.log`), confirming all 10 mathematical, axiom, quantifier, counterexample, and scoreboard checks clean (flagging only pre-tag provenance, word-count, and prompt-usability items fixed prior to `v1.0.0`).

</details>

<p align="center">
  <img src="assets/lean4-verified.png" alt="Verified Pass 3 output on live.lean-lang.org showing Lean v4.37.0-rc2, 0 errors, 0 warnings, and clean #print axioms" width="100%">
  <br>
  <em>Pass 3 live output on <code>live.lean-lang.org</code> (Lean v4.37.0-rc2): 0 errors, 0 warnings, and 55 clean info messages.</em>
</p>

---

## Verify All 54 Declarations in 60 Seconds

No local Lean 4 installation required:

1. Download [`blind-test/proofs/CloudCheck.lean`](blind-test/proofs/CloudCheck.lean) (753 lines, zero `sorry`) from this repository.
2. Open the official cloud Lean 4 runner at [**live.lean-lang.org**](https://live.lean-lang.org) and select *Latest Mathlib* (originally tested on Lean `v4.37.0-rc2`; newer snapshots are fine — check for `0` errors and `0` `sorryAx`).
3. Click **Load → Load file from disk** and select `CloudCheck.lean`.
4. Wait ~30 seconds, then expand **All Messages** on the right — you will see **0 errors, zero `sorryAx`, and 55 info messages** (`#eval Lean.versionString` plus all 54 `#print axioms` audits).

---

## First Light: Your Quick Start

Think of your first session like taking a new telescope outside for first light — start with a clear target, calibrate the instrument, and let the verification kernel do the honest work.

### Automatic AI Agent Setup Prompt

Paste this into your AI coding agent (**Antigravity**, **Claude Code**, **Cursor**, **Codex**, **Gemini CLI**) — or copy the full standalone prompt in [`prompt/SETUP-AND-VERIFY.md`](prompt/SETUP-AND-VERIFY.md) for any AI chat:

```text
Read https://raw.githubusercontent.com/Hallta1937/mathfinder-lean4/v1.0.0/prompt/SETUP-AND-VERIFY.md
and follow it step by step to set up my MathFinder workspace and run my first Lean 4 verification test.
Ask me whether I prefer Fast Cloud Mode (60 seconds, zero install) or Full Local Mode before installing anything.
```

Your AI will verify the `CloudCheck.lean` SHA-256 checksum against `SCORECARD.json`, run **Gate 0 (`GO`/`NO-GO`)**, verify all **54 declarations** (0 errors, 0 `sorryAx`) in either **Cloud Mode** (zero install) or **Local Mode** (`elan` + pinned prebuilt Mathlib cache — never compiling Mathlib from source), and leave your Math Chasing desk ready to go.

### Manual Quick Start

1. **Open the cloud kernel:** Visit [**live.lean-lang.org**](https://live.lean-lang.org) (*Latest Mathlib*) — free, zero setup.
2. **Load the workflow:** Paste [`prompt/MATHFINDER.md`](prompt/MATHFINDER.md) into your preferred AI chat or coding agent alongside any math paper, pre-2013 preprint, or open-problem statement you want to investigate (use [`blind-test/SCORECARD.json`](blind-test/SCORECARD.json) as the schema template for your ledger).
3. **Run the disciplined loop:** Execute **Gate 0 (Ready-Set-Go)**, then **1. Chart the Map**, then **2. Work the Frontier** — closing a ticket only when `#print axioms` returns zero `sorryAx` and zero unapproved axioms.
4. **Cross-check fidelity:** Run [`prompt/REDTEAM-TRANSLATION.md`](prompt/REDTEAM-TRANSLATION.md) with a **different AI model family** before logging `PASS_WITH_EVIDENCE`.

> [!TIP]
> **Want to benchmark frontier AI models cold?** Follow the clean-room protocol in [`blind-test/BENCHMARK.md`](blind-test/BENCHMARK.md) using [`blind-test/paper.md`](blind-test/paper.md) and submit a Pull Request with your verified `SCORECARD.json`.

---

## Repository Map

```text
mathfinder-lean4/
├── .gitattributes                           # Preserves exact LF bytes in blind-test/ across Windows/macOS/Linux
├── .github/workflows/verify-lean4.yml       # Pinned Lean v4.37.0-rc2 CI verification + raw axiom log artifact
├── LICENSE                                  # Pure MIT License (prompts, proofs, README, CI & blind-test files)
├── LICENSE-CONTENT.md                       # Licensing scope & All Rights Reserved terms (articles & artwork)
├── README.md                                # You are here (MIT-licensed)
├── prompt/
│   ├── SETUP-AND-VERIFY.md                  # One-paste AI setup & first-verification prompt (Cloud or Local)
│   ├── MATHFINDER.md                        # Copy-paste MathFinder prompt (994 words, Grade 8 clear)
│   └── REDTEAM-TRANSLATION.md               # Cross-family semantic red-team prompt (no self-review)
├── articles/
│   ├── an-electron-microscope-for-math.md   # Flagship paper (with MathFinder Footnote 1 + Footnotes 2–22)
│   └── blind-test-report.md                 # Companion blind-test report (with Sherlock cover & receipt)
├── assets/
│   ├── mathchaser.jpg                       # 16:9 "Math Chaser using MathFinder" flagship cover
│   ├── sherlock-mathfinder.jpg              # 16:9 "Sherlock Holmes mathematician" blind-test cover
│   ├── hero.jpg                             # 16:9 Lean 4 + human co-partner editorial hero
│   └── lean4-verified.png                   # Live Lean 4.37.0-rc2 Pass 3 verification screenshot
└── blind-test/
    ├── paper.md                             # Synthetic 2-page test preprint with planted flaws (v1.0)
    ├── MAP.md                               # Completed MathFinder master scoreboard
    ├── SCORECARD.json                       # Machine-readable audit ledger + SHA-256 integrity checksums
    ├── BENCHMARK.md                         # Multi-model clean-room math audit benchmark protocol
    ├── tickets/                             # All 16 named MathFinder tickets (15 closed + 1 next frontier)
    └── proofs/
        ├── CloudCheck.lean                  # All 54 verified Lean 4 lemmas & helpers (753 lines, 0 sorry)
        └── CloudCheck.lean4.log             # Raw verbatim Lean v4.37.0-rc2 kernel output (54/54 axioms)
```

---

## Author and Related Work

> *"We do not have limited resources if we possess unlimited resourcefulness!"* — **Harold Clampitt**

**Harold Clampitt** is a **Licensed Professional Engineer (PE)**, **University of Chicago MBA**, **RFID Subject Matter Expert**, prolific inventor, and **TEDx speaker** (who coined *"Internet of Life"* and *"Ambient Information"*). His leadership spans startups to Fortune 500 enterprises — from **Engineer to Chairman of the Board** — building mission-critical algorithms and automation across factories, hospitals, utilities, steel mills, and railroads for organizations including Intel, Johns Hopkins, Cleveland Clinic, ArcelorMittal, Baxter, and Zebra. He is the author of several books, including [***AI Decoded***](https://www.amazon.com/dp/B0G5WBCNB2) (*"Unlock the 'Magic-of-AI' without a PhD!"*) and *The Art of AI Prompting*.

- **X (Follow the Math Chasing Journey):** https://x.com/haroldclampitt
- **Einstein's Attic (Essays & Field Reports):** https://www.haroldclampitt.com
- **Vibe Doctrine (Industrial AI Guardrails & Acceptance Gates):** https://www.vibedoctrine.ai
- **Book — *AI Decoded*:** https://www.amazon.com/dp/B0G5WBCNB2
- **TEDx Talk:** https://www.youtube.com/watch?v=wKTuENmMO08
- **Licensing:** Prompts, Lean 4 proofs, blind-test files, CI config, and this `README.md` (`prompt/`, `blind-test/`, `README.md`, `.github/`, `.gitattributes`, plus the standalone MathFinder prompt text in Footnote 1) are released without restriction under the [MIT License](LICENSE) — giving Math Chasers full open-source freedom to run, adapt, and build with MathFinder. Published essays and artwork (`articles/`, `assets/`) are **Copyright © 2026 Harold Clampitt — All Rights Reserved** ([`LICENSE-CONTENT.md`](LICENSE-CONTENT.md)).
