module

public import LogAnchors
import all Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

namespace Frankl.FastLog
open Real

private theorem ratio_spec (a b : ℕ) (ha : 0 < a) (hab : a ≤ b) (h₂ : b ≤ 2*a) (n : ℕ) :
    let v := LogBounds.mantissa scale (b-a) (b+a) n
    v.1 ≤ (scale:ℝ)*log ((b:ℝ)/a) ∧ (scale:ℝ)*log ((b:ℝ)/a) ≤ v.2 := by
  have v := LogBounds.mantissa_spec scale (b-a) (b+a) n (by omega) (by omega)
  have ar : (0:ℝ) < a := Nat.cast_pos.mpr ha
  have br : 0 < (b:ℝ) := Nat.cast_pos.mpr (ha.trans_le hab)
  have eqn : (1+(↑(b-a:ℕ):ℝ)/↑(b+a:ℕ))/(1-(↑(b-a:ℕ):ℝ)/↑(b+a:ℕ)) = (b:ℝ)/a := by
    rw [Nat.cast_sub hab,Nat.cast_add]
    field_simp
    ring_nf
    field_simp
  simpa only [eqn] using v

theorem anchor_spec {i : ℕ} (hi : i ≤ bins) :
    (anchor i).1 ≤ (scale:ℝ)*log ((↑(bins+i:ℕ):ℝ)/bins) ∧
    (scale:ℝ)*log ((↑(bins+i:ℕ):ℝ)/bins) ≤ (anchor i).2 := by
  rw [anchor_eq hi]
  have h := ratio_spec bins (bins+i) (by decide) (by omega) (by omega) 50
  simpa only [Nat.add_sub_cancel_left, show bins+i+bins=2*bins+i by omega] using h

/-- Split the mantissa again at j/128. The residual artanh argument is at most 1/257;
ten terms leave ample precision even for the phase diagonal at the smallest grid nodes. -/
def logInv (a b : ℕ) : ℕ × ℕ :=
  if a = 0 then (0,0) else
    let k := (b/a).log2
    let m := 2^k*a
    let j := bins*b/m
    let residual := LogBounds.mantissa scale (bins*b-j*m) (bins*b+j*m) 10
    let c := anchor (j-bins)
    let two := anchor bins
    (residual.1+c.1+k*two.1,residual.2+c.2+k*two.2)

