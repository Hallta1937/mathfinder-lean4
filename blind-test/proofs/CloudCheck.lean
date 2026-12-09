import Mathlib

/-!
# MathFinder Cloud Verification File
Paper: *On Shifted Triangular Forms, Modular Barriers, and Consecutive Coprimality*
Version: 1.0 (Preprint, December 8, 2026)

Drafted for live cloud execution on `https://live.lean-lang.org` (Lean 4.37.0-rc2 + Latest Mathlib).
Covers:
- Section 1: Core Definitions (Defs 1–3) & Example 1
- Section 2: Lemma 1, Lemma 2, Theorem 1(1), Theorem 1(2) + modular helper
- Section 3: Theorem 2 proof helpers, Original Theorem 2 disproof, Separate Fixed Theorem 2;
             Original Theorem 3 disproof, Separate Fixed Theorem 3;
             Remark 1 (unconditional arithmetic, unconditional algebra, conditional Bunyakovsky)
- Section 4: Promoted Explore Ticket — Open Question 1 (Even Shifts)
-/

namespace ShiftedTriangular

/-! ## Section 1: Core Definitions (Definitions 1–3) -/

/-- Definition 1 (Triangular Numbers): `T(0) = 0`, `T(n + 1) = T(n) + (n + 1)`. -/
def triangular : ℕ → ℕ
  | 0 => 0
  | n + 1 => triangular n + (n + 1)

/-- Definition 2 (Shifted Triangular Forms): `Q_c(n) = n^2 + n + c`. -/
def shiftedTriangular (c n : ℕ) : ℕ :=
  n ^ 2 + n + c

/-- Definition 3 (3-Free Numbers): `m` is 3-free iff `3` does not divide `m`. -/
def IsThreeFree (m : ℕ) : Prop :=
  ¬ (3 ∣ m)

/-! ## Section 1: Example 1 (Baseline Calculations and Modular Checks) -/

/-- Example 1 (Direct Evaluations): `T(6) = 21`, `Q_5(3) = 17`, `Q_5(4) = 25`,
    `Q_5(0) = 5`, `Q_5(1) = 7`, `Q_5(2) = 11`. -/
theorem example1_evals :
    triangular 6 = 21 ∧
    shiftedTriangular 5 3 = 17 ∧
    shiftedTriangular 5 4 = 25 ∧
    shiftedTriangular 5 0 = 5 ∧
    shiftedTriangular 5 1 = 7 ∧
    shiftedTriangular 5 2 = 11 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Example 1 (Odd and 3-Free Checks): `Q_5(0)`, `Q_5(1)`, `Q_5(2)`, `Q_5(3)`
    are all odd and 3-free. -/
theorem example1_odd_threeFree :
    (Odd (shiftedTriangular 5 0) ∧ IsThreeFree (shiftedTriangular 5 0)) ∧
    (Odd (shiftedTriangular 5 1) ∧ IsThreeFree (shiftedTriangular 5 1)) ∧
    (Odd (shiftedTriangular 5 2) ∧ IsThreeFree (shiftedTriangular 5 2)) ∧
    (Odd (shiftedTriangular 5 3) ∧ IsThreeFree (shiftedTriangular 5 3)) := by
  refine ⟨⟨⟨2, rfl⟩, ?_⟩, ⟨⟨3, rfl⟩, ?_⟩, ⟨⟨5, rfl⟩, ?_⟩, ⟨⟨8, rfl⟩, ?_⟩⟩ <;>
  · intro ⟨k, hk⟩
    dsimp [shiftedTriangular] at hk
    omega

/-! ## Section 2: Foundational Identities and Modular Barriers -/

/-- Lemma 1 (Doubled Triangular Identity): `2 T(n) = n(n + 1)` for all `n ∈ ℕ`. -/
theorem two_mul_triangular (n : ℕ) : 2 * triangular n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      2 * triangular (n + 1) = 2 * triangular n + 2 * (n + 1) := by
        simp only [triangular]
        ring
      _ = n * (n + 1) + 2 * (n + 1) := by rw [ih]
      _ = (n + 1) * (n + 1 + 1) := by ring

/-- Lemma 2 (Main): `Q_c(n) = 2 T(n) + c` for all `n, c ∈ ℕ`. -/
theorem shiftedTriangular_eq_two_mul_triangular_add (c n : ℕ) :
    shiftedTriangular c n = 2 * triangular n + c := by
  rw [shiftedTriangular, two_mul_triangular]
  ring

/-- Lemma 2 (Corollary): `Q_0(n) = n^2 + n` is always even. -/
theorem shiftedTriangular_zero_even (n : ℕ) : Even (shiftedTriangular 0 n) := by
  refine ⟨triangular n, ?_⟩
  rw [shiftedTriangular_eq_two_mul_triangular_add]
  ring

/-- Theorem 1(1) (Odd-Shift Parity Barrier): odd `c` implies odd `Q_c(n)`. -/
theorem shiftedTriangular_odd_of_odd {c : ℕ} (hc : Odd c) (n : ℕ) :
    Odd (shiftedTriangular c n) := by
  rcases hc with ⟨k, rfl⟩
  refine ⟨triangular n + k, ?_⟩
  rw [shiftedTriangular_eq_two_mul_triangular_add]
  ring

