import FiberDecomp

/-!
# K4Fibers.lean
Purely algebraic, zero-enumeration, pure-kernel proofs of:
1. All `[4]` fiber inequalities for `k = 4` Weighted P2 (`uc4_top_slack_nonneg`,
   `uc4_tight_iff`, `uc4_join_slack_ge8`, `uc4_nontight_r_le_3slack`,
   `uc4_nontight_bit_bound`).
2. The `[4]` inductive lemmas powering `k = 5` (`5 * fiberInc ≥ 9 * fiberSize`).
-/

namespace Frankl

/-- Indicator `{0, 1}` of whether subset `s` lies in fiber bitmask `m`. -/
@[inline] def fbit (m s : Nat) : Nat := if m.testBit s then 1 else 0

theorem fbit_le_one (m s : Nat) : fbit m s ≤ 1 := by
  unfold fbit; split <;> omega

theorem fbit_eq_one_iff (m s : Nat) : fbit m s = 1 ↔ m.testBit s = true := by
  unfold fbit; cases m.testBit s <;> simp

theorem fbit_eq_zero_iff (m s : Nat) : fbit m s = 0 ↔ m.testBit s = false := by
  unfold fbit; cases m.testBit s <;> simp

theorem fbit_uc {m s t : Nat} (huc : IsFiberUC 4 m) (hs : s < 16) (ht : t < 16) :
    fbit m s + fbit m t ≤ 1 + fbit m (s ||| t) := by
  unfold fbit
  cases h1 : m.testBit s
  · simp; split <;> omega
  · cases h2 : m.testBit t
    · simp
    · have h3 : m.testBit (s ||| t) = true := huc s t hs ht h1 h2
      simp [h3]

theorem fbit_sub {m0 m1 s : Nat} (hsub : m0.testBit s = true → m1.testBit s = true) :
    fbit m0 s ≤ fbit m1 s := by
  unfold fbit
  cases h0 : m0.testBit s
  · simp
  · simp [hsub h0]

private theorem countMaskAux_step_true (m : Nat) (p : Nat → Bool) (n : Nat) (hp : p n = true) :
    countMaskAux m p (n + 1) = countMaskAux m p n + fbit m n := by
  simp [countMaskAux, hp, fbit]

private theorem countMaskAux_step_false (m : Nat) (p : Nat → Bool) (n : Nat) (hp : p n = false) :
    countMaskAux m p (n + 1) = countMaskAux m p n := by
  simp [countMaskAux, hp]

/-- Exact expansion of `fiberSize 4 m`. -/
theorem fiberSize4_eq (m : Nat) :
    fiberSize 4 m =
      fbit m 0 + (fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8) +
      (fbit m 3 + fbit m 5 + fbit m 6 + fbit m 9 + fbit m 10 + fbit m 12) +
      (fbit m 7 + fbit m 11 + fbit m 13 + fbit m 14) + fbit m 15 := by
  have h16 : (1 <<< 4 : Nat) = 16 := rfl
  unfold fiberSize
  rw [h16]
  simp only [countMaskAux, Bool.and_true]
  unfold fbit
  omega

theorem fiberBitInc4_0 (m : Nat) :
    fiberBitInc 4 m 0 =
      fbit m 1 + fbit m 3 + fbit m 5 + fbit m 7 +
      fbit m 9 + fbit m 11 + fbit m 13 + fbit m 15 := by
  have h16 : (1 <<< 4 : Nat) = 16 := rfl
  unfold fiberBitInc
  rw [h16]
  rw [countMaskAux_step_true _ _ 15 rfl, countMaskAux_step_false _ _ 14 rfl,
      countMaskAux_step_true _ _ 13 rfl, countMaskAux_step_false _ _ 12 rfl,
      countMaskAux_step_true _ _ 11 rfl, countMaskAux_step_false _ _ 10 rfl,
      countMaskAux_step_true _ _ 9 rfl,  countMaskAux_step_false _ _ 8 rfl,
      countMaskAux_step_true _ _ 7 rfl,  countMaskAux_step_false _ _ 6 rfl,
      countMaskAux_step_true _ _ 5 rfl,  countMaskAux_step_false _ _ 4 rfl,
      countMaskAux_step_true _ _ 3 rfl,  countMaskAux_step_false _ _ 2 rfl,
      countMaskAux_step_true _ _ 1 rfl,  countMaskAux_step_false _ _ 0 rfl]
  simp only [countMaskAux]
  omega

theorem fiberBitInc4_1 (m : Nat) :
    fiberBitInc 4 m 1 =
      fbit m 2 + fbit m 3 + fbit m 6 + fbit m 7 +
      fbit m 10 + fbit m 11 + fbit m 14 + fbit m 15 := by
  have h16 : (1 <<< 4 : Nat) = 16 := rfl
  unfold fiberBitInc
  rw [h16]
  rw [countMaskAux_step_true _ _ 15 rfl, countMaskAux_step_true _ _ 14 rfl,
      countMaskAux_step_false _ _ 13 rfl, countMaskAux_step_false _ _ 12 rfl,
      countMaskAux_step_true _ _ 11 rfl, countMaskAux_step_true _ _ 10 rfl,
      countMaskAux_step_false _ _ 9 rfl,  countMaskAux_step_false _ _ 8 rfl,
      countMaskAux_step_true _ _ 7 rfl,  countMaskAux_step_true _ _ 6 rfl,
      countMaskAux_step_false _ _ 5 rfl,  countMaskAux_step_false _ _ 4 rfl,
      countMaskAux_step_true _ _ 3 rfl,  countMaskAux_step_true _ _ 2 rfl,
      countMaskAux_step_false _ _ 1 rfl,  countMaskAux_step_false _ _ 0 rfl]
  simp only [countMaskAux]
  omega

