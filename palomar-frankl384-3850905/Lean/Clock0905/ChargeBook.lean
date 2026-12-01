module

public import Clock0905.CashBooks

@[expose] public section

namespace Clock0905Private.ChargeBook
end Clock0905Private.ChargeBook
open Clock0905Private.ChargeBook

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook
noncomputable section
variable (K : RoundingBank)

def debitBook (r : ChargeRow) (b : Fin 122) (k : ℕ) :=
  atStage r.previous.succ.castSucc (-((k:ℤ)*K.debit r b)) K.last

def chargeHigh (r : ChargeRow) (b : Fin 122) : NodeBook :=
  let j := r.previous.succ
  let a := weightNum b.castSucc*r.price
  if b<j then add (lower b.castSucc (8*a) (K.gain r b)) (debitBook K r b (8*a))
  else if b=j then add (lower r.previous.castSucc.castSucc (4*a) (K.gain r b))
    (add (debitBook K r b (8*a)) (upper b.castSucc (4*a) (K.mesh r.profile b.castSucc)))
  else upper b.castSucc (8*a) (K.mesh r.profile b.castSucc)

def chargeBook (r : ChargeRow) := add (all (chargeHigh K r))
  (upper (Fin.last 122) (6144*r.price) (K.mesh r.profile (Fin.last 122)))

def hingeBook (r : HingeRow) := add (lower r.first.castSucc (6144*r.price) (K.hingeL r.knot))
  (upper r.last.castSucc (6144*r.price) (K.hingeU r.knot))

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
theorem _root_.Clock0905Private.ChargeBook.debit_paid (r : ChargeRow) (b : Fin 122) (k : ℕ) :
    amount F G (debitBook K r b k) ≤ -((k:ℝ)/6144)*(gridMarginal F G.high r.previous.succ endNode*(binary (fittedCap r b).plusHi:ℝ)) := by
  have same : K.last.real = (fun v => (endNode v:ℝ)) := by
    funext v; simpa only [IntTable.real,Rat.cast_intCast] using congrArg (fun z : ℚ => (z:ℝ)) (K.last_ok v)
  have pos : 0 ≤ expectation F G r.previous.succ.castSucc endNode :=
    (nodal F G _).positive fun v => Rat.cast_nonneg.mpr (by simp [endNode]; split <;> norm_num)
  have h := (Rat.cast_le (K:=ℝ)).mpr (K.debit_ge r b)
  push_cast at h
  have up := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h pos) (show 0 ≤ (k:ℝ)/6144 by positivity)
  unfold debitBook; rw [amount_at,same]
  change _ * expectation F G r.previous.succ.castSucc endNode ≤ _
  rw [pay_high] at up ⊢
  push_cast; norm_num [nodeDen]; linarith only [up]

theorem charge_high_paid (r : ChargeRow) (b : Fin 122) :
    amount F G (chargeHigh K r b) ≤ (r.price:ℝ)*columnWeight length0905 length0905_pos b*marginalCharge F G.high r b := by
  let a := weightNum b.castSucc*r.price
  have g (s : Fin 122) (k : ℕ) := amount_lower F G s.castSucc k (K.gain r b)
  have c (k : ℕ) := amount_upper F G b.castSucc k (K.mesh r.profile b.castSucc)
  have d := debit_paid K F G r b (8*a)
  unfold chargeHigh marginalCharge; dsimp only; split_ifs with before eq
  · have h := g b (8*a); rw [pay_high] at h; rw [amount_add]
    dsimp only [a] at h d; push_cast at h d; rw [natWeight] at h d; linarith only [h,d]
  · subst b
    have h := g r.previous.castSucc (4*a); have m := c (4*a)
    rw [pay_high] at h m; simp only [amount_add]
    dsimp only [a] at h m d; push_cast at h m d; rw [natWeight] at h m d; linarith only [h,m,d]
  · have m := c (8*a); rw [pay_high] at m
    dsimp only [a] at m; push_cast at m; rw [natWeight] at m; linarith only [m]

theorem charge_paid (closed : Closed F) (i : Fin 72) :
    amount F G (chargeBook K chargeRows[i]) - (chargeRows[i].price:ℝ)*lowInput F G ≤ 0 := by
  let r := chargeRows[i]
  have h := certificate_adaptiveCharge F G.high closed i G.middle G.low (reads_true G.midPath) (reads_true G.lowPath) G.cover
  have high := sum_le_sum (s:=univ) (fun b _ => charge_high_paid K F G r b)
  have m := amount_upper F G (Fin.last 122) (6144*r.price) (K.mesh r.profile (Fin.last 122))
  rw [pay_mid] at m
  simp only [mul_assoc,← mul_sum] at high
  change amount F G (chargeBook K r) - (r.price:ℝ)*lowInput F G ≤ _
  simp only [chargeBook,amount_add,amount_all,lowInput]
  dsimp only [r] at *; push_cast at m
  rw [show Fin.last 122 = (122:Fin 123) by decide] at h ⊢
  linarith only [h,high,m]

theorem hinge_paid (r : HingeRow) (hr : r ∈ hingeRows) : amount F G (hingeBook K r) ≤ 0 := by
  have a := amount_lower F G r.first.castSucc (6144*r.price) (K.hingeL r.knot)
  have b := amount_upper F G r.last.castSucc (6144*r.price) (K.hingeU r.knot)
  rw [pay_high] at a b; push_cast at a b
  unfold hingeBook; rw [amount_add]
  linarith only [a,b,certificate_common_pairOrder F G.high r hr]
end
end Frankl.Clock0905