/-- Helper (Theorem 1(2) Proof Step): `n^2 + n` never leaves remainder `1` mod `3`. -/
theorem sq_add_self_mod_three_ne_one (n : ℕ) : (n ^ 2 + n) % 3 ≠ 1 := by
  obtain ⟨q, r, hdiv, hr⟩ : ∃ q r, n = 3 * q + r ∧ r < 3 :=
    ⟨n / 3, n % 3, (Nat.div_add_mod n 3).symm, Nat.mod_lt n (by decide)⟩
  have hcases : r = 0 ∨ r = 1 ∨ r = 2 := by omega
  rcases hcases with rfl | rfl | rfl
  · have heq : n ^ 2 + n = 3 * (3 * q ^ 2 + q) := by rw [hdiv]; ring
    omega
  · have heq : n ^ 2 + n = 3 * (3 * q ^ 2 + 3 * q) + 2 := by rw [hdiv]; ring
    omega
  · have heq : n ^ 2 + n = 3 * (3 * q ^ 2 + 5 * q + 2) := by rw [hdiv]; ring
    omega

/-- Theorem 1(2) (Mod-3 Barrier): `c ≡ 2 (mod 3)` implies `Q_c(n)` is 3-free. -/
theorem shiftedTriangular_threeFree_of_mod_three_eq_two {c : ℕ} (hc : c % 3 = 2) (n : ℕ) :
    IsThreeFree (shiftedTriangular c n) := by
  intro ⟨k, hk⟩
  have hne := sq_add_self_mod_three_ne_one n
  dsimp [shiftedTriangular] at hk
  omega

/-! ## Section 3: Theorem 2 — Helpers, Disproof of Original, and Separate Repair -/

/-- Helper (Theorem 2 Proof Step 1, Additive): `Q_c(n + 1) = Q_c(n) + 2(n + 1)`. -/
theorem shiftedTriangular_succ_eq_add (c n : ℕ) :
    shiftedTriangular c (n + 1) = shiftedTriangular c n + 2 * (n + 1) := by
  dsimp [shiftedTriangular]
  ring

/-- Helper (Theorem 2 Proof Step 1, Difference): `Q_c(n + 1) - Q_c(n) = 2(n + 1)`. -/
theorem shiftedTriangular_succ_sub (c n : ℕ) :
    shiftedTriangular c (n + 1) - shiftedTriangular c n = 2 * (n + 1) := by
  rw [shiftedTriangular_succ_eq_add]
  omega

/-- Helper (Theorem 2 Proof Step 2): for odd `c`, any common divisor `d` of
    `Q_c(n)` and `Q_c(n + 1)` divides `n + 1`. -/
theorem dvd_succ_of_dvd_consecutive {c n d : ℕ} (hc : Odd c)
    (h1 : d ∣ shiftedTriangular c n) (h2 : d ∣ shiftedTriangular c (n + 1)) :
    d ∣ n + 1 := by
  have hdiff : d ∣ 2 * (n + 1) := by
    rcases h1 with ⟨a, ha⟩
    rcases h2 with ⟨b, hb⟩
    have hadd := shiftedTriangular_succ_eq_add c n
    rw [ha, hb] at hadd
    by_cases hd : d = 0
    · subst hd
      simp at ha
      rcases shiftedTriangular_odd_of_odd hc n with ⟨t, ht⟩
      omega
    · have hab : a ≤ b := by nlinarith
      refine ⟨b - a, ?_⟩
      have hmul : d * (b - a) + d * a = d * b := by
        rw [← Nat.mul_add, Nat.sub_add_cancel hab]
      omega
  have hoddD : Odd d := by
    rcases h1 with ⟨a, ha⟩
    rcases shiftedTriangular_odd_of_odd hc n with ⟨t, ht⟩
    have hnot2 : ¬ (2 ∣ d) := by
      intro ⟨r, hr⟩
      rw [hr] at ha
      have ha' : shiftedTriangular c n = 2 * (r * a) := by rw [ha]; ring
      omega
    refine ⟨d / 2, ?_⟩
    by_contra hne
    have h2dvd : 2 ∣ d := ⟨d / 2, by omega⟩
    exact hnot2 h2dvd
  rcases hdiff with ⟨m, hm⟩
  rcases hoddD with ⟨k, hk⟩
  have hparity : 2 * (n + 1) = 2 * (k * m) + m := by
    rw [hm, hk]
    ring
  obtain ⟨r, hr⟩ : ∃ r, m = 2 * r := ⟨m / 2, by omega⟩
  refine ⟨r, ?_⟩
  have h2mul : 2 * (n + 1) = 2 * (d * r) := by
    rw [hm, hr]
    ring
  omega

/-- Disproof of Theorem 2 (Original Claim): counterexample `c = 3, n = 2`
    gives `Q_3(2) = 9`, `Q_3(3) = 15`, and `gcd(9, 15) = 3 ≠ 1`. -/
theorem theorem2_original_disproved :
    ¬ (∀ c : ℕ, Odd c → 1 ≤ c → ∀ n : ℕ,
      Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) = 1) := by
  intro h
  have h3 := h 3 ⟨1, rfl⟩ (by omega) 2
  have hgcd : Nat.gcd (shiftedTriangular 3 2) (shiftedTriangular 3 (2 + 1)) = 3 := by decide
  rw [hgcd] at h3
  omega

/-- Reusable divisibility helper: `d ∣ b → d ∣ a * b`. -/
theorem dvd_mul_left_of_dvd' {d a b : ℕ} (h : d ∣ b) : d ∣ a * b := by
  rcases h with ⟨t, rfl⟩
  exact ⟨a * t, by ring⟩

/-- Reusable GCD helper: `gcd(a, a + b) = gcd(a, b)`. -/
theorem gcd_add_left_eq (a b : ℕ) : Nat.gcd a (a + b) = Nat.gcd a b := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left a (a + b))
    exact (Nat.dvd_add_right (Nat.gcd_dvd_left a (a + b))).mp (Nat.gcd_dvd_right a (a + b))
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left a b)
    exact Nat.dvd_add (Nat.gcd_dvd_left a b) (Nat.gcd_dvd_right a b)