theorem fiberBitInc4_2 (m : Nat) :
    fiberBitInc 4 m 2 =
      fbit m 4 + fbit m 5 + fbit m 6 + fbit m 7 +
      fbit m 12 + fbit m 13 + fbit m 14 + fbit m 15 := by
  have h16 : (1 <<< 4 : Nat) = 16 := rfl
  unfold fiberBitInc
  rw [h16]
  rw [countMaskAux_step_true _ _ 15 rfl, countMaskAux_step_true _ _ 14 rfl,
      countMaskAux_step_true _ _ 13 rfl, countMaskAux_step_true _ _ 12 rfl,
      countMaskAux_step_false _ _ 11 rfl, countMaskAux_step_false _ _ 10 rfl,
      countMaskAux_step_false _ _ 9 rfl,  countMaskAux_step_false _ _ 8 rfl,
      countMaskAux_step_true _ _ 7 rfl,  countMaskAux_step_true _ _ 6 rfl,
      countMaskAux_step_true _ _ 5 rfl,  countMaskAux_step_true _ _ 4 rfl,
      countMaskAux_step_false _ _ 3 rfl,  countMaskAux_step_false _ _ 2 rfl,
      countMaskAux_step_false _ _ 1 rfl,  countMaskAux_step_false _ _ 0 rfl]
  simp only [countMaskAux]
  omega

theorem fiberBitInc4_3 (m : Nat) :
    fiberBitInc 4 m 3 =
      fbit m 8 + fbit m 9 + fbit m 10 + fbit m 11 +
      fbit m 12 + fbit m 13 + fbit m 14 + fbit m 15 := by
  have h16 : (1 <<< 4 : Nat) = 16 := rfl
  unfold fiberBitInc
  rw [h16]
  rw [countMaskAux_step_true _ _ 15 rfl, countMaskAux_step_true _ _ 14 rfl,
      countMaskAux_step_true _ _ 13 rfl, countMaskAux_step_true _ _ 12 rfl,
      countMaskAux_step_true _ _ 11 rfl, countMaskAux_step_true _ _ 10 rfl,
      countMaskAux_step_true _ _ 9 rfl,  countMaskAux_step_true _ _ 8 rfl,
      countMaskAux_step_false _ _ 7 rfl, countMaskAux_step_false _ _ 6 rfl,
      countMaskAux_step_false _ _ 5 rfl, countMaskAux_step_false _ _ 4 rfl,
      countMaskAux_step_false _ _ 3 rfl, countMaskAux_step_false _ _ 2 rfl,
      countMaskAux_step_false _ _ 1 rfl, countMaskAux_step_false _ _ 0 rfl]
  simp only [countMaskAux]
  omega

theorem fiberInc4_eq (m : Nat) :
    fiberInc 4 m =
      (fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8) +
      2 * (fbit m 3 + fbit m 5 + fbit m 6 + fbit m 9 + fbit m 10 + fbit m 12) +
      3 * (fbit m 7 + fbit m 11 + fbit m 13 + fbit m 14) +
      4 * fbit m 15 := by
  unfold fiberInc
  simp only [fiberIncAux, Nat.zero_add]
  rw [fiberBitInc4_0, fiberBitInc4_1, fiberBitInc4_2, fiberBitInc4_3]
  omega

/-! ### The 6 Tight Pair-Fibers on `[4]` -/

def T01 : Nat := 32783  -- {0, 1, 2, 3, 15}
def T02 : Nat := 32819  -- {0, 1, 4, 5, 15}
def T03 : Nat := 33539  -- {0, 1, 8, 9, 15}
def T12 : Nat := 32853  -- {0, 2, 4, 6, 15}
def T13 : Nat := 34053  -- {0, 2, 8, 10, 15}
def T23 : Nat := 37137  -- {0, 4, 8, 12, 15}

def eqMask4 (m t : Nat) : Prop := ∀ s < 16, m.testBit s = t.testBit s

def isTight4 (m : Nat) : Prop :=
  eqMask4 m T01 ∨ eqMask4 m T02 ∨ eqMask4 m T03 ∨
  eqMask4 m T12 ∨ eqMask4 m T13 ∨ eqMask4 m T23

theorem eqMask4_iff_fbit (m t : Nat) :
    eqMask4 m t ↔
      fbit m 0 = fbit t 0 ∧ fbit m 1 = fbit t 1 ∧ fbit m 2 = fbit t 2 ∧ fbit m 3 = fbit t 3 ∧
      fbit m 4 = fbit t 4 ∧ fbit m 5 = fbit t 5 ∧ fbit m 6 = fbit t 6 ∧ fbit m 7 = fbit t 7 ∧
      fbit m 8 = fbit t 8 ∧ fbit m 9 = fbit t 9 ∧ fbit m 10 = fbit t 10 ∧ fbit m 11 = fbit t 11 ∧
      fbit m 12 = fbit t 12 ∧ fbit m 13 = fbit t 13 ∧ fbit m 14 = fbit t 14 ∧ fbit m 15 = fbit t 15 := by
  constructor
  · intro h
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    · unfold fbit; rw [h _ (by omega)]
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩ s hs
    have hEq : ∀ k, fbit m k = fbit t k → m.testBit k = t.testBit k := by
      intro k hk
      unfold fbit at hk
      cases hm : m.testBit k <;> cases ht : t.testBit k <;> simp [hm, ht] at hk ⊢
    match s with
    | 0 => exact hEq 0 h0
    | 1 => exact hEq 1 h1
    | 2 => exact hEq 2 h2
    | 3 => exact hEq 3 h3
    | 4 => exact hEq 4 h4
    | 5 => exact hEq 5 h5
    | 6 => exact hEq 6 h6
    | 7 => exact hEq 7 h7
    | 8 => exact hEq 8 h8
    | 9 => exact hEq 9 h9
    | 10 => exact hEq 10 h10
    | 11 => exact hEq 11 h11
    | 12 => exact hEq 12 h12
    | 13 => exact hEq 13 h13
    | 14 => exact hEq 14 h14
    | 15 => exact hEq 15 h15
    | n + 16 => omega