theorem logInv_spec (a b : ℕ) (hab : a ≤ b) :
    (logInv a b).1 ≤ (scale:ℝ)*log ((b:ℝ)/a) ∧
    (scale:ℝ)*log ((b:ℝ)/a) ≤ (logInv a b).2 := by
  by_cases a_zero : a = 0
  · simp [logInv,a_zero]
  let k := (b/a).log2
  let m := 2^k*a
  let j := bins*b/m
  have a0 := Nat.pos_of_ne_zero a_zero
  have b0 := a0.trans_le hab
  have m0 : 0 < m := Nat.mul_pos (by positivity) a0
  have ml : m ≤ b := (Nat.le_div_iff_mul_le a0).mp
    (Nat.log2_self_le (Nat.ne_of_gt (Nat.div_pos hab a0)))
  have mh : b < 2*m := by
    have := (Nat.div_lt_iff_lt_mul a0).mp (Nat.lt_log2_self (n:=b/a))
    simpa [k,m,pow_succ,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using this
  have jl : bins ≤ j := (Nat.le_div_iff_mul_le m0).mpr (Nat.mul_le_mul_left bins ml)
  have jh : j < 2*bins := (Nat.div_lt_iff_lt_mul m0).mpr (by
    simpa only [← Nat.mul_assoc, Nat.mul_comm bins 2] using Nat.mul_lt_mul_of_pos_left mh (by decide : 0 < bins))
  have j0 : 0 < j := (by decide : 0 < bins).trans_le jl
  have jm0 := Nat.mul_pos j0 m0
  have low : j*m ≤ bins*b := Nat.div_mul_le_self _ _
  have upper : bins*b ≤ 2*(j*m) := by
    have h := Nat.lt_mul_div_succ (bins*b) m0
    change bins*b < m*(j+1) at h
    have := Nat.mul_le_mul_right m (show j+1 ≤ 2*j by omega)
    nlinarith
  have R := ratio_spec (j*m) (bins*b) jm0 low upper 10
  have A := anchor_spec (i:=j-bins) (by omega)
  rw [Nat.add_sub_of_le jl] at A
  have T := anchor_spec (i:=bins) le_rfl
  rw [show (↑(bins+bins:ℕ):ℝ)/bins = 2 by norm_num [bins]] at T
  have ar : 0 < (a:ℝ) := Nat.cast_pos.mpr a0
  have br : 0 < (b:ℝ) := Nat.cast_pos.mpr b0
  have mr : 0 < (m:ℝ) := Nat.cast_pos.mpr m0
  have jr : 0 < (j:ℝ) := Nat.cast_pos.mpr j0
  have bitsPos : (0:ℝ) < bins := by norm_num [bins]
  have expr : log ((b:ℝ)/a) = log ((↑(bins*b:ℕ):ℝ)/↑(j*m:ℕ)) +
      log ((j:ℝ)/bins) + (k:ℝ)*log 2 := by
    simp only [Nat.cast_mul]
    rw [log_div br.ne' ar.ne', log_div (mul_pos bitsPos br).ne' (mul_pos jr mr).ne',
      log_mul bitsPos.ne' br.ne',log_mul jr.ne' mr.ne', log_div jr.ne' bitsPos.ne']
    dsimp [m]
    rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,log_mul (by positivity) ar.ne',log_pow]
    ring
  simp only [logInv,ite_eq_right a_zero]
  rw [expr]
  change (↑((_+_+k*(anchor bins).1):ℕ):ℝ) ≤ _ ∧ _ ≤ (↑((_+_+k*(anchor bins).2):ℕ):ℝ)
  simp only [Nat.cast_add,Nat.cast_mul]
  have tl := mul_le_mul_of_nonneg_left T.1 (Nat.cast_nonneg (α:=ℝ) k)
  have tu := mul_le_mul_of_nonneg_left T.2 (Nat.cast_nonneg (α:=ℝ) k)
  rcases R with ⟨rl,ru⟩
  simp only [Nat.cast_mul] at rl ru
  constructor
  · convert add_le_add (add_le_add rl A.1) tl using 1 <;> ring
  · convert add_le_add (add_le_add ru A.2) tu using 1 <;> ring

def entropyNat (a b : ℕ) : ℕ × ℕ :=
  if a = 0 ∨ a = b then (0,0) else
    let x := logInv a b
    let y := logInv (b-a) b
    ((a*x.1+(b-a)*y.1)/b,(a*x.2+(b-a)*y.2)/b+1)

theorem entropyNat_spec (a b : ℕ) (hb : 0 < b) (hab : a ≤ b) :
    (entropyNat a b).1 ≤ (scale:ℝ)*binEntropy ((a:ℝ)/b) ∧
    (scale:ℝ)*binEntropy ((a:ℝ)/b) ≤ (entropyNat a b).2 := by
  by_cases he : a = 0 ∨ a = b
  · rcases he with rfl | rfl <;> simp [entropyNat, ne_of_gt hb]
  let u := logInv a b
  let v := logInv (b-a) b
  obtain ⟨ul, uh⟩ := logInv_spec a b hab
  obtain ⟨vl, vh⟩ := logInv_spec (b-a) b (Nat.sub_le ..)
  have br : (0:ℝ) < b := Nat.cast_pos.mpr hb
  have ident : (scale:ℝ)*binEntropy ((a:ℝ)/b) =
      ((a:ℝ)*(scale*log ((b:ℝ)/a)) + (b-a : ℕ)*(scale*log ((b:ℝ)/(b-a : ℕ))))/b := by
    rw [binEntropy, show (1-(a:ℝ)/b) = (b-a : ℕ)/ (b:ℝ) by
      rw [Nat.cast_sub hab]; field_simp]
    simp only [inv_div]; ring
  rw [ident, entropyNat, ite_eq_right he]
  have down := Nat.cast_div_le (α:=ℝ) (m:=a*u.1 + (b-a)*v.1) (n:=b)
  have up (s : ℕ) : (s:ℝ)/b ≤ (↑(s/b+1:ℕ):ℝ) := by
    apply (div_le_iff₀ br).mpr
    exact_mod_cast (by simpa only [Nat.mul_comm] using (Nat.lt_mul_div_succ s hb).le : s ≤ (s/b+1)*b)
  have upper := up (a*u.2 + (b-a)*v.2)
  simp only [Nat.cast_add, Nat.cast_mul] at down upper
  dsimp only
  simp only [Nat.cast_add]
  constructor
  · exact down.trans (div_le_div_of_nonneg_right
      (add_le_add (mul_le_mul_of_nonneg_left ul (Nat.cast_nonneg _))
        (mul_le_mul_of_nonneg_left vl (Nat.cast_nonneg _))) br.le)
  · exact (div_le_div_of_nonneg_right
      (add_le_add (mul_le_mul_of_nonneg_left uh (Nat.cast_nonneg _))
        (mul_le_mul_of_nonneg_left vh (Nat.cast_nonneg _))) br.le).trans upper

end Frankl.FastLog
#print axioms Frankl.FastLog.entropyNat_spec