/-- Reusable GCD helper: `gcd(q * m + r, m) = gcd(r, m)`. -/
theorem gcd_mul_add_eq (m q r : ℕ) : Nat.gcd (q * m + r) m = Nat.gcd r m := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd _ (Nat.gcd_dvd_right _ _)
    have h1 : Nat.gcd (q * m + r) m ∣ q * m := dvd_mul_left_of_dvd' (Nat.gcd_dvd_right _ _)
    exact (Nat.dvd_add_right h1).mp (Nat.gcd_dvd_left _ _)
  · apply Nat.dvd_gcd _ (Nat.gcd_dvd_right _ _)
    have h1 : Nat.gcd r m ∣ q * m := dvd_mul_left_of_dvd' (Nat.gcd_dvd_right _ _)
    exact Nat.dvd_add h1 (Nat.gcd_dvd_left _ _)

/-- Universal consecutive GCD reduction (for all `c, n ∈ ℕ`):
    `gcd(Q_c(n), Q_c(n + 1)) = gcd(Q_c(n), 2 * (n + 1))`. -/
theorem shiftedTriangular_gcd_consecutive_eq (c n : ℕ) :
    Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) =
      Nat.gcd (shiftedTriangular c n) (2 * (n + 1)) := by
  rw [shiftedTriangular_succ_eq_add]
  exact gcd_add_left_eq (shiftedTriangular c n) (2 * (n + 1))

/-- Fixed Theorem 2 (Exact Odd-Shift GCD): for odd `c` and all `n`,
    `gcd(Q_c(n), Q_c(n + 1)) = gcd(n + 1, c)`. -/
theorem shiftedTriangular_gcd_consecutive_odd {c : ℕ} (hc : Odd c) (n : ℕ) :
    Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) = Nat.gcd (n + 1) c := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd
    · exact dvd_succ_of_dvd_consecutive hc (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)
    · have hd1 : Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) ∣ n + 1 :=
        dvd_succ_of_dvd_consecutive hc (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)
      have hdQ : Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) ∣
          n * (n + 1) + c := by
        have heq : shiftedTriangular c n = n * (n + 1) + c := by
          dsimp [shiftedTriangular]
          ring
        rw [← heq]
        exact Nat.gcd_dvd_left _ _
      have hdn : Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) ∣
          n * (n + 1) := dvd_mul_left_of_dvd' hd1
      exact (Nat.dvd_add_right hdn).mp hdQ
  · apply Nat.dvd_gcd
    · have heq : shiftedTriangular c n = n * (n + 1) + c := by
        dsimp [shiftedTriangular]
        ring
      rw [heq]
      have h1 : Nat.gcd (n + 1) c ∣ n * (n + 1) :=
        dvd_mul_left_of_dvd' (Nat.gcd_dvd_left (n + 1) c)
      exact Nat.dvd_add h1 (Nat.gcd_dvd_right (n + 1) c)
    · rw [shiftedTriangular_succ_eq_add]
      have heq : shiftedTriangular c n = n * (n + 1) + c := by
        dsimp [shiftedTriangular]
        ring
      rw [heq]
      have h1 : Nat.gcd (n + 1) c ∣ n * (n + 1) :=
        dvd_mul_left_of_dvd' (Nat.gcd_dvd_left (n + 1) c)
      have h2 : Nat.gcd (n + 1) c ∣ 2 * (n + 1) :=
        dvd_mul_left_of_dvd' (Nat.gcd_dvd_left (n + 1) c)
      exact Nat.dvd_add (Nat.dvd_add h1 (Nat.gcd_dvd_right (n + 1) c)) h2

/-- Fixed Theorem 2 (Pointwise Coprimality Criterion for Odd `c`):
    `gcd(Q_c(n), Q_c(n + 1)) = 1 ↔ Coprime (n + 1) c`. -/
theorem shiftedTriangular_coprime_consecutive_iff_of_odd {c : ℕ} (hc : Odd c) (n : ℕ) :
    Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) = 1 ↔
      Nat.Coprime (n + 1) c := by
  rw [shiftedTriangular_gcd_consecutive_odd hc n, Nat.Coprime]

/-- Fixed Theorem 2 (Universal Coprimality Criterion for Odd `c`):
    consecutive values are coprime for all `n ∈ ℕ` iff `c = 1`. -/
theorem shiftedTriangular_forall_coprime_consecutive_iff_of_odd {c : ℕ} (hc : Odd c) :
    (∀ n : ℕ, Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) = 1) ↔
      c = 1 := by
  constructor
  · intro h
    have hcpos : 1 ≤ c := by rcases hc with ⟨k, rfl⟩; omega
    have hspec := h (c - 1)
    rw [shiftedTriangular_gcd_consecutive_odd hc (c - 1)] at hspec
    have hsub : c - 1 + 1 = c := by omega
    rw [hsub, Nat.gcd_self] at hspec
    exact hspec
  · rintro rfl n
    rw [shiftedTriangular_gcd_consecutive_odd hc n, Nat.gcd_one_right]

/-! ## Section 3: Theorem 3 — Disproof of Original and Separate Repair -/

/-- Boundary equality at `n = 0`: `Q_c(0) = T(0) + c` for every `c ∈ ℕ`. -/
theorem shiftedTriangular_zero_eq_triangular_zero_add (c : ℕ) :
    shiftedTriangular c 0 = triangular 0 + c := by
  simp [shiftedTriangular, triangular]