/-- Core `[4]` UC structural inequalities in one helper bundle. -/
theorem uc4_bounds (m : Nat) (huc : IsFiberUC 4 m) :
    fbit m 0 ≤ 1 ∧ fbit m 1 ≤ 1 ∧ fbit m 2 ≤ 1 ∧ fbit m 3 ≤ 1 ∧
    fbit m 4 ≤ 1 ∧ fbit m 5 ≤ 1 ∧ fbit m 6 ≤ 1 ∧ fbit m 7 ≤ 1 ∧
    fbit m 8 ≤ 1 ∧ fbit m 9 ≤ 1 ∧ fbit m 10 ≤ 1 ∧ fbit m 11 ≤ 1 ∧
    fbit m 12 ≤ 1 ∧ fbit m 13 ≤ 1 ∧ fbit m 14 ≤ 1 ∧ fbit m 15 ≤ 1 ∧
    fbit m 1 + fbit m 2 ≤ 1 + fbit m 3 ∧
    fbit m 1 + fbit m 4 ≤ 1 + fbit m 5 ∧
    fbit m 2 + fbit m 4 ≤ 1 + fbit m 6 ∧
    fbit m 1 + fbit m 8 ≤ 1 + fbit m 9 ∧
    fbit m 2 + fbit m 8 ≤ 1 + fbit m 10 ∧
    fbit m 4 + fbit m 8 ≤ 1 + fbit m 12 ∧
    fbit m 3 + fbit m 4 ≤ 1 + fbit m 7 ∧
    fbit m 3 + fbit m 8 ≤ 1 + fbit m 11 ∧
    fbit m 5 + fbit m 8 ≤ 1 + fbit m 13 ∧
    fbit m 6 + fbit m 8 ≤ 1 + fbit m 14 ∧
    fbit m 1 + fbit m 6 ≤ 1 + fbit m 7 ∧
    fbit m 2 + fbit m 5 ≤ 1 + fbit m 7 ∧
    fbit m 1 + fbit m 10 ≤ 1 + fbit m 11 ∧
    fbit m 2 + fbit m 9 ≤ 1 + fbit m 11 ∧
    fbit m 1 + fbit m 12 ≤ 1 + fbit m 13 ∧
    fbit m 4 + fbit m 9 ≤ 1 + fbit m 13 ∧
    fbit m 2 + fbit m 12 ≤ 1 + fbit m 14 ∧
    fbit m 4 + fbit m 10 ≤ 1 + fbit m 14 ∧
    fbit m 7 + fbit m 8 ≤ 1 + fbit m 15 := by
  refine ⟨fbit_le_one m 0, fbit_le_one m 1, fbit_le_one m 2, fbit_le_one m 3,
          fbit_le_one m 4, fbit_le_one m 5, fbit_le_one m 6, fbit_le_one m 7,
          fbit_le_one m 8, fbit_le_one m 9, fbit_le_one m 10, fbit_le_one m 11,
          fbit_le_one m 12, fbit_le_one m 13, fbit_le_one m 14, fbit_le_one m 15,
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega), fbit_uc huc (by omega) (by omega),
          fbit_uc huc (by omega) (by omega)⟩

/-- Cardinality-level profile bounds derived from `uc4_bounds` (instant `omega`, no branching). -/
theorem uc4_profile_bounds (m : Nat) (huc : IsFiberUC 4 m) :
    let a := fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8
    let p := fbit m 3 + fbit m 5 + fbit m 6 + fbit m 9 + fbit m 10 + fbit m 12
    let t := fbit m 7 + fbit m 11 + fbit m 13 + fbit m 14
    (a ≥ 2 → p ≥ 1) ∧
    (a ≥ 3 → p ≥ 3 ∧ t ≥ 1) ∧
    (a ≥ 4 → p = 6 ∧ t = 4 ∧ fbit m 15 = 1) := by
  have hb := uc4_bounds m huc
  -- Pairwise sum of the 6 singleton-pair inequalities: 3*a ≤ 6 + p!
  -- 3*a - 6 ≤ p already gives: a=3 ⇒ p ≥ 3, a=4 ⇒ p ≥ 6!
  -- And for a=2: if p=0 then each pair of singletons sums to ≤ 1, impossible when a ≥ 2!
  have h2 : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≥ 2 →
      fbit m 3 + fbit m 5 + fbit m 6 + fbit m 9 + fbit m 10 + fbit m 12 ≥ 1 := by
    omega
  have h3p : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≥ 3 →
      fbit m 3 + fbit m 5 + fbit m 6 + fbit m 9 + fbit m 10 + fbit m 12 ≥ 3 := by
    omega
  have h3t : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≥ 3 →
      fbit m 7 + fbit m 11 + fbit m 13 + fbit m 14 ≥ 1 := by
    intro ha
    by_cases h1 : fbit m 1 = 0
    · have : fbit m 2 = 1 ∧ fbit m 4 = 1 ∧ fbit m 8 = 1 := by omega
      omega
    · by_cases h2' : fbit m 2 = 0
      · have : fbit m 1 = 1 ∧ fbit m 4 = 1 ∧ fbit m 8 = 1 := by omega
        omega
      · by_cases h4 : fbit m 4 = 0
        · have : fbit m 1 = 1 ∧ fbit m 2 = 1 ∧ fbit m 8 = 1 := by omega
          omega
        · have : fbit m 1 = 1 ∧ fbit m 2 = 1 ∧ fbit m 4 = 1 := by omega
          omega
  have h4 : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≥ 4 →
      fbit m 3 + fbit m 5 + fbit m 6 + fbit m 9 + fbit m 10 + fbit m 12 = 6 ∧
      fbit m 7 + fbit m 11 + fbit m 13 + fbit m 14 = 4 ∧
      fbit m 15 = 1 := by
    omega
  exact ⟨h2, fun ha => ⟨h3p ha, h3t ha⟩, h4⟩

