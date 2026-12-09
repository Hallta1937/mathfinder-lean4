# Explore Open Question 2: Wider-Step GCD for Step Size k ≥ 2

- **Type:** Explore (`AI-solo`) — promoted from `Fog of War` (Section 4, Open Question 2) after single-step coprimality was fully resolved
- **Status:** `open` (unclaimed — **Next Frontier Ticket**)
- **Paper Section:** Section 4 — Open Question 2 ("For fixed step size $k \ge 2$, what governs $\gcd(Q_c(n), Q_c(n + k))$?")
- **Target Lean 4 File:** `proofs/OpenQuestion2.lean` (or appended section in `proofs/CloudCheck.lean`)
- **Blockers:** None *(unblocked: [Fixed Theorem 2](fix-theorem-2-consecutive-coprimality.md) and [Explore Open Question 1: Even Shifts](explore-open-question-1-even-shifts.md) are closed)*

## Sharp Exploration Questions

1. **Exact $k$-step difference identity:** Verify $Q_c(n + k) = Q_c(n) + k(2n + k + 1)$, hence
   $$\gcd\big(Q_c(n),\, Q_c(n + k)\big) = \gcd\big(Q_c(n),\, k(2n + k + 1)\big).$$
2. **Factor decomposition via discriminant $4c - 1$:** Observe $4 Q_c(n) = (2n + 1)^2 + (4c - 1)$ and $(2n + 1) \equiv -k \pmod{2n + k + 1}$, yielding
   $$4 Q_c(n) \equiv k^2 + 4c - 1 \pmod{2n + k + 1},$$
   so any odd prime dividing $\gcd(Q_c(n), 2n + k + 1)$ must divide $k^2 + 4c - 1$!
3. **Closed-form bounds and sharp divisor characterization:** Determine when $\gcd(Q_c(n), Q_c(n + k)) = 1$ can fail for fixed $k \ge 2$ (separating factors of $k$ from factors of $2n + k + 1$ dividing $k^2 + 4c - 1$), and compare with Euler-style prime-generating shifts where $4c - 1$ avoids small quadratic residues.
4. **Literature & honesty check:** Search literature and Mathlib before classifying findings honestly (*newly checked*, *filled-in steps*, *new proof*, etc.).

## Definition of Done

- [ ] Proved on `https://live.lean-lang.org` with zero errors, zero warnings, zero `sorryAx`, and clean `#print axioms`.
- [ ] Literature check and honest novelty label recorded here; [MAP.md](../MAP.md) updated.