/-- Disproof of Theorem 3 (Original Claim): fails at `n = 0` under `ℕ = {0, 1, 2, ...}`. -/
theorem theorem3_original_disproved :
    ¬ (∀ c n : ℕ, shiftedTriangular c n > triangular n + c) := by
  intro h
  have h0 := h 0 0
  have heq := shiftedTriangular_zero_eq_triangular_zero_add 0
  omega

/-- Repaired helper: triangular numbers are positive for `n ≥ 1` (`0 < n`). -/
theorem triangular_pos_of_pos {n : ℕ} (hn : 0 < n) : 0 < triangular n := by
  cases n with
  | zero => omega
  | succ m =>
    simp only [triangular]
    omega

/-- Fixed Theorem 3 (Strict Growth for `n ≥ 1`). -/
theorem shiftedTriangular_gt_triangular_add_of_pos (c : ℕ) {n : ℕ} (hn : 0 < n) :
    shiftedTriangular c n > triangular n + c := by
  have hdecomp := shiftedTriangular_eq_two_mul_triangular_add c n
  have hpos := triangular_pos_of_pos hn
  omega

/-- Fixed Theorem 3 (Exact Iff Characterization of Strict Growth). -/
theorem shiftedTriangular_gt_triangular_add_iff (c n : ℕ) :
    shiftedTriangular c n > triangular n + c ↔ 0 < n := by
  constructor
  · intro h
    cases n with
    | zero =>
      have heq := shiftedTriangular_zero_eq_triangular_zero_add c
      omega
    | succ m => omega
  · exact shiftedTriangular_gt_triangular_add_of_pos c

/-- Fixed Theorem 3 (Weak Growth Bound for All `n ∈ ℕ`). -/
theorem shiftedTriangular_ge_triangular_add (c n : ℕ) :
    shiftedTriangular c n ≥ triangular n + c := by
  have hdecomp := shiftedTriangular_eq_two_mul_triangular_add c n
  omega

/-! ## Section 3: Remark 1 — Unconditional Arithmetic, Unconditional Algebra, and Conditional Prime Abundance -/

/-- Remark 1 (Arithmetic): `Q_c(0) = c`. -/
theorem shiftedTriangular_zero (c : ℕ) : shiftedTriangular c 0 = c := by
  dsimp [shiftedTriangular]
  ring

/-- Remark 1 (Arithmetic): `Q_c(1) = c + 2`. -/
theorem shiftedTriangular_one (c : ℕ) : shiftedTriangular c 1 = c + 2 := by
  dsimp [shiftedTriangular]
  ring

/-- Remark 1 (Arithmetic): for odd `c`, `Q_c(0)` and `Q_c(1)` are odd. -/
theorem shiftedTriangular_odd_zero_one {c : ℕ} (hc : Odd c) :
    Odd (shiftedTriangular c 0) ∧ Odd (shiftedTriangular c 1) := by
  rcases hc with ⟨k, rfl⟩
  refine ⟨⟨k, ?_⟩, ⟨k + 1, ?_⟩⟩ <;> (dsimp [shiftedTriangular]; ring)

/-- Remark 1 (Arithmetic): for odd `c`, `gcd(Q_c(0), Q_c(1)) = 1`. -/
theorem shiftedTriangular_coprime_zero_one {c : ℕ} (hc : Odd c) :
    Nat.gcd (shiftedTriangular c 0) (shiftedTriangular c 1) = 1 := by
  rw [shiftedTriangular_zero, shiftedTriangular_one]
  have h1 : Nat.gcd c (c + 2) ∣ c := Nat.gcd_dvd_left c (c + 2)
  have h2 : Nat.gcd c (c + 2) ∣ c + 2 := Nat.gcd_dvd_right c (c + 2)
  have hd2 : Nat.gcd c (c + 2) ∣ 2 := (Nat.dvd_add_right h1).mp h2
  rcases hc with ⟨k, rfl⟩
  rcases h1 with ⟨a, ha⟩
  rcases hd2 with ⟨b, hb⟩
  have hle : Nat.gcd (2 * k + 1) (2 * k + 1 + 2) ≤ 2 := by
    cases b with
    | zero => omega
    | succ b' => nlinarith
  have hne2 : Nat.gcd (2 * k + 1) (2 * k + 1 + 2) ≠ 2 := by
    intro h2eq
    rw [h2eq] at ha
    omega
  have hne0 : Nat.gcd (2 * k + 1) (2 * k + 1 + 2) ≠ 0 := by
    intro h0
    rw [h0] at hb
    omega
  omega

/-- Remark 1 (Arithmetic): for odd `c`, no prime divides every value of `Q_c`. -/
theorem shiftedTriangular_no_fixed_prime_divisor {c : ℕ} (hc : Odd c) :
    ∀ p : ℕ, Nat.Prime p → ∃ n : ℕ, ¬ (p ∣ shiftedTriangular c n) := by
  intro p hp
  by_contra hall
  have h0 : p ∣ shiftedTriangular c 0 := by
    by_contra h
    exact hall ⟨0, h⟩
  have h1 : p ∣ shiftedTriangular c 1 := by
    by_contra h
    exact hall ⟨1, h⟩
  have hgcd : p ∣ Nat.gcd (shiftedTriangular c 0) (shiftedTriangular c 1) :=
    Nat.dvd_gcd h0 h1
  rw [shiftedTriangular_coprime_zero_one hc] at hgcd
  exact hp.ne_one (Nat.dvd_one.mp hgcd)

/-- Remark 1 (Algebra): integer polynomial `X^2 + X + c ∈ ℤ[X]`. -/
noncomputable def shiftedQuadPoly (c : ℕ) : Polynomial ℤ :=
  Polynomial.X ^ 2 + Polynomial.X + Polynomial.C (c : ℤ)