/-- Lemma 1: Every UC fiber on `[4]` containing `[4]` has `5 * I ≥ 8 * r` (`μ_4 = 2/5`). -/
theorem uc4_top_slack_nonneg (m : Nat) (huc : IsFiberUC 4 m) (htop : m.testBit 15 = true) :
    8 * fiberSize 4 m ≤ 5 * fiberInc 4 m := by
  have he : fbit m 0 ≤ 1 := fbit_le_one m 0
  have ha : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≤ 4 := by
    have := fbit_le_one m 1; have := fbit_le_one m 2; have := fbit_le_one m 4; have := fbit_le_one m 8; omega
  have hp := uc4_profile_bounds m huc
  have h15 : fbit m 15 = 1 := (fbit_eq_one_iff m 15).2 htop
  rw [fiberSize4_eq, fiberInc4_eq]
  omega

private theorem fbit_T01 :
    fbit T01 0 = 1 ∧ fbit T01 1 = 1 ∧ fbit T01 2 = 1 ∧ fbit T01 3 = 1 ∧
    fbit T01 4 = 0 ∧ fbit T01 5 = 0 ∧ fbit T01 6 = 0 ∧ fbit T01 7 = 0 ∧
    fbit T01 8 = 0 ∧ fbit T01 9 = 0 ∧ fbit T01 10 = 0 ∧ fbit T01 11 = 0 ∧
    fbit T01 12 = 0 ∧ fbit T01 13 = 0 ∧ fbit T01 14 = 0 ∧ fbit T01 15 = 1 := by decide
private theorem fbit_T02 :
    fbit T02 0 = 1 ∧ fbit T02 1 = 1 ∧ fbit T02 2 = 0 ∧ fbit T02 3 = 0 ∧
    fbit T02 4 = 1 ∧ fbit T02 5 = 1 ∧ fbit T02 6 = 0 ∧ fbit T02 7 = 0 ∧
    fbit T02 8 = 0 ∧ fbit T02 9 = 0 ∧ fbit T02 10 = 0 ∧ fbit T02 11 = 0 ∧
    fbit T02 12 = 0 ∧ fbit T02 13 = 0 ∧ fbit T02 14 = 0 ∧ fbit T02 15 = 1 := by decide
private theorem fbit_T03 :
    fbit T03 0 = 1 ∧ fbit T03 1 = 1 ∧ fbit T03 2 = 0 ∧ fbit T03 3 = 0 ∧
    fbit T03 4 = 0 ∧ fbit T03 5 = 0 ∧ fbit T03 6 = 0 ∧ fbit T03 7 = 0 ∧
    fbit T03 8 = 1 ∧ fbit T03 9 = 1 ∧ fbit T03 10 = 0 ∧ fbit T03 11 = 0 ∧
    fbit T03 12 = 0 ∧ fbit T03 13 = 0 ∧ fbit T03 14 = 0 ∧ fbit T03 15 = 1 := by decide
private theorem fbit_T12 :
    fbit T12 0 = 1 ∧ fbit T12 1 = 0 ∧ fbit T12 2 = 1 ∧ fbit T12 3 = 0 ∧
    fbit T12 4 = 1 ∧ fbit T12 5 = 0 ∧ fbit T12 6 = 1 ∧ fbit T12 7 = 0 ∧
    fbit T12 8 = 0 ∧ fbit T12 9 = 0 ∧ fbit T12 10 = 0 ∧ fbit T12 11 = 0 ∧
    fbit T12 12 = 0 ∧ fbit T12 13 = 0 ∧ fbit T12 14 = 0 ∧ fbit T12 15 = 1 := by decide
private theorem fbit_T13 :
    fbit T13 0 = 1 ∧ fbit T13 1 = 0 ∧ fbit T13 2 = 1 ∧ fbit T13 3 = 0 ∧
    fbit T13 4 = 0 ∧ fbit T13 5 = 0 ∧ fbit T13 6 = 0 ∧ fbit T13 7 = 0 ∧
    fbit T13 8 = 1 ∧ fbit T13 9 = 0 ∧ fbit T13 10 = 1 ∧ fbit T13 11 = 0 ∧
    fbit T13 12 = 0 ∧ fbit T13 13 = 0 ∧ fbit T13 14 = 0 ∧ fbit T13 15 = 1 := by decide
private theorem fbit_T23 :
    fbit T23 0 = 1 ∧ fbit T23 1 = 0 ∧ fbit T23 2 = 0 ∧ fbit T23 3 = 0 ∧
    fbit T23 4 = 1 ∧ fbit T23 5 = 0 ∧ fbit T23 6 = 0 ∧ fbit T23 7 = 0 ∧
    fbit T23 8 = 1 ∧ fbit T23 9 = 0 ∧ fbit T23 10 = 0 ∧ fbit T23 11 = 0 ∧
    fbit T23 12 = 1 ∧ fbit T23 13 = 0 ∧ fbit T23 14 = 0 ∧ fbit T23 15 = 1 := by decide

