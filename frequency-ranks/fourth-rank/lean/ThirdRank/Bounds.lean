import ThirdRank.Data
import LogBounds

namespace NagelRank.ThirdTable
open Real Frankl

def scale : ℕ := 10^12
def logPair (a b : ℕ) : ℚ × ℚ :=
  let z := LogBounds.negLog scale 20 a b
  (z.1 / (scale:ℚ), z.2 / (scale:ℚ))

theorem logPair_spec {a b : ℕ} (hab : a ≤ b) :
    ((logPair a b).1 : ℝ) ≤ log ((b:ℝ)/a) ∧
    log ((b:ℝ)/a) ≤ ((logPair a b).2 : ℝ) := by
  have z := LogBounds.negLog_spec scale 20 a b hab
  dsimp [logPair]
  push_cast
  constructor
  · apply (div_le_iff₀ (by norm_num [scale] : (0:ℝ) < scale)).2
    linarith only [z.1]
  · apply (le_div_iff₀ (by norm_num [scale] : (0:ℝ) < scale)).2
    linarith only [z.2]

theorem rat_parts {q : ℚ} (h : 0 ≤ q) (h1 : q ≤ 1) :
    q.num.natAbs ≤ q.den ∧ (q.num.natAbs:ℝ)/q.den = (q:ℝ) := by
  have hn := Int.natAbs_of_nonneg (Rat.num_nonneg.mpr h)
  have eq : (q.num.natAbs:ℚ)/q.den = q := by
    conv_rhs => rw [← Rat.num_div_den q]
    conv_rhs => rw [← hn, Int.cast_natCast]
  refine ⟨?_,by simpa only [Rat.cast_div,Rat.cast_natCast] using congrArg (fun t : ℚ => (t:ℝ)) eq⟩
  have z := (div_le_iff₀ (Nat.cast_pos.mpr q.den_pos : (0:ℚ)<q.den)).mp (eq.trans_le h1)
  rw [one_mul] at z
  exact Nat.cast_le.mp z

def ent (q : ℚ) : ℚ × ℚ :=
  let z := LogBounds.entropy scale 20 q.num.natAbs q.den
  (z.1/(scale:ℚ), z.2/(scale:ℚ))

theorem ent_spec {q : ℚ} (h : 0 ≤ q) (h1 : q ≤ 1) :
    ((ent q).1:ℝ) ≤ binEntropy q ∧ binEntropy q ≤ ((ent q).2:ℝ) := by
  obtain ⟨hn,he⟩ := rat_parts h h1
  have z := LogBounds.entropy_spec scale 20 _ _ q.den_pos hn
  rw [he] at z
  dsimp [ent]; push_cast
  constructor
  · apply (div_le_iff₀ (by norm_num [scale] : (0:ℝ)<scale)).2
    linarith only [z.1]
  · apply (le_div_iff₀ (by norm_num [scale] : (0:ℝ)<scale)).2
    linarith only [z.2]

def logHi (q : ℚ) : ℚ := (logPair q.num.natAbs q.den).2

theorem logHi_spec {q : ℚ} (h : 0 < q) (h1 : q ≤ 1) : -log (q:ℝ) ≤ (logHi q:ℝ) := by
  obtain ⟨hn,he⟩ := rat_parts h.le h1
  have z := (logPair_spec hn).2
  rw [← inv_div, log_inv,he] at z
  exact z

theorem neg_tangent {q v : ℝ} (hq : 0 ≤ q) (hv : 0 < v) :
    negMulLog q ≤ v-q-q*log v := by
  by_cases h : q=0
  · simp [h,hv.le]
  have t := mul_le_mul_of_nonneg_right (log_le_sub_one_of_pos (div_pos hv (lt_of_le_of_ne hq (Ne.symm h)))) hq
  rw [log_div hv.ne' h,sub_mul,sub_mul,div_mul_cancel₀ _ h,one_mul] at t
  unfold negMulLog; linarith

def tangent (m x : ℚ) : ℚ := x*logHi m + (1-x)*logHi (1-m)
noncomputable def tangentR (m : ℚ) (x : ℝ) := x*(logHi m:ℝ)+(1-x)*(logHi (1-m):ℝ)

theorem tangent_spec {m : ℚ} (hm : 0 < m) (hm1 : m < 1) {x : ℝ} (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    binEntropy x ≤ tangentR m x := by
  have m0 : (0:ℝ) < m := by exact_mod_cast hm
  have m1 : (m:ℝ) < 1 := by exact_mod_cast hm1
  have t := neg_tangent hx m0
  have u := neg_tangent (sub_nonneg.mpr hx1) (sub_pos.mpr m1)
  have v := mul_le_mul_of_nonneg_left (logHi_spec hm hm1.le) hx
  have w := mul_le_mul_of_nonneg_left (logHi_spec (sub_pos.mpr hm1) (by linarith : 1-m ≤ 1)) (sub_nonneg.mpr hx1)
  rw [Rat.cast_sub,Rat.cast_one] at w
  rw [binEntropy_eq_negMulLog_add_negMulLog_one_sub]
  unfold tangentR
  linarith

@[simp] theorem tangent_cast (m x : ℚ) : ((tangent m x : ℚ):ℝ) = tangentR m x := by
  simp [tangent,tangentR]
end NagelRank.ThirdTable
