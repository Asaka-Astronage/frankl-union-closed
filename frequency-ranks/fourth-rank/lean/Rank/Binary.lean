import ScalarEnvelope
import DiagonalMean
import Mathlib.Analysis.Complex.ExponentialBounds

namespace NagelRank.Binary
open Real Frankl.Scalar

def c : ℚ := 323/200
def Valid (l r : ℚ) : Prop := ∀ x : ℝ, (l : ℝ) ≤ x → x ≤ (r : ℝ) →
  (c:ℝ)*x*binEntropy x ≤ binEntropy (x^2)

def cell (l r : ℚ) : Bool :=
  decide (0 ≤ l ∧ r ≤ 1 ∧ c*r*realVal (envelope l r).2 ≤ realVal (envelope (l^2) (r^2)).1)

theorem cell_sound {l r : ℚ} (h : cell l r) : Valid l r := by
  obtain ⟨hl,hr,test⟩ := of_decide_eq_true h
  intro x hx hy
  have l0 : 0 ≤ (l:ℝ) := by exact_mod_cast hl
  have r1 : (r:ℝ) ≤ 1 := by exact_mod_cast hr
  have r0 := l0.trans (hx.trans hy)
  have up := (envelope_spec hl hr hx hy).2
  have low := (envelope_spec (l:=l^2) (r:=r^2) (x:=x^2) (sq_nonneg _)
      (pow_le_one₀ (by exact_mod_cast r0) hr)
      (by push_cast; exact pow_le_pow_left₀ l0 hx 2)
      (by push_cast; exact pow_le_pow_left₀ (l0.trans hx) hy 2)).1
  have ct : (c:ℝ)*r*(realVal (envelope l r).2:ℝ) ≤ (realVal (envelope (l^2) (r^2)).1:ℝ) :=
    by exact_mod_cast test
  have c0 : (0:ℝ) ≤ c := by norm_num [c]
  exact (mul_le_mul (mul_le_mul_of_nonneg_left hy c0) up
    (binEntropy_nonneg (l0.trans hx) (hy.trans r1)) (mul_nonneg c0 r0)).trans (ct.trans low)

def check (l r : ℚ) : ℕ → Bool
  | 0 => cell l r
  | n+1 => cell l r || (check l ((l+r)/2) n && check ((l+r)/2) r n)

theorem check_sound {l r : ℚ} {n : ℕ} (h : check l r n) : Valid l r := by
  induction n generalizing l r with
  | zero => exact cell_sound h
  | succ n ih =>
    rcases Bool.or_eq_true_iff.mp h with h | h
    · exact cell_sound h
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp h
    intro x hx hy
    rcases le_total x (((l+r)/2:ℚ):ℝ) with h | h
    · exact ih a x hx h
    · exact ih b x h hy

private theorem h_sandwich {p : ℝ} (hp : p ∈ Set.Icc (0:ℝ) 1) :
    p*(-log p) ≤ binEntropy p ∧ binEntropy p ≤ p*(1-log p) := by
  have pos := sub_nonneg.mpr hp.2
  have lo : 0 ≤ -(1-p)*log (1-p) :=
    mul_nonneg_of_nonpos_of_nonpos (by linarith) (log_nonpos pos (by linarith [hp.1]))
  have hi := Real.negMulLog_le_one_sub_self pos
  simp only [Real.negMulLog] at hi
  simp only [binEntropy, log_inv]
  constructor <;> linarith only [lo,hi]

private theorem log_million : 13 < log 1000000 ∧ log 1000000 < 14 := by
  rw [show (1000000:ℝ) = 10^6 by norm_num, log_pow, log_ten_eq]
  norm_num only [Nat.cast_ofNat]
  constructor <;> linarith [log_two_gt_d9, log_five_gt_d9, log_two_lt_d9, log_five_lt_d9]

private theorem log_small {x : ℝ} (hx : 0 < x) (hs : x ≤ 1/1000000) : 13 < -log x := by
  have := log_le_log hx hs
  rw [one_div,log_inv] at this
  linarith [log_million.1]

theorem left {x : ℝ} (hx : 0 ≤ x) (hs : x ≤ 1/1000000) :
    (c:ℝ)*x*binEntropy x ≤ binEntropy (x^2) := by
  rcases hx.eq_or_lt with h | h
  · subst x; simp
  have xx : x ∈ Set.Icc (0:ℝ) 1 := ⟨hx, by linarith⟩
  have up := (h_sandwich xx).2
  have lo := (h_sandwich (p:=x^2) ⟨sq_nonneg _,pow_le_one₀ hx xx.2⟩).1
  rw [log_pow] at lo
  have aux := mul_le_mul_of_nonneg_left up hx
  have key := mul_le_mul_of_nonneg_left (log_small h hs).le (sq_nonneg x)
  norm_num [c] at *
  linarith only [aux,lo,key,sq_nonneg x]

theorem right {x : ℝ} (hs : 999999/1000000 ≤ x) (hx : x ≤ 1) :
    (c:ℝ)*x*binEntropy x ≤ binEntropy (x^2) := by
  rcases hx.eq_or_lt with h | h
  · subst x; simp
  let y := 1-x
  have yp : 0 < y := sub_pos.mpr h
  have ys : y ≤ 1/1000000 := by dsimp [y]; linarith
  have x0 : 0 ≤ x := by linarith
  have t := log_small yp ys
  have hr : 1-x^2 = (1+x)*y := by dsimp [y]; ring
  have z : 0 < (1+x)*y := by positivity
  have z1 : (1+x)*y ≤ 1 := by rw [← hr]; linarith [sq_nonneg x]
  have lo := (h_sandwich (p:=(1+x)*y) ⟨z.le,z1⟩).1
  have up := (h_sandwich (p:=y) ⟨yp.le,by linarith⟩).2
  have log_le := log_le_log (by linarith : 0 < 1+x) (by linarith : 1+x ≤ 2)
  have lt1 : log (1+x) ≤ 1 := by linarith [log_two_lt_d9]
  rw [log_mul (by linarith : (1:ℝ)+x ≠ 0) yp.ne'] at lo
  rw [← binEntropy_one_sub x, ← binEntropy_one_sub (x^2), hr]
  change (c:ℝ)*x*binEntropy y ≤ _
  have hc : (c:ℝ) = 323/200 := by norm_num [c]
  rw [hc]
  have u := mul_le_mul_of_nonneg_left up (show 0 ≤ (323/200:ℝ)*x by positivity)
  have v := mul_le_mul_of_nonneg_left lt1 z.le
  have key : 0 ≤ (1-123/200*x)*y*(-log y-13) := by
    exact mul_nonneg (mul_nonneg (by linarith) yp.le) (by linarith)
  have xy := mul_le_mul_of_nonneg_right hx yp.le
  linarith only [u,v,lo,key,xy,yp.le]

end NagelRank.Binary