/-- Lemma 2: Equality `5 * I = 8 * r` holds iff `m` is one of the 6 tight pair-fibers `T_ij`. -/
theorem uc4_tight_iff (m : Nat) (huc : IsFiberUC 4 m) (htop : m.testBit 15 = true) :
    8 * fiberSize 4 m = 5 * fiberInc 4 m ↔ isTight4 m := by
  have h15 : fbit m 15 = 1 := (fbit_eq_one_iff m 15).2 htop
  rw [fiberSize4_eq, fiberInc4_eq]
  constructor
  · intro heq
    have he : fbit m 0 ≤ 1 := fbit_le_one m 0
    have ha : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≤ 4 := by
      have := fbit_le_one m 1; have := fbit_le_one m 2; have := fbit_le_one m 4; have := fbit_le_one m 8; omega
    have hp := uc4_profile_bounds m huc
    have hprof :
        fbit m 0 = 1 ∧
        fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 = 2 ∧
        fbit m 3 + fbit m 5 + fbit m 6 + fbit m 9 + fbit m 10 + fbit m 12 = 1 ∧
        fbit m 7 + fbit m 11 + fbit m 13 + fbit m 14 = 0 := by omega
    clear he ha hp heq
    have hb1 : fbit m 1 ≤ 1 := fbit_le_one m 1
    have hb2 : fbit m 2 ≤ 1 := fbit_le_one m 2
    have hb4 : fbit m 4 ≤ 1 := fbit_le_one m 4
    have hb8 : fbit m 8 ≤ 1 := fbit_le_one m 8
    have hu12 : fbit m 1 + fbit m 2 ≤ 1 + fbit m 3 := fbit_uc huc (by omega) (by omega)
    have hu14 : fbit m 1 + fbit m 4 ≤ 1 + fbit m 5 := fbit_uc huc (by omega) (by omega)
    have hu24 : fbit m 2 + fbit m 4 ≤ 1 + fbit m 6 := fbit_uc huc (by omega) (by omega)
    have hu18 : fbit m 1 + fbit m 8 ≤ 1 + fbit m 9 := fbit_uc huc (by omega) (by omega)
    have hu28 : fbit m 2 + fbit m 8 ≤ 1 + fbit m 10 := fbit_uc huc (by omega) (by omega)
    have hu48 : fbit m 4 + fbit m 8 ≤ 1 + fbit m 12 := fbit_uc huc (by omega) (by omega)
    unfold isTight4
    by_cases h1 : fbit m 1 = 1
    · by_cases h2 : fbit m 2 = 1
      · left; rw [eqMask4_iff_fbit]; have := fbit_T01; omega
      · by_cases h4 : fbit m 4 = 1
        · right; left; rw [eqMask4_iff_fbit]; have := fbit_T02; omega
        · right; right; left; rw [eqMask4_iff_fbit]; have := fbit_T03; omega
    · by_cases h2 : fbit m 2 = 1
      · by_cases h4 : fbit m 4 = 1
        · right; right; right; left; rw [eqMask4_iff_fbit]; have := fbit_T12; omega
        · right; right; right; right; left; rw [eqMask4_iff_fbit]; have := fbit_T13; omega
      · right; right; right; right; right; rw [eqMask4_iff_fbit]; have := fbit_T23; omega
  · intro ht
    rcases ht with h | h | h | h | h | h
    · rw [eqMask4_iff_fbit] at h; have := fbit_T01; omega
    · rw [eqMask4_iff_fbit] at h; have := fbit_T02; omega
    · rw [eqMask4_iff_fbit] at h; have := fbit_T03; omega
    · rw [eqMask4_iff_fbit] at h; have := fbit_T12; omega
    · rw [eqMask4_iff_fbit] at h; have := fbit_T13; omega
    · rw [eqMask4_iff_fbit] at h; have := fbit_T23; omega

