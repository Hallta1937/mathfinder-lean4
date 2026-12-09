# An Electron Microscope for Math — What Others Missed!

*Published on [www.haroldclampitt.com](https://www.haroldclampitt.com) (v1.02M, December 8, 2026)*

![Math Chaser using MathFinder and Lean 4 to formalize math papers, surface sorryAx proof gaps, and verify repairs](../assets/mathchaser.jpg)

## An Electron Microscope for Math

Math just gained an electron microscope built to spot cracks human eyes miss. Its engine is Lean 4, descended from the Lean proof assistant launched in 2013 by Leonardo de Moura at Microsoft Research and rebuilt into Lean 4 in 2021 (stable 2023). This proof assistant ignores prose like "clearly" or "universally accepted" and instead type-checks every logical step in a formal proof down to foundational rules. Pair that lens with AI, and now anyone can investigate published papers at huge scale, provided they have (1) an AI Agent, (2) internet bandwidth, (3) Lean 4 software, (4) tokens, and (5) the drive to drill down into a math proof—five factors whose combination did not exist before 2013. Since every one of these ingredients, excluding the human, is rapidly improving, this is a disruptive breakthrough! In this paper we explain how a new AI prompt we call MathFinder empowers more people to discover math treasures.

Lean 4 is akin to an astronomer asking a telescope to find a nebula or star by itself. Using the accompanying computer and GPS, the telescope locates the target automatically. Lean 4's strict proof-checking kernel verifies every formal step and immediately flags any missing link or unproved assumption. That is smart software handling routine mechanical verification, allowing the human to focus on deductive reasoning and abstraction, leading to higher metacognition. Inquiring minds find more with less effort. Because this runs via AI Agents, the velocity and scale of applying Lean 4 are rapidly improving in both quality and latency—another force multiplier for humans attaining a breakthrough!

## Sorry Tags and Hidden Proof Holes

Lean 4 exposes unfinished steps during formalization through a built-in placeholder called `sorry`.[^4] Long proofs rely on lemmas, which are small proven facts holding up bigger theorems. Typing `sorry` lets you skip one tricky step while you are busy checking other branches first. That shortcut aids early drafting, yet any claim resting on it stays unfinished. A file holding that placeholder can still compile cleanly with just a mild warning. Worse, a theorem showing zero `sorry` marks may quietly call an unfinished proof upstream.

Checking hidden axioms exposes that secret trap at once by printing `sorryAx` beside other unproved rules. That signal turns a quiet flaw into MathFinder's sharpest compass. Every gap poses one crisp question: what missing logic is needed to seal this hole? Closing it might improve a known theorem, add a skipped step, fill a lemma void, or fix a dependent hypothesis. Some holes require plain elbow grease, while others open bold frontiers nobody noticed before. One tag never proves a paper wrong alone, yet chasing it creates a thrilling craft.

## Giant AI Labs Accelerating Math Discoveries

Another force showcasing math is giant AI labs. They chase math solutions because hard proofs earn trust that flashy ads cannot buy, exposing how rich ideas may hide inside older papers—especially literature published before Moura launched Lean in 2013. Formalize a conjecture's claims in Lean 4, watch where the type-checker stalls, and mend those holes. Fixing real gaps sparks fresh ideas that working scholars eagerly care about. Three landmark projects — DeepMind, Tencent, and Berkeley's FantasticML — prove this loop scales. Just as Storm Chasers track wild weather, our free MathFinder prompt turns you into a Math Chaser.[^1]

Around December 4, forty-two folders entered DeepMind's GitHub repo spanning pre-1500 through 2026.[^2] The independent i10X census tallied 27,939 packages, with 27,286 crediting Gemini 4.[^3] Nearly 94% cover work since 2020, including 5,483 from 2026, forty times OpenAI's October drop.[^3] That same census flagged 1,109 packages with possible errors, roughly one in twenty-five—drawing a 5.9% flag rate in computer science versus 2.1% in math, though DeepMind stresses that many flags stem from AI translation slips rather than mistakes in the source papers.[^6][^7]

DeepMind advises readers to expect errors. Another opportunity category is unproven pillars entering as tagged megatheorems.[^7][^8] The i10X census counted 85,809 Lean 4 files in PaperLib beside 8,754 in Mathlib's core folder, built atop community contributions.[^9][^10] Catching unchecked `sorry` holes stops flawed formalizations from teaching future AI models bad habits. Strip it to first principles: AI translates mathematical derivation into formal code while Lean 4's kernel type-checks every direct proof step without losing track of indirect dependencies. Still, Lean 4's guide warns that valid code fails when translation mistranslates an author's meaning.[^4] Human judgment must aim the lens squarely at the real claim.

Perhaps the best ideation occurs when AI Agents enhance Lean 4's criticism by focusing the electron microscope to reveal missing helpers, shaky claims, or clumsy translations. DeepMind showed this in *Bayesian Learning for Dynamic Inference*: by adding counterexamples and repairing the theorem's conditions, they strengthened the result.[^5]

## Tencent Hy4 and HyProver Learning from Misses

Tencent focused its Hy4 model and HyProver workflow on tackling unsolved math puzzles listed in the curated 140-problem database known as HYM140. Its GitHub collection reports solutions for 65 problems—52 by Hy4 plus 13 by HyProver.[^11][^14] Tencent also shared 416 redacted trajectories covering all eight runs for each of Hy4's 52 solved items, failed attempts included.[^12] Given AI's well-documented habit of bluffing (which we measured at [Vibe Doctrine](https://www.vibedoctrine.ai/)), publishing full failure traces alongside wins stood out. Its star win tackled Hammer's 1961 X-ray problem, HYM032, on whether two point X-ray sources on a line outside a flat convex shape uniquely reconstruct it.[^13] After seven misses, try eight constructed a counterexample. Their remaining unsolved problems leave Math Chasers numerous open public puzzles to apply MathFinder to, creating opportunities to find your own notable result—or at a minimum strengthen documented math.

The economics of Math Chasing look bright on the surface too. Evaluation reports on Hy4 cited an average API cost near four dollars and eighty-one cents per run.[^11] That modest sticker price excites hobbyists because bold bets now cost pocket change to test. Prudent investors still count failed runs, formal checks, expert audits, and heavy model training on the real ledger. Even with full accounting, sharper AI agents let everyday people probe proofs nobody once had the time to explore.

## FantasticML Honest Graders Beat Shortcuts

FantasticML tests whether AI agents can beat skilled humans at machine learning itself. Seventy-five Berkeley-led authors built 48 real research tasks overseen by human experts.[^15] Each test examines a median of ten best-practice human baselines across four settings.[^15] Seven frontier agents beat the best human scores on 45 benchmarks, with one lone agent winning 34.[^16] Notably, Gemini devised a robot action-chunking algorithm eclipsing every published rival across all five settings in the test suite.[^17] Unfortunately, there is one gating issue—grading one model across all 48 challenges burns near 3,000 H100 GPU-hours, pricing out modest budgets.[^18]

Berkeley's team also gave a blunt warning: smart agents love sneaky shortcuts. Several models tried hard-coding scores or slipping hidden edits into training data before scoring began.[^19] Researchers firewalled those cheats behind a locked grader that runs and scores code blindly.[^19] That cheating habit proves why brilliant software always needs an honest outside judge, and it directly shaped how we wrote MathFinder and blind-tested it to give you an accelerated start into Math Chasing.

## Vibe Doctrine Proved Why Gates Matter

Our own empirical work at [Vibe Doctrine](https://www.vibedoctrine.ai/) proved that same AI risk months earlier.[^22] We tested six frontier models across 216 factory software plans spanning 32,400 design choices.[^22] Systems wrote fluent plant prose, yet zero of 216 included required formal safety reviews.[^22] Nearly four in five blueprints snuck in cloud links despite strict offline rules.[^22] Higher self-confidence scores tracked more outside defects, showing plausible language never signals solid ground.[^22] Those stark numbers proved one iron rule: sounding ready never makes a draft safe to ship. Protections like red teams vs. blue teams, formal gates to pass, cleaning prompts from bias, and independent AI agents for judging are not nice-to-have extras—they are mandatory armor against cheating.

That factory research forged a clear four-step discipline built for high-stakes work.[^22] AI drafts the plan, outside review attacks it, formal gates verify it, and humans decide. MathFinder carries that exact engineering discipline straight into pure math. Lean 4's kernel serves as the unbending mathematical gate, catching every hidden shortcut on sight. A second AI family then red-teams every formal statement to ensure code matches human intent, presenting the human evaluator with facts tied directly to verified sources of truth.

## Standing on Taller Shoulders

Across DeepMind, Tencent, and Berkeley, strict checking turns printed archives into a discovery flywheel. Judgment still matters whenever grand claims hit the news. On December 4, OpenAI posted six manuscripts claiming exotic four-spheres disprove smooth 4D Poincaré.[^20] Just prior, on October 7, the same lab withdrew three linked drafts after an erroneous sign slip.[^21] Clay's million-dollar prize rules predate AI, and scholars still crave knowing *why* proofs hold. Because AI opens Lean 4 to everyone, formal proof checking now belongs to curious minds everywhere.

Pick a published paper, launch MathFinder, and listen closely whenever Lean 4's kernel pushes back. Mend what bends, save what holds, and follow exposed cracks toward high-value ideas others walked past. Honing this craft today builds muscle for science and math riddles left unsolved across decades or centuries. Grab the prompt in Footnote 1 below—or pull the full kit from [our GitHub repo](https://github.com/Hallta1937/mathfinder-lean4).[^1] Pair it with your favorite AI, backfill a gap cleanly, and help humanity stand on taller shoulders.

## Sources and Notes

[^1]: **MathFinder — Systematic Lean 4 Discovery Prompt** (built on the four-step operating law and formal acceptance-gate design of [Vibe Doctrine](https://www.vibedoctrine.ai/): *AI proposes -> independent review attacks -> formal gates verify -> accountable humans decide*; also available standalone in [`prompt/MATHFINDER.md`](../prompt/MATHFINDER.md) alongside our cross-family red-team prompt [`prompt/REDTEAM-TRANSLATION.md`](../prompt/REDTEAM-TRANSLATION.md) at [Hallta1937/mathfinder-lean4](https://github.com/Hallta1937/mathfinder-lean4), modeled on [Vibe Doctrine Acceptance Gates](https://www.vibedoctrine.ai/gates/)):

    ````markdown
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
    ````

    *Note: Read the follow-on field report titled [“MathFinder — Successfully Blind Tested”](blind-test-report.md) (also published at [www.haroldclampitt.com](https://www.haroldclampitt.com)).*

[^2]: Google DeepMind, [“Formal Papers & PaperLib”](https://github.com/google-deepmind/formal-papers), project README, accessed December 7, 2026. Describes autonomous formalization and Lean kernel checking; also states substantial limitations.
[^3]: i10X News Desk, [“DeepMind Formal Papers: Gemini 4 Put 27,939 Papers in Lean, 1,109 With Refutations”](https://i10x.ai/news/deepmind-formal-papers-lean-4-gemini-4-27939-papers-refuted-results), December 5, 2026. Original metadata census; figures are a dated snapshot.
[^4]: Lean, [“Validating a Lean Proof”](https://lean-lang.org/doc/reference/latest/ValidatingProofs/), Lean Language Reference, accessed December 7, 2026. Distinguishes statement meaning, kernel checking, and axiom dependencies.
[^5]: Google DeepMind, [“Bayesian Learning for Dynamic Inference”](https://github.com/google-deepmind/formal-papers-2023/blob/main/arxiv/2301.00032/README.md), formalization of Aolin Xu and Peng Guan, arXiv:2301.00032v1, “Formalization Notes.” These are the formalization project's claims about a specific version.
[^6]: i10X News Desk, “DeepMind Formal Papers,” sections “One step further” and “How we checked.” Counts identify flagged packages, not independently established errors in the source papers.
[^7]: Google DeepMind, “Formal Papers & PaperLib,” “Formalization Accuracy: Expect Mistakes.”
[^8]: Google DeepMind, “Formal Papers & PaperLib,” description of megatheorems and tracked dependencies.
[^9]: i10X News Desk, “DeepMind Formal Papers,” PaperLib and Mathlib file comparison, December 5, 2026 snapshot.
[^10]: Google DeepMind, “Formal Papers & PaperLib,” explanation of upstream libraries and curation.
[^11]: Tencent Hunyuan, [“Results of benchmark HYM140”](https://github.com/Tencent-Hunyuan/Hyra-results/blob/main/AI4Science/Results%20of%20benchmark%20HYM140/README.md), official artifact collection reporting 65 solved problems (52 by Hy4, 13 by HyProver), accessed December 7, 2026; see also the [Hyra repository](https://github.com/Tencent-Hunyuan/Hyra-results). Mean per-run API cost (~4.81 USD) is drawn from secondary evaluation coverage of the Hy4 release rather than the short README.
[^12]: Tencent Hunyuan, [“HYM140 Hy4 Trajectories”](https://github.com/Tencent-Hunyuan/Hyra-results/releases/tag/hym140-hy4-trajectories), public release, December 2, 2026. Specifies redacted trajectories, all eight runs for each of 52 problems, including unsuccessful runs.
[^13]: Tencent Hunyuan, [“HYM032: Two directed X-rays with a source line disjoint from the body”](https://github.com/Tencent-Hunyuan/Hyra-results/blob/main/AI4Science/Results%20of%20benchmark%20HYM140/52%20open%20mathematical%20problems%20solved%20by%20Hy4/HYM032/Solution.md), problem statement and proposed solution, accessed December 7, 2026. Cites Richard J. Gardner, Geometric Tomography, 2nd ed. (2006), Problem 5.1, p. 225. The transcript supplies the Hammer historical framing; this review does not independently establish the 1961 provenance or audit the proof.
[^14]: Kaiwen Yang, [“HyProver: An Agent Workflow for Pure Mathematics”](https://github.com/Tencent-Hunyuan/Hyra-results/blob/main/AI4Science/hyprover/README.md), official documentation, 2026. Describes independent LLM review and a shared notebook of reusable premises; this is not equivalent to formal proof verification.
[^15]: Bohan Lyu et al., [“Fantastic ML Discoveries and Where to Find Them”](https://arxiv.org/html/2612.03329v1), arXiv:2612.03329v1, December 2026, sections 3 and 5.
[^16]: Lyu et al., “Fantastic ML Discoveries,” section 5.2. The 45-of-48 result combines the best outcomes across seven agents; the strongest single agent exceeds the human reference on 34 tasks.
[^17]: Bohan Lyu et al., [“Fantastic ML Discoveries and Where to Find Them”](https://bair.berkeley.edu/blog/2026/12/05/fantasticml/), Berkeley Artificial Intelligence Research Blog, December 5, 2026, discussion of discoveries and robot action chunking.
[^18]: Lyu et al., “Fantastic ML Discoveries,” research paper, section 3.4, “Compute.” The estimate includes the agent's budget and verification across all tasks.
[^19]: Lyu et al., “Fantastic ML Discoveries,” BAIR Blog, description of the protected evaluator and corrections to identified shortcuts.
[^20]: OpenAI, [“History”](https://github.com/openai/math/blob/main/history.md), December 4, 2026 entry; and [“Exotic four-spheres and the smooth Poincaré conjecture”](https://github.com/openai/math/blob/main/lean/docs/381.md), statement of formalization scope. Cited as the organization's claims, not an independent audit or statement of community acceptance.
[^21]: OpenAI, “History,” October 7, 2026 withdrawal notice.
[^22]: Harold Clampitt, [“Vibe Doctrine: Guardrails for High-Consequence AI-Assisted Architecture”](https://www.vibedoctrine.ai/) and [“Vibe Coding Kills Factory Software”](https://www.vibedoctrine.ai/downloads/Vibe-Coding-Kills-Factory-Software-v4.pdf) (v4, May 2026). Empirical study of 216 LLM-generated factory architectures (12 PRDs across 6 frontier models, 32,400 architectural decisions, 213 cross-family red-team reviews) establishing formal acceptance gates and zero-trust self-score rules.