/-- Evaluation bridge: `(X^2 + X + c).eval n = Q_c(n)`. -/
theorem shiftedQuadPoly_eval_nat (c n : ℕ) :
    (shiftedQuadPoly c).eval (n : ℤ) = (shiftedTriangular c n : ℤ) := by
  simp [shiftedQuadPoly, shiftedTriangular]

theorem shiftedQuadPoly_coeff_zero (c : ℕ) : (shiftedQuadPoly c).coeff 0 = (c : ℤ) := by
  simp [shiftedQuadPoly, Polynomial.coeff_X]

theorem shiftedQuadPoly_coeff_one (c : ℕ) : (shiftedQuadPoly c).coeff 1 = 1 := by
  simp [shiftedQuadPoly, Polynomial.coeff_X]

theorem shiftedQuadPoly_coeff_two (c : ℕ) : (shiftedQuadPoly c).coeff 2 = 1 := by
  simp [shiftedQuadPoly, Polynomial.coeff_X]

theorem shiftedQuadPoly_coeff_of_gt_two (c : ℕ) {k : ℕ} (hk : 2 < k) :
    (shiftedQuadPoly c).coeff k = 0 := by
  simp only [shiftedQuadPoly, Polynomial.coeff_add, Polynomial.coeff_X_pow,
    Polynomial.coeff_X, Polynomial.coeff_C]
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
  ring

theorem shiftedQuadPoly_natDegree (c : ℕ) : (shiftedQuadPoly c).natDegree = 2 := by
  have hle : (shiftedQuadPoly c).natDegree ≤ 2 :=
    Polynomial.natDegree_le_iff_coeff_eq_zero.mpr (fun k hk => shiftedQuadPoly_coeff_of_gt_two c hk)
  have hge : 2 ≤ (shiftedQuadPoly c).natDegree :=
    Polynomial.le_natDegree_of_ne_zero (by rw [shiftedQuadPoly_coeff_two]; omega)
  omega

theorem shiftedQuadPoly_leadingCoeff (c : ℕ) : (shiftedQuadPoly c).leadingCoeff = 1 := by
  rw [Polynomial.leadingCoeff, shiftedQuadPoly_natDegree, shiftedQuadPoly_coeff_two]

theorem shiftedQuadPoly_monic (c : ℕ) : (shiftedQuadPoly c).Monic :=
  shiftedQuadPoly_leadingCoeff c

/-- Remark 1 (Algebra): quadratic discriminant `b^2 - 4ac = 1 - 4c`. -/
theorem shiftedQuadPoly_disc_eq (c : ℕ) :
    (shiftedQuadPoly c).coeff 1 ^ 2 -
      4 * (shiftedQuadPoly c).coeff 2 * (shiftedQuadPoly c).coeff 0 =
    1 - 4 * (c : ℤ) := by
  rw [shiftedQuadPoly_coeff_zero, shiftedQuadPoly_coeff_one, shiftedQuadPoly_coeff_two]
  ring

/-- Remark 1 (Algebra): negative discriminant `1 - 4c < 0` for all `c ≥ 1`. -/
theorem shiftedQuadPoly_disc_neg {c : ℕ} (hc : 1 ≤ c) :
    (shiftedQuadPoly c).coeff 1 ^ 2 -
      4 * (shiftedQuadPoly c).coeff 2 * (shiftedQuadPoly c).coeff 0 < 0 := by
  rw [shiftedQuadPoly_disc_eq]
  omega

/-- Remark 1 (Algebra): `X^2 + X + c` is irreducible over `ℤ` for every `c ≥ 1`
    (in particular every odd `c ≥ 1`). -/
