# MathFinder Setup & First Verification Prompt

*Give this prompt to your AI coding agent (Antigravity, Claude Code, Cursor, Codex, Gemini CLI) or AI chat to set up your Math Chasing desk and run your first real Lean 4 verification test.*

---

## Core Guardrails (Do Not Skip)

- **Ask before installing anything.** Never install system packages, download multi-gigabyte caches, or modify shell configs without explicit user approval.
- **Never fake verification.** Unrun Lean 4 code is only a draft. Never report `PASS` unless the real Lean 4 kernel ran and you inspected the **actual verbatim output** (if you are an AI chat without browser/terminal access, you MUST wait for the user to paste the raw output before reporting `PASS`).
- **Never alter reference files.** Keep `blind-test/proofs/CloudCheck.lean`, `blind-test/paper.md`, and `blind-test/SCORECARD.json` byte-for-byte untouched.
- **Never run `lake build` on Mathlib.** In Local Mode, always pull prebuilt Mathlib `.olean` binaries via `lake exe cache get`. Building Mathlib from source is ~18,353 jobs (>1 hour). If `lake exe cache get` fails (e.g., firewall or HTTP 403), stop immediately, report **`ENV-BLOCKED`**, and recommend Cloud Mode instead.

---

## Step 1: Choose Setup Mode (Ask the User First)

Before running any install command, ask the user which mode they want:

1. **Fast Cloud Mode *(Recommended — 60 seconds, $0, 0 GB disk)***
   - Works on any computer and in any AI chat or coding agent.
   - Verifies all 54 declarations live on `https://live.lean-lang.org` with zero local installs.
2. **Full Local Mode *(Power Users / Coding Agents — macOS, Linux, or Windows WSL; ~6 GB free disk)***
   - Installs Lean `v4.37.0-rc2` via `elan`, initializes an isolated pinned Mathlib workspace with prebuilt cache, runs Gate 0, and verifies `CloudCheck.lean` locally from the terminal.

---

## Step 2: Fetch the Repository & Verify the SHA-256 Checksum

1. Clone the pinned `v1.0.0` release: `git clone --branch v1.0.0 https://github.com/Hallta1937/mathfinder-lean4` (note: `.gitattributes` preserves LF bytes in `blind-test/**` across Windows, macOS, and Linux) — or download `blind-test/proofs/CloudCheck.lean` and `blind-test/SCORECARD.json` directly.
2. Compute the SHA-256 integrity checksum of `blind-test/proofs/CloudCheck.lean` and compare it against `verification.proof_file.sha256` inside `blind-test/SCORECARD.json`:
   - Expected SHA-256: `208ad6ea3b7af567d6e5b0f9b4f914f687d070f6a07b435ef23ddcf244c319fc`
3. If the checksum does not match, stop immediately (`NO-GO`) and check for line-ending conversion or file corruption before running Lean.

---

## Step 3A: Fast Cloud Mode (`live.lean-lang.org`)

1. Open `https://live.lean-lang.org` (or ask the user to open it) and select **Latest Mathlib** (originally tested on Lean `v4.37.0-rc2`; newer `live.lean-lang.org` snapshots are fine — note the exact version printed by `#eval Lean.versionString`).
2. **Gate 0 (Ready-Set-Go):** Run this 4-line sanity check first and confirm `GO` (including `import Mathlib` so you verify Mathlib is loaded, not plain Lean):
   ```lean
   import Mathlib
   #eval Lean.versionString
   theorem sanity : 2 + 2 = 4 := rfl
   #print axioms sanity
   ```
3. **First Verification Test:** Click **Load -> Load file from disk** and load `blind-test/proofs/CloudCheck.lean`.
4. Wait ~30 seconds for the cloud kernel to finish, expand **All Messages** on the right, and inspect the raw output.
   - **If you are an AI chat without live browser access:** Ask the user to copy-paste the verbatim `All Messages` output into the chat before evaluating `PASS` / `FAIL`.

---