/-- Lemma 3: Join of any two distinct tight pair-fibers has `slack = 5*I - 8*r ≥ 8`! -/
theorem uc4_join_slack_ge8 (t1 t2 m : Nat)
    (ht1 : isTight4 t1) (ht2 : isTight4 t2) (hne : ¬ eqMask4 t1 t2)
    (huc : IsFiberUC 4 m) (htop : m.testBit 15 = true)
    (hsub : ∀ s < 16, (t1.testBit s = true ∨ t2.testBit s = true) → m.testBit s = true) :
    8 * fiberSize 4 m + 8 ≤ 5 * fiberInc 4 m := by
  have he : fbit m 0 ≤ 1 := fbit_le_one m 0
  have ha : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≤ 4 := by
    have := fbit_le_one m 1; have := fbit_le_one m 2; have := fbit_le_one m 4; have := fbit_le_one m 8; omega
  have hp := uc4_profile_bounds m huc
  have h15 : fbit m 15 = 1 := (fbit_eq_one_iff m 15).2 htop
  have hsing : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≥ 3 := by
    have hs1 : fbit t1 1 ≤ fbit m 1 ∧ fbit t1 2 ≤ fbit m 2 ∧ fbit t1 4 ≤ fbit m 4 ∧ fbit t1 8 ≤ fbit m 8 :=
      ⟨fbit_sub (fun h => hsub 1 (by omega) (Or.inl h)),
       fbit_sub (fun h => hsub 2 (by omega) (Or.inl h)),
       fbit_sub (fun h => hsub 4 (by omega) (Or.inl h)),
       fbit_sub (fun h => hsub 8 (by omega) (Or.inl h))⟩
    have hs2 : fbit t2 1 ≤ fbit m 1 ∧ fbit t2 2 ≤ fbit m 2 ∧ fbit t2 4 ≤ fbit m 4 ∧ fbit t2 8 ≤ fbit m 8 :=
      ⟨fbit_sub (fun h => hsub 1 (by omega) (Or.inr h)),
       fbit_sub (fun h => hsub 2 (by omega) (Or.inr h)),
       fbit_sub (fun h => hsub 4 (by omega) (Or.inr h)),
       fbit_sub (fun h => hsub 8 (by omega) (Or.inr h))⟩
    have hneq_case : ∀ a b, eqMask4 t1 a → eqMask4 t2 b → a = b → False := by
      intro a b ha hb' hab
      subst hab
      apply hne
      intro s hs
      rw [ha s hs, hb' s hs]
    have hget : ∀ t c s, eqMask4 t c → s < 16 → fbit t s = fbit c s := by
      intro t c s h hs; unfold fbit; rw [h s hs]
    have hv :
        (fbit T01 1 = 1 ∧ fbit T01 2 = 1) ∧
        (fbit T02 1 = 1 ∧ fbit T02 4 = 1) ∧
        (fbit T03 1 = 1 ∧ fbit T03 8 = 1) ∧
        (fbit T12 2 = 1 ∧ fbit T12 4 = 1) ∧
        (fbit T13 2 = 1 ∧ fbit T13 8 = 1) ∧
        (fbit T23 4 = 1 ∧ fbit T23 8 = 1) := by decide
    rcases ht1 with h1 | h1 | h1 | h1 | h1 | h1 <;>
    rcases ht2 with h2 | h2 | h2 | h2 | h2 | h2
    all_goals first
      | exact False.elim (hneq_case _ _ h1 h2 rfl)
      | (have := hget t1 _ 1 h1 (by omega); have := hget t1 _ 2 h1 (by omega);
         have := hget t1 _ 4 h1 (by omega); have := hget t1 _ 8 h1 (by omega);
         have := hget t2 _ 1 h2 (by omega); have := hget t2 _ 2 h2 (by omega);
         have := hget t2 _ 4 h2 (by omega); have := hget t2 _ 8 h2 (by omega);
         omega)
  rw [fiberSize4_eq, fiberInc4_eq]
  omega

/-- Lemma 4: Every non-tight UC fiber on `[4]` containing `[4]` satisfies `r ≤ 3 * slack` (`5r ≤ 3I`). -/
theorem uc4_nontight_r_le_3slack (m : Nat) (huc : IsFiberUC 4 m)
    (htop : m.testBit 15 = true) (hnt : ¬ isTight4 m) :
    5 * fiberSize 4 m ≤ 3 * fiberInc 4 m := by
  have hne : 8 * fiberSize 4 m ≠ 5 * fiberInc 4 m := fun h => hnt ((uc4_tight_iff m huc htop).1 h)
  have he : fbit m 0 ≤ 1 := fbit_le_one m 0
  have ha : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≤ 4 := by
    have := fbit_le_one m 1; have := fbit_le_one m 2; have := fbit_le_one m 4; have := fbit_le_one m 8; omega
  have hp := uc4_profile_bounds m huc
  have h15 : fbit m 15 = 1 := (fbit_eq_one_iff m 15).2 htop
  rw [fiberSize4_eq, fiberInc4_eq] at hne ⊢
  omega

/-- Helper: On 3 coordinates `{c1, c2, c3}` avoiding bit `b`, if `a0 = 2` and `p0 ≥ 2` then `t0 = 1`. -/
private theorem uc4_avoid_bit_aux (e0 a0 p0 t0 a1 p1 t1 : Nat)
    (he0 : e0 ≤ 1) (ha0 : a0 ≤ 3) (ha1 : a1 ≤ 1)
    (h1 : a0 ≥ 2 → p0 ≥ 1)
    (h2 : a0 ≥ 3 → p0 ≥ 3 ∧ t0 ≥ 1)
    (h3 : a0 = 2 → p0 ≥ 2 → t0 ≥ 1)
    (h4 : a0 ≥ 1 → a1 = 1 → p1 ≥ 1)
    (h5 : a0 ≥ 2 → a1 = 1 → p1 ≥ 2 ∧ t1 ≥ 1)
    (hnt : ¬ (e0 = 1 ∧ a0 = 2 ∧ p0 = 1 ∧ t0 = 0 ∧ a1 = 0 ∧ p1 = 0 ∧ t1 = 0)) :
    24 * (e0 + a0 + p0 + t0 + a1 + p1 + t1 + 1) ≤
      8 * (a1 + p1 + t1 + 1) +
      13 * (a0 + 2 * p0 + 3 * t0 + a1 + 2 * p1 + 3 * t1 + 4) := by
  omega

/-- Helper: Generic 3+1 coordinate split for `uc4_nontight_bit_bound` (fast, zero branching). -/
private theorem uc4_avoid_bit_generic
    (e s1 s2 s3 p12 p13 p23 t123 sb p1b p2b p3b t12b t13b t23b : Nat)
    (he : e ≤ 1) (_hs1 : s1 ≤ 1) (hs2 : s2 ≤ 1) (_hs3 : s3 ≤ 1)
    (hp12 : p12 ≤ 1) (hp13 : p13 ≤ 1) (hp23 : p23 ≤ 1) (ht123 : t123 ≤ 1)
    (hsb : sb ≤ 1) (hp1b : p1b ≤ 1) (hp2b : p2b ≤ 1) (hp3b : p3b ≤ 1)
    (ht12b : t12b ≤ 1) (ht13b : t13b ≤ 1) (ht23b : t23b ≤ 1)
    (u12 : s1 + s2 ≤ 1 + p12) (u13 : s1 + s3 ≤ 1 + p13) (u23 : s2 + s3 ≤ 1 + p23)
    (u123a : p12 + s3 ≤ 1 + t123) (u123b : p13 + s2 ≤ 1 + t123) (u123c : p23 + s1 ≤ 1 + t123)
    (u1b : s1 + sb ≤ 1 + p1b) (u2b : s2 + sb ≤ 1 + p2b) (u3b : s3 + sb ≤ 1 + p3b)
    (u12b : p12 + sb ≤ 1 + t12b) (u13b : p13 + sb ≤ 1 + t13b) (u23b : p23 + sb ≤ 1 + t23b)
    (hne : 8 * (e + (s1 + s2 + s3 + sb) + (p12 + p13 + p23 + p1b + p2b + p3b) + (t123 + t12b + t13b + t23b) + 1) ≠
           5 * ((s1 + s2 + s3 + sb) + 2 * (p12 + p13 + p23 + p1b + p2b + p3b) + 3 * (t123 + t12b + t13b + t23b) + 4)) :
    24 * (e + (s1 + s2 + s3 + sb) + (p12 + p13 + p23 + p1b + p2b + p3b) + (t123 + t12b + t13b + t23b) + 1) ≤
      8 * (sb + p1b + p2b + p3b + t12b + t13b + t23b + 1) +
      13 * ((s1 + s2 + s3 + sb) + 2 * (p12 + p13 + p23 + p1b + p2b + p3b) + 3 * (t123 + t12b + t13b + t23b) + 4) := by
  let a0 := s1 + s2 + s3
  let p0 := p12 + p13 + p23
  let p1 := p1b + p2b + p3b
  let t1 := t12b + t13b + t23b
  have h1 : a0 ≥ 2 → p0 ≥ 1 := by omega
  have h2 : a0 ≥ 3 → p0 ≥ 3 ∧ t123 ≥ 1 := by omega
  have h3 : a0 = 2 → p0 ≥ 2 → t123 ≥ 1 := by omega
  have h4 : a0 ≥ 1 → sb = 1 → p1 ≥ 1 := by omega
  have h5 : a0 ≥ 2 → sb = 1 → p1 ≥ 2 ∧ t1 ≥ 1 := by omega
  have hnt : ¬ (e = 1 ∧ a0 = 2 ∧ p0 = 1 ∧ t123 = 0 ∧ sb = 0 ∧ p1 = 0 ∧ t1 = 0) := by omega
  have h := uc4_avoid_bit_aux e a0 p0 t123 sb p1 t1 he (by omega) hsb h1 h2 h3 h4 h5 hnt
  omega

/-- Lemma 5: Exact `-13/8` bit inequality on every non-tight UC fiber on `[4]` containing `[4]`:
    `8 * (5 * I_i) + 13 * (5 * I - 8 * r) ≥ 16 * r`, simplified to `24 * r ≤ 8 * I_i + 13 * I`. -/
theorem uc4_nontight_bit_bound (m : Nat) (huc : IsFiberUC 4 m)
    (htop : m.testBit 15 = true) (hnt : ¬ isTight4 m) (i : Nat) (hi : i < 4) :
    24 * fiberSize 4 m ≤ 8 * fiberBitInc 4 m i + 13 * fiberInc 4 m := by
  have hne : 8 * fiberSize 4 m ≠ 5 * fiberInc 4 m := fun h => hnt ((uc4_tight_iff m huc htop).1 h)
  have h15 : fbit m 15 = 1 := (fbit_eq_one_iff m 15).2 htop
  rw [fiberSize4_eq, fiberInc4_eq] at hne ⊢
  match i with
  | 0 =>
    rw [fiberBitInc4_0]
    have h := uc4_avoid_bit_generic
      (fbit m 0) (fbit m 2) (fbit m 4) (fbit m 8)
      (fbit m 6) (fbit m 10) (fbit m 12) (fbit m 14)
      (fbit m 1) (fbit m 3) (fbit m 5) (fbit m 9)
      (fbit m 7) (fbit m 11) (fbit m 13)
      (fbit_le_one m 0) (fbit_le_one m 2) (fbit_le_one m 4) (fbit_le_one m 8)
      (fbit_le_one m 6) (fbit_le_one m 10) (fbit_le_one m 12) (fbit_le_one m 14)
      (fbit_le_one m 1) (fbit_le_one m 3) (fbit_le_one m 5) (fbit_le_one m 9)
      (fbit_le_one m 7) (fbit_le_one m 11) (fbit_le_one m 13)
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (by omega)
    omega
  | 1 =>
    rw [fiberBitInc4_1]
    have h := uc4_avoid_bit_generic
      (fbit m 0) (fbit m 1) (fbit m 4) (fbit m 8)
      (fbit m 5) (fbit m 9) (fbit m 12) (fbit m 13)
      (fbit m 2) (fbit m 3) (fbit m 6) (fbit m 10)
      (fbit m 7) (fbit m 11) (fbit m 14)
      (fbit_le_one m 0) (fbit_le_one m 1) (fbit_le_one m 4) (fbit_le_one m 8)
      (fbit_le_one m 5) (fbit_le_one m 9) (fbit_le_one m 12) (fbit_le_one m 13)
      (fbit_le_one m 2) (fbit_le_one m 3) (fbit_le_one m 6) (fbit_le_one m 10)
      (fbit_le_one m 7) (fbit_le_one m 11) (fbit_le_one m 14)
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (by omega)
    omega
  | 2 =>
    rw [fiberBitInc4_2]
    have h := uc4_avoid_bit_generic
      (fbit m 0) (fbit m 1) (fbit m 2) (fbit m 8)
      (fbit m 3) (fbit m 9) (fbit m 10) (fbit m 11)
      (fbit m 4) (fbit m 5) (fbit m 6) (fbit m 12)
      (fbit m 7) (fbit m 13) (fbit m 14)
      (fbit_le_one m 0) (fbit_le_one m 1) (fbit_le_one m 2) (fbit_le_one m 8)
      (fbit_le_one m 3) (fbit_le_one m 9) (fbit_le_one m 10) (fbit_le_one m 11)
      (fbit_le_one m 4) (fbit_le_one m 5) (fbit_le_one m 6) (fbit_le_one m 12)
      (fbit_le_one m 7) (fbit_le_one m 13) (fbit_le_one m 14)
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (by omega)
    omega
  | 3 =>
    rw [fiberBitInc4_3]
    have h := uc4_avoid_bit_generic
      (fbit m 0) (fbit m 1) (fbit m 2) (fbit m 4)
      (fbit m 3) (fbit m 5) (fbit m 6) (fbit m 7)
      (fbit m 8) (fbit m 9) (fbit m 10) (fbit m 12)
      (fbit m 11) (fbit m 13) (fbit m 14)
      (fbit_le_one m 0) (fbit_le_one m 1) (fbit_le_one m 2) (fbit_le_one m 4)
      (fbit_le_one m 3) (fbit_le_one m 5) (fbit_le_one m 6) (fbit_le_one m 7)
      (fbit_le_one m 8) (fbit_le_one m 9) (fbit_le_one m 10) (fbit_le_one m 12)
      (fbit_le_one m 11) (fbit_le_one m 13) (fbit_le_one m 14)
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega)) (fbit_uc huc (by omega) (by omega))
      (by omega)
    omega
  | n + 4 => omega

