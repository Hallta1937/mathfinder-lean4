# Remark 1 (Conditional): Infinitely Many Primes under Bunyakovsky's Conjecture

- **Type:** Formalize (`AI-solo`)
- **Status:** `closed` (`conditional` — explicitly conditioned on `BunyakovskyConjecture : Prop`, zero custom Lean `axiom`s)
- **Paper Section:** Section 3 — Remark 1 (third sentence)
- **Verified Lean 4 File:** [`proofs/CloudCheck.lean`](../proofs/CloudCheck.lean)
- **Verified Identifiers:** `shiftedTriangular_strictMono`, `shiftedTriangular_infinitely_many_primes_of_bunyakovsky`, `shiftedTriangular_infinitely_many_prime_values_of_bunyakovsky`
- **Blockers:**
  - [Core Definitions: Triangular Numbers, Shifted Triangular Forms, and 3-Free Numbers](core-definitions.md) *(closed)*
  - [Remark 1 (Arithmetic): Base Evaluations, Base Coprimality, and No Fixed Prime Divisor](remark-1-base-coprimality-no-fixed-prime.md) *(closed)*
  - [Remark 1 (Algebra): Polynomial Bridge, Negative Discriminant, and Integer Irreducibility](remark-1-polynomial-irreducibility.md) *(closed)*
  - [Review: Formal Statement of Bunyakovsky's Conjecture](review-bunyakovsky-assumption.md) *(closed)*

## Verification Record

- **Environment:** `https://live.lean-lang.org` (`Latest Mathlib with Lean v4.37.0-rc2`), `#eval Lean.versionString = "4.37.0-rc2"`.
- **Cloud Run History:** Pass 1 clean (blocked downstream only by `shiftedQuadPoly_irreducible_int`'s 1-line typo) → Pass 2 clean (0 errors) → Pass 3 spotless (**0 errors, 0 warnings**).
- **Verified Conditional Claims:**
  - `shiftedTriangular_strictMono`: $Q_c$ is strictly increasing on $\mathbb{N}$ (hence injective).
  - `shiftedTriangular_infinitely_many_primes_of_bunyakovsky`: assuming `BunyakovskyConjecture`, for every odd $c$, $\{n \in \mathbb{N} \mid \mathrm{Prime}(Q_c(n))\}$ is infinite.
  - `shiftedTriangular_infinitely_many_prime_values_of_bunyakovsky`: assuming `BunyakovskyConjecture`, for every odd $c$, $\{p \in \mathbb{N} \mid \mathrm{Prime}(p) \land \exists n,\; Q_c(n) = p\}$ is infinite.
- **Axiom Audit (`#print axioms`):**
  - `shiftedTriangular_strictMono`, `shiftedTriangular_infinitely_many_primes_of_bunyakovsky`, `shiftedTriangular_infinitely_many_prime_values_of_bunyakovsky`: `[propext, Classical.choice, Quot.sound]` *(zero `sorryAx`, zero custom axioms)*.