theorem shiftedQuadPoly_irreducible_int {c : ℕ} (hc : 1 ≤ c) :
    Irreducible (shiftedQuadPoly c) := by
  have hp0 : shiftedQuadPoly c ≠ 0 := by
    intro h0
    have hc2 := shiftedQuadPoly_coeff_two c
    rw [h0] at hc2
    simp at hc2
  constructor
  · intro hu
    rcases isUnit_iff_exists_inv.mp hu with ⟨q, hq⟩
    have hq0 : q ≠ 0 := by
      intro h0
      rw [h0, mul_zero] at hq
      exact one_ne_zero hq.symm
    have hdeg := Polynomial.natDegree_mul hp0 hq0
    rw [hq, Polynomial.natDegree_one, shiftedQuadPoly_natDegree] at hdeg
    omega
  · intro a b hab
    have ha0 : a ≠ 0 := by
      intro h0
      rw [h0, zero_mul] at hab
      exact hp0 hab
    have hb0 : b ≠ 0 := by
      intro h0
      rw [h0, mul_zero] at hab
      exact hp0 hab
    have hdeg : a.natDegree + b.natDegree = 2 := by
      rw [← Polynomial.natDegree_mul ha0 hb0, ← hab, shiftedQuadPoly_natDegree]
    have hlc : a.leadingCoeff * b.leadingCoeff = 1 := by
      rw [← Polynomial.leadingCoeff_mul, ← hab, shiftedQuadPoly_leadingCoeff]
    have int_eq_one_or_neg_one : ∀ {x y : ℤ}, x * y = 1 → x = 1 ∨ x = -1 := by
      intro x y hxy
      have hx : x ≤ -2 ∨ x = -1 ∨ x = 0 ∨ x = 1 ∨ 2 ≤ x := by omega
      have hy : y ≤ -1 ∨ y = 0 ∨ 1 ≤ y := by omega
      rcases hx with hx | rfl | rfl | rfl | hx
      · rcases hy with hy | rfl | hy
        · exfalso; nlinarith
        · exfalso; simp at hxy
        · exfalso; nlinarith
      · exact Or.inr rfl
      · exfalso; simp at hxy
      · exact Or.inl rfl
      · rcases hy with hy | rfl | hy
        · exfalso; nlinarith
        · exfalso; simp at hxy
        · exfalso; nlinarith
    have hda_cases : a.natDegree = 0 ∨ a.natDegree = 1 ∨ b.natDegree = 0 := by omega
    rcases hda_cases with hda0 | hda1 | hdb0
    · left
      refine isUnit_iff_exists_inv.mpr ⟨Polynomial.C b.leadingCoeff, ?_⟩
      have haC : a = Polynomial.C a.leadingCoeff := by
        rw [Polynomial.leadingCoeff, hda0]
        exact Polynomial.eq_C_of_natDegree_eq_zero hda0
      rw [haC, ← map_mul, hlc, map_one]
    · exfalso
      have hla : a.leadingCoeff = 1 ∨ a.leadingCoeff = -1 := int_eq_one_or_neg_one hlc
      have ha_eq : a = Polynomial.C a.leadingCoeff * Polynomial.X + Polynomial.C (a.coeff 0) := by
        ext k
        rw [Polynomial.leadingCoeff, hda1]
        simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X, Polynomial.coeff_C]
        rcases (show k = 0 ∨ k = 1 ∨ 1 < k by omega) with rfl | rfl | hk
        · simp
        · simp
        · have h0 : a.coeff k = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
          rw [h0, ite_eq_right (by omega), ite_eq_right (by omega)]
          ring
      let r : ℤ := -(a.leadingCoeff * a.coeff 0)
      have ha_eval : a.eval r = 0 := by
        rw [ha_eq]
        simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X]
        dsimp only [r]
        rcases hla with h1 | hm1
        · rw [h1]; ring
        · rw [hm1]; ring
      have hroot : (shiftedQuadPoly c).eval r = 0 := by
        rw [hab, Polynomial.eval_mul, ha_eval, zero_mul]
      simp only [shiftedQuadPoly, Polynomial.eval_add, Polynomial.eval_pow,
        Polynomial.eval_X, Polynomial.eval_C] at hroot
      have hsq : (2 * r + 1) ^ 2 = 1 - 4 * (c : ℤ) := by
        have h4 : (2 * r + 1) ^ 2 = 4 * (r ^ 2 + r + (c : ℤ)) + (1 - 4 * (c : ℤ)) := by ring
        rw [h4, hroot]
        ring
      have hnn : 0 ≤ (2 * r + 1) ^ 2 := sq_nonneg (2 * r + 1)
      omega
    · right
      refine isUnit_iff_exists_inv.mpr ⟨Polynomial.C a.leadingCoeff, ?_⟩
      have hbC : b = Polynomial.C b.leadingCoeff := by
        rw [Polynomial.leadingCoeff, hdb0]
        exact Polynomial.eq_C_of_natDegree_eq_zero hdb0
      have hlc' : b.leadingCoeff * a.leadingCoeff = 1 := by rw [mul_comm]; exact hlc
      rw [hbC, ← map_mul, hlc', map_one]

/-- Human-approved formal statement of Bunyakovsky's Conjecture as an explicit `Prop`
    hypothesis (zero custom `axiom` declarations). -/
def BunyakovskyConjecture : Prop :=
  ∀ f : Polynomial ℤ,
    0 < f.leadingCoeff →
    0 < f.natDegree →
    Irreducible f →
    (∀ p : ℕ, Nat.Prime p → ∃ n : ℕ, ¬ ((p : ℤ) ∣ f.eval (n : ℤ))) →
    Set.Infinite {n : ℕ | (f.eval (n : ℤ)).natAbs.Prime}

/-- Strict monotonicity of `Q_c` on `ℕ` (bridges infinitely many prime indices
    to infinitely many distinct prime values). -/
theorem shiftedTriangular_strictMono (c : ℕ) : StrictMono (shiftedTriangular c) := by
  intro a b hab
  dsimp [shiftedTriangular]
  nlinarith

/-- Remark 1 (Conditional): assuming Bunyakovsky's Conjecture, for every odd `c`,
    infinitely many `n ∈ ℕ` make `Q_c(n)` prime. -/
theorem shiftedTriangular_infinitely_many_primes_of_bunyakovsky
    (hB : BunyakovskyConjecture) {c : ℕ} (hc : Odd c) :
    Set.Infinite {n : ℕ | Nat.Prime (shiftedTriangular c n)} := by
  have hc1 : 1 ≤ c := by rcases hc with ⟨k, rfl⟩; omega
  have hinf := hB (shiftedQuadPoly c)
    (by rw [shiftedQuadPoly_leadingCoeff]; omega)
    (by rw [shiftedQuadPoly_natDegree]; omega)
    (shiftedQuadPoly_irreducible_int hc1)
    (by
      intro p hp
      obtain ⟨n, hn⟩ := shiftedTriangular_no_fixed_prime_divisor hc p hp
      refine ⟨n, ?_⟩
      rw [shiftedQuadPoly_eval_nat]
      exact fun hdvd => hn (Int.ofNat_dvd.mp hdvd))
  have hset : {n : ℕ | ((shiftedQuadPoly c).eval (n : ℤ)).natAbs.Prime} =
      {n : ℕ | Nat.Prime (shiftedTriangular c n)} := by
    ext n
    simp [shiftedQuadPoly_eval_nat]
  rw [← hset]
  exact hinf

/-- Remark 1 (Conditional, Distinct Prime Values): assuming Bunyakovsky's Conjecture,
    for every odd `c`, `Q_c` attains infinitely many distinct prime values. -/
theorem shiftedTriangular_infinitely_many_prime_values_of_bunyakovsky
    (hB : BunyakovskyConjecture) {c : ℕ} (hc : Odd c) :
    Set.Infinite {p : ℕ | Nat.Prime p ∧ ∃ n : ℕ, shiftedTriangular c n = p} := by
  have hinf := shiftedTriangular_infinitely_many_primes_of_bunyakovsky hB hc
  have himg : Set.Infinite (shiftedTriangular c '' {n : ℕ | Nat.Prime (shiftedTriangular c n)}) :=
    hinf.image (shiftedTriangular_strictMono c).injective.injOn
  have hsub : shiftedTriangular c '' {n : ℕ | Nat.Prime (shiftedTriangular c n)} ⊆
      {p : ℕ | Nat.Prime p ∧ ∃ n : ℕ, shiftedTriangular c n = p} := by
    rintro p ⟨n, hn, rfl⟩
    exact ⟨hn, n, rfl⟩
  exact himg.mono hsub

/-! ## Section 4 (Explore): Open Question 1 — Even Shifts -/

/-- Even shifts preserve evenness: `Even c → Even (Q_c(n))`. -/
theorem shiftedTriangular_even_of_even {c : ℕ} (hc : Even c) (n : ℕ) :
    Even (shiftedTriangular c n) := by
  rcases hc with ⟨k, rfl⟩
  refine ⟨triangular n + k, ?_⟩
  rw [shiftedTriangular_eq_two_mul_triangular_add]
  ring

/-- For even `c`, `2` always divides `gcd(Q_c(n), Q_c(n + 1))`. -/
theorem two_dvd_gcd_consecutive_of_even {c : ℕ} (hc : Even c) (n : ℕ) :
    2 ∣ Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) := by
  apply Nat.dvd_gcd
  · rcases shiftedTriangular_even_of_even hc n with ⟨r, hr⟩
    exact ⟨r, by rw [hr]; ring⟩
  · rcases shiftedTriangular_even_of_even hc (n + 1) with ⟨r, hr⟩
    exact ⟨r, by rw [hr]; ring⟩