/-! ### Inductive `[4]` Lemmas for `k = 5` -/

/-- For EVERY UC family `m` on `[4]` (even without `[4]`), `9 * r ≤ 5 * I + 16`. -/
theorem uc4_all_5I_9r (m : Nat) (huc : IsFiberUC 4 m) :
    9 * fiberSize 4 m ≤ 5 * fiberInc 4 m + 16 := by
  have he : fbit m 0 ≤ 1 := fbit_le_one m 0
  have ha : fbit m 1 + fbit m 2 + fbit m 4 + fbit m 8 ≤ 4 := by
    have := fbit_le_one m 1; have := fbit_le_one m 2; have := fbit_le_one m 4; have := fbit_le_one m 8; omega
  have hp := uc4_profile_bounds m huc
  rw [fiberSize4_eq, fiberInc4_eq]
  omega

/-- If `[4] ∈ m` and `∅ ∉ m`, then `5 * I ≥ 4 * r + 16` (no UC even needed!). -/
theorem uc4_top_no0_5I_4r (m : Nat) (htop : m.testBit 15 = true) (hno0 : m.testBit 0 = false) :
    4 * fiberSize 4 m + 16 ≤ 5 * fiberInc 4 m := by
  have h0 : fbit m 0 = 0 := (fbit_eq_zero_iff m 0).2 hno0
  have h15 : fbit m 15 = 1 := (fbit_eq_one_iff m 15).2 htop
  rw [fiberSize4_eq, fiberInc4_eq]
  omega