## Step 3B: Full Local Mode (`elan` + Pinned Prebuilt Mathlib Cache)

1. **Pre-flight system check:** Check OS, `git`, `curl`, `elan`, `lake`, and free disk space (`df -h`). Confirm at least **6 GB free** before continuing.
2. **Approve & install `elan` (only if missing):** Ask the user's permission, then install `elan` from `https://lean-lang.org/install/` and install the pinned toolchain:
   ```bash
   elan toolchain install leanprover/lean4:v4.37.0-rc2
   ```
3. **Create an isolated sibling workspace** (run from the parent directory containing your `mathfinder-lean4` clone):
   ```bash
   mkdir -p mathfinder-lean-workspace
   cd mathfinder-lean-workspace
   curl -fsSL https://raw.githubusercontent.com/leanprover-community/mathlib4/v4.37.0-rc2/lean-toolchain -o lean-toolchain
   cat << 'EOF' > lakefile.toml
   name = "mathfinder_verify"
   version = "0.1.0"

   [[require]]
   name = "mathlib"
   git = "https://github.com/leanprover-community/mathlib4"
   rev = "v4.37.0-rc2"
   EOF
   ```
4. **Update dependencies & fetch prebuilt cache (NEVER run `lake build`):**
   ```bash
   lake update
   lake exe cache get
   ```
   Confirm prebuilt `.olean` files downloaded cleanly. If `lake exe cache get` fails (for example HTTP 403 or blocked download host), stop immediately, report **`ENV-BLOCKED`**, and switch to Cloud Mode — never fall back to `lake build`.
5. **Gate 0 (Ready-Set-Go):** Write the 4 sanity lines from Step 3A into `Gate0.lean`, run `lake env lean Gate0.lean`, and confirm **`GO`** with `"4.37.0-rc2"`.
6. **First Verification Test:** Run and capture the full verbatim output:
   ```bash
   lake env lean ../mathfinder-lean4/blind-test/proofs/CloudCheck.lean
   ```

---

## Step 4: Audit the Verbatim Output & Print the Verification Summary

Apply this exact **`PASS`** rule to the **actual verbatim Lean 4 output**:

- **Errors:** `0`. If compiler errors appear on a Lean/Mathlib version **other than `4.37.0-rc2`**, report **`FAIL (version drift)`** and confirm on pinned `v4.37.0-rc2` in Local Mode or the repository's GitHub Actions CI run.
- **Theorems audited:** `54` `#print axioms` lines for `ShiftedTriangular.*`
- **Hidden assumptions:** **`0` occurrences of `sorryAx`** and **`0` custom axioms** — every declaration must either depend on no axioms or depend strictly on a subset of `{propext, Classical.choice, Quot.sound}`
- **Warnings:** Report the exact count and text verbatim. On Lean `v4.37.0-rc2` expect `0` warnings; if running on a newer `live.lean-lang.org` Mathlib snapshot, deprecation warnings do **not** fail `PASS` as long as errors = `0` and axioms are clean.

Print this exact summary (never fabricate fields without inspecting raw output):

```text
MathFinder First Verification Summary
-------------------------------------
Mode:             Cloud (live.lean-lang.org) | Local (elan + Mathlib)
Lean 4 Version:   <exact #eval Lean.versionString>
CloudCheck SHA:   <MATCH | MISMATCH>
Errors / Warns:   <count> / <count>
Axiom Lines:      <count> / 54
sorryAx Found:    <count>
Custom Axioms:    <count>
Verdict:          PASS | FAIL | FAIL (version drift) | NO-GO | ENV-BLOCKED
```

---

## Step 5: Hand Off to Math Chasing

Once the summary shows **`PASS`**, tell the user their Math Chasing desk is verified and ready, point them to [`prompt/MATHFINDER.md`](MATHFINDER.md) (and [`prompt/REDTEAM-TRANSLATION.md`](REDTEAM-TRANSLATION.md) for cross-family statement audits), and ask:

> *"Which published math paper, pre-2013 preprint, or open puzzle would you like to chase first?"*