/-- For even `c`, consecutive values are never coprime. -/
theorem shiftedTriangular_not_coprime_consecutive_of_even {c : ℕ} (hc : Even c) (n : ℕ) :
    Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) ≠ 1 := by
  intro h1
  have h2 := two_dvd_gcd_consecutive_of_even hc n
  rw [h1] at h2
  rcases h2 with ⟨k, hk⟩
  omega

/-- Exact triangular formula for even shifts `c = 2 * k`:
    `gcd(Q_{2k}(n), Q_{2k}(n + 1)) = 2 * gcd(T(n) + k, n + 1)`. -/
theorem shiftedTriangular_gcd_consecutive_two_mul (k n : ℕ) :
    Nat.gcd (shiftedTriangular (2 * k) n) (shiftedTriangular (2 * k) (n + 1)) =
      2 * Nat.gcd (triangular n + k) (n + 1) := by
  rw [shiftedTriangular_gcd_consecutive_eq]
  have hQ : shiftedTriangular (2 * k) n = 2 * (triangular n + k) := by
    rw [shiftedTriangular_eq_two_mul_triangular_add]
    ring
  rw [hQ, Nat.gcd_mul_left]

/-- Universal parity-split formula (even `n`, any `c`):
    `gcd(Q_c(n), Q_c(n + 1)) = gcd(c, 2 * (n + 1))`. -/
theorem shiftedTriangular_gcd_consecutive_of_even_n (c : ℕ) {n : ℕ} (hn : Even n) :
    Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) =
      Nat.gcd c (2 * (n + 1)) := by
  rw [shiftedTriangular_gcd_consecutive_eq]
  rcases hn with ⟨m, rfl⟩
  have hQ : shiftedTriangular c (m + m) = m * (2 * (m + m + 1)) + c := by
    dsimp [shiftedTriangular]
    ring
  rw [hQ]
  exact gcd_mul_add_eq (2 * (m + m + 1)) m c

/-- Universal parity-split formula (odd `n`, any `c`):
    `gcd(Q_c(n), Q_c(n + 1)) = gcd(c + (n + 1), 2 * (n + 1))`. -/
theorem shiftedTriangular_gcd_consecutive_of_odd_n (c : ℕ) {n : ℕ} (hn : Odd n) :
    Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) =
      Nat.gcd (c + (n + 1)) (2 * (n + 1)) := by
  rw [shiftedTriangular_gcd_consecutive_eq]
  rcases hn with ⟨m, rfl⟩
  have hQ : shiftedTriangular c (2 * m + 1) =
      m * (2 * (2 * m + 1 + 1)) + (c + (2 * m + 1 + 1)) := by
    dsimp [shiftedTriangular]
    ring
  rw [hQ]
  exact gcd_mul_add_eq (2 * (2 * m + 1 + 1)) m (c + (2 * m + 1 + 1))

/-- Even-shift, even-index specialization:
    `gcd(Q_{2k}(n), Q_{2k}(n + 1)) = 2 * gcd(k, n + 1)`. -/
theorem shiftedTriangular_gcd_consecutive_even_even (k : ℕ) {n : ℕ} (hn : Even n) :
    Nat.gcd (shiftedTriangular (2 * k) n) (shiftedTriangular (2 * k) (n + 1)) =
      2 * Nat.gcd k (n + 1) := by
  rw [shiftedTriangular_gcd_consecutive_of_even_n (2 * k) hn, Nat.gcd_mul_left]

/-- Exact criterion for attaining the minimal even-shift GCD (`= 2`):
    `gcd(Q_{2k}(n), Q_{2k}(n + 1)) = 2 ↔ Coprime (T(n) + k) (n + 1)`. -/