/-- If `∅, [4] ∈ m1` and `5 * I(m1) < 4 * r(m1) + 16`, then for any `m0 ⊆ m1`,
    `9 * r(m0) + 4 * r(m1) ≤ 5 * I(m0) + 5 * I(m1)`. -/
theorem uc4_top_with0_small (m1 m0 : Nat) (huc1 : IsFiberUC 4 m1)
    (h0 : m1.testBit 0 = true) (htop : m1.testBit 15 = true)
    (hsmall : 5 * fiberInc 4 m1 < 4 * fiberSize 4 m1 + 16)
    (hsub : ∀ s < 16, m0.testBit s = true → m1.testBit s = true) :
    9 * fiberSize 4 m0 + 4 * fiberSize 4 m1 ≤ 5 * fiberInc 4 m0 + 5 * fiberInc 4 m1 := by
  have hp1 := uc4_profile_bounds m1 huc1
  have hf0 : fbit m1 0 = 1 := (fbit_eq_one_iff m1 0).2 h0
  have hf15 : fbit m1 15 = 1 := (fbit_eq_one_iff m1 15).2 htop
  have hs0 : fbit m0 0 ≤ fbit m1 0 := fbit_sub (hsub 0 (by omega))
  have hsa : fbit m0 1 + fbit m0 2 + fbit m0 4 + fbit m0 8 ≤
      fbit m1 1 + fbit m1 2 + fbit m1 4 + fbit m1 8 := by
    have := fbit_sub (hsub 1 (by omega)); have := fbit_sub (hsub 2 (by omega))
    have := fbit_sub (hsub 4 (by omega)); have := fbit_sub (hsub 8 (by omega)); omega
  have hsp : fbit m0 3 + fbit m0 5 + fbit m0 6 + fbit m0 9 + fbit m0 10 + fbit m0 12 ≤
      fbit m1 3 + fbit m1 5 + fbit m1 6 + fbit m1 9 + fbit m1 10 + fbit m1 12 := by
    have := fbit_sub (hsub 3 (by omega)); have := fbit_sub (hsub 5 (by omega))
    have := fbit_sub (hsub 6 (by omega)); have := fbit_sub (hsub 9 (by omega))
    have := fbit_sub (hsub 10 (by omega)); have := fbit_sub (hsub 12 (by omega)); omega
  have hst : fbit m0 7 + fbit m0 11 + fbit m0 13 + fbit m0 14 ≤
      fbit m1 7 + fbit m1 11 + fbit m1 13 + fbit m1 14 := by
    have := fbit_sub (hsub 7 (by omega)); have := fbit_sub (hsub 11 (by omega))
    have := fbit_sub (hsub 13 (by omega)); have := fbit_sub (hsub 14 (by omega)); omega
  rw [fiberSize4_eq, fiberInc4_eq] at hsmall ⊢
  rw [fiberSize4_eq, fiberInc4_eq]
  omega

end Frankl
