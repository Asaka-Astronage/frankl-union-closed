import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

open Finset

namespace Coefficient11Audit

theorem threshold : (11 - 2 : ℚ) / (2 * (11 - 1)) = 9 / 20 := by
  norm_num

theorem core_frequency_gap (n M : ℝ) (hs : M - n + 4 ≠ 0) :
    (M / 2 - n + 4) / (M - n + 4) - 9 / 20 =
      (M - 11 * (n - 4)) / (20 * (M - n + 4)) := by
  field_simp
  ring

theorem deletion_proportion (n M : ℝ) (ha : M / 2 - n + 4 ≠ 0) :
    1 - (9 / 20) * (M - n + 4) / (M / 2 - n + 4) =
      (M - 11 * (n - 4)) / (20 * (M / 2 - n + 4)) := by
  generalize ha_def : M / 2 - n + 4 = a at ha ⊢
  field_simp [ha]
  linarith

theorem log_bound (n : ℝ) (hn : 62 ≤ n) :
    Real.log (11 * n / 2) < 81 * (n - 4) / 800 := by
  have exp_bound : (341 : ℝ) < Real.exp (2349 / 400) := by
    apply lt_of_lt_of_le _ (Real.sum_le_exp_of_nonneg (by norm_num) 11)
    norm_num [Finset.sum_range_succ, Nat.factorial]
  have base : Real.log 341 < (2349 : ℝ) / 400 := by
    calc
      Real.log 341 < Real.log (Real.exp (2349 / 400)) :=
        Real.log_lt_log (by norm_num) exp_bound
      _ = _ := Real.log_exp _
  have hn0 : 0 < n := by linarith
  have small := Real.log_le_sub_one_of_pos (show 0 < n / 62 by positivity)
  have grow : n / 62 - 1 ≤ 81 * (n - 62) / 800 := by linarith
  have step : 11 * n / 2 = 341 * (n / 62) := by ring
  rw [step, Real.log_mul (by norm_num) (by positivity)]
  linarith

theorem one_point_gap (n A B : ℝ) (hn : 62 ≤ n) (hB : 0 < B)
    (diff : A - B = n - 4) (hM : 2 * A ≤ 11 * n)
    (hp : 9 / 20 < B / (A + B)) :
    (1 - (9 / 20) / (B / (A + B))) * Real.log A <
      (9 / 20) * (1 - 9 / 20) * Real.log (A / B) := by
  have hA : 0 < A := by linarith
  have hsum : 0 < A + B := by positivity
  have n4 : 0 < n - 4 := by linarith
  have pB := (lt_div_iff₀ hsum).mp hp
  have hlog : Real.log A < 81 * (n - 4) / 800 :=
    (Real.log_le_log hA (by linarith)).trans_lt (log_bound n hn)
  have log_nonneg : 0 ≤ Real.log A := Real.log_nonneg (by linarith)
  have theta : 1 - (9 / 20) / (B / (A + B)) ≤ 44 / (20 * B) := by
    have same : 1 - (9 / 20) / (B / (A + B)) =
        (2 * A - 11 * (n - 4)) / (20 * B) := by
      rw [div_div_eq_mul_div]
      apply (eq_div_iff (by positivity : 20 * B ≠ 0)).mpr
      field_simp
      linarith
    rw [same]
    exact div_le_div_of_nonneg_right (by linarith) (by positivity)
  have ratio : 9 / (20 * B) < 1 / (A + B) := by
    apply (div_lt_div_iff₀ (by positivity : 0 < 20 * B) hsum).mpr
    linarith
  have lower_log : 2 * (n - 4) / (A + B) ≤ Real.log (A / B) := by
    have q : 0 ≤ (A - B) / B := div_nonneg (by linarith) hB.le
    have sum_ne : (A - B) / B + 2 ≠ 0 := by positivity
    convert Real.le_log_one_add_of_nonneg q using 1
    · rw [← diff]
      apply (div_eq_div_iff (ne_of_gt hsum) sum_ne).mpr
      field_simp
      ring
    · congr 1
      field_simp
      ring
  calc
    _ ≤ (44 / (20 * B)) * Real.log A := mul_le_mul_of_nonneg_right theta log_nonneg
    _ < (44 / (20 * B)) * (81 * (n - 4) / 800) := mul_lt_mul_of_pos_left hlog (by positivity)
    _ = (9 / (20 * B)) * ((9 / 20) * (1 - 9 / 20) * (2 * (n - 4))) := by ring
    _ < (1 / (A + B)) * ((9 / 20) * (1 - 9 / 20) * (2 * (n - 4))) :=
      mul_lt_mul_of_pos_right ratio (by positivity)
    _ = (9 / 20) * (1 - 9 / 20) * (2 * (n - 4) / (A + B)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left lower_log (by norm_num)

#print axioms threshold
#print axioms core_frequency_gap
#print axioms deletion_proportion
#print axioms log_bound
#print axioms one_point_gap

end Coefficient11Audit