theorem shiftedTriangular_gcd_consecutive_two_mul_eq_two_iff (k n : ℕ) :
    Nat.gcd (shiftedTriangular (2 * k) n) (shiftedTriangular (2 * k) (n + 1)) = 2 ↔
      Nat.Coprime (triangular n + k) (n + 1) := by
  rw [shiftedTriangular_gcd_consecutive_two_mul, Nat.Coprime]
  omega

/-- Peak GCD for any even `c ≥ 2`: at `n = c - 1`, `gcd(Q_c(c - 1), Q_c(c)) = 2 * c`. -/
theorem shiftedTriangular_gcd_consecutive_even_peak {c : ℕ} (hc : Even c) (hc2 : 2 ≤ c) :
    Nat.gcd (shiftedTriangular c (c - 1)) (shiftedTriangular c c) = 2 * c := by
  rcases hc with ⟨k, rfl⟩
  have hsub : k + k - 1 + 1 = k + k := by omega
  have hodd : Odd (k + k - 1) := ⟨k - 1, by omega⟩
  have h := shiftedTriangular_gcd_consecutive_of_odd_n (k + k) hodd
  rw [hsub] at h
  rw [h]
  have h2 : k + k + (k + k) = 2 * (k + k) := by ring
  rw [h2, Nat.gcd_self]

/-- Contrast with odd shifts (`c = 1`): NO even shift `c ∈ ℕ` achieves the minimal
    possible consecutive GCD (`= 2`) universally for all `n ∈ ℕ`. -/
theorem shiftedTriangular_no_universal_gcd_two_of_even {c : ℕ} (hc : Even c) :
    ¬ (∀ n : ℕ, Nat.gcd (shiftedTriangular c n) (shiftedTriangular c (n + 1)) = 2) := by
  intro hall
  by_cases hc0 : c = 0
  · subst hc0
    have h2 := hall 2
    have hgcd : Nat.gcd (shiftedTriangular 0 2) (shiftedTriangular 0 (2 + 1)) = 6 := by decide
    rw [hgcd] at h2
    omega
  · have hc2 : 2 ≤ c := by rcases hc with ⟨k, rfl⟩; omega
    have hpeak := shiftedTriangular_gcd_consecutive_even_peak hc hc2
    have hspec := hall (c - 1)
    have hsub : c - 1 + 1 = c := by omega
    rw [hsub] at hspec
    omega

/-! ## Version & Axiom Audit -/

#eval Lean.versionString

#print axioms example1_evals
#print axioms example1_odd_threeFree
#print axioms two_mul_triangular
#print axioms shiftedTriangular_eq_two_mul_triangular_add
#print axioms shiftedTriangular_zero_even
#print axioms shiftedTriangular_odd_of_odd
#print axioms sq_add_self_mod_three_ne_one
#print axioms shiftedTriangular_threeFree_of_mod_three_eq_two
#print axioms shiftedTriangular_succ_eq_add
#print axioms shiftedTriangular_succ_sub
#print axioms dvd_succ_of_dvd_consecutive
#print axioms theorem2_original_disproved
#print axioms dvd_mul_left_of_dvd'
#print axioms gcd_add_left_eq
#print axioms gcd_mul_add_eq
#print axioms shiftedTriangular_gcd_consecutive_eq
#print axioms shiftedTriangular_gcd_consecutive_odd
#print axioms shiftedTriangular_coprime_consecutive_iff_of_odd
#print axioms shiftedTriangular_forall_coprime_consecutive_iff_of_odd
#print axioms shiftedTriangular_zero_eq_triangular_zero_add
#print axioms theorem3_original_disproved
#print axioms triangular_pos_of_pos
#print axioms shiftedTriangular_gt_triangular_add_of_pos
#print axioms shiftedTriangular_gt_triangular_add_iff
#print axioms shiftedTriangular_ge_triangular_add
#print axioms shiftedTriangular_zero
#print axioms shiftedTriangular_one
#print axioms shiftedTriangular_odd_zero_one
#print axioms shiftedTriangular_coprime_zero_one
#print axioms shiftedTriangular_no_fixed_prime_divisor
#print axioms shiftedQuadPoly_eval_nat
#print axioms shiftedQuadPoly_coeff_zero
#print axioms shiftedQuadPoly_coeff_one
#print axioms shiftedQuadPoly_coeff_two
#print axioms shiftedQuadPoly_coeff_of_gt_two
#print axioms shiftedQuadPoly_natDegree
#print axioms shiftedQuadPoly_leadingCoeff
#print axioms shiftedQuadPoly_monic
#print axioms shiftedQuadPoly_disc_eq
#print axioms shiftedQuadPoly_disc_neg
#print axioms shiftedQuadPoly_irreducible_int
#print axioms shiftedTriangular_strictMono
#print axioms shiftedTriangular_infinitely_many_primes_of_bunyakovsky
#print axioms shiftedTriangular_infinitely_many_prime_values_of_bunyakovsky
#print axioms shiftedTriangular_even_of_even
#print axioms two_dvd_gcd_consecutive_of_even
#print axioms shiftedTriangular_not_coprime_consecutive_of_even
#print axioms shiftedTriangular_gcd_consecutive_two_mul
#print axioms shiftedTriangular_gcd_consecutive_of_even_n
#print axioms shiftedTriangular_gcd_consecutive_of_odd_n
#print axioms shiftedTriangular_gcd_consecutive_even_even
#print axioms shiftedTriangular_gcd_consecutive_two_mul_eq_two_iff
#print axioms shiftedTriangular_gcd_consecutive_even_peak
#print axioms shiftedTriangular_no_universal_gcd_two_of_even

end ShiftedTriangular
