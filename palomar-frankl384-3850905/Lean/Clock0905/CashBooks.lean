module

public import Clock0905.Taps

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook
noncomputable section

structure RoundingBank where
  mesh : ∀ p b, UpperTable (costTable p b)
  bend : ∀ i : Fin 77, BendWitness (scaled insideRows[i].offer.base)
  gain : ∀ r b, LowerTable (rowGain r b)
  hingeL : ∀ k, LowerTable (hingeTable k)
  hingeU : ∀ k, UpperTable (hingeTable k)
  entropy : UpperTable lower0905
  debit : ChargeRow → Fin 122 → ℤ
  debit_ge : ∀ r b, binary (fittedCap r b).plusHi ≤ (debit r b:ℚ)/10^15
  last : IntTable
  last_ok : ∀ v, (last.get v.val:ℚ) = endNode v

variable (K : RoundingBank)
def bidBook (e : TailEntry) : NodeBook :=
  let a : ℤ := 8 * (weightNum e.stage.castSucc:ℤ) * (e.price:ℤ)
  add (priced e.stage.castSucc a e.rule.base.table)
    (previous e.start (fun j => priced j.castSucc a e.rule.bonus))
def currentBook (i : Fin 77) : NodeBook :=
  let r := insideRows[i]
  let j := r.stage
  let b := j.castSucc
  let a := weightNum b.castSucc * r.price
  add (priced b.castSucc (4*(a:ℤ)) r.offer.base)
    (add (upper b.castSucc (4*a) (K.mesh r.profile b.castSucc))
    (add (previous b (fun t => priced t.castSucc (4*(a:ℤ)) r.offer.bonus))
    (add (upper j.succ.castSucc a (K.bend i).upper)
         (previous b (fun t => lower t.castSucc a (K.bend i).lower)))))
def cutHere : Cut → NodeBook
  | .boundary _ => none
  | .inside i => currentBook K i

def cutHigh (c : Cut) (b : Fin 122) : NodeBook :=
  if c.start ≤ b then upper b.castSucc (8*weightNum b.castSucc*c.price) (K.mesh c.profile b.castSucc) else none

def cutBook {m} (rows : Fin m → TailEntry) (c : Cut) (ids : Fin 122 → List (Fin m)) :=
  add (cutHere K c)
    (add (all (fun b => add (collect (ids b) (fun i => bidBook (rows i))) (cutHigh K c b)))
      (upper (Fin.last 122) (6144*c.price) (K.mesh c.profile (Fin.last 122))))

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)

theorem bid_paid (e : TailEntry) : amount F G (bidBook e) = (e.price:ℝ)*bid F G e := by
  unfold bidBook bid
  simp only [amount_add,amount_previous,amount_priced,pay_high,previous_scale,Int.cast_mul,Int.cast_ofNat,
    Int.cast_natCast,natWeight]; ring

theorem current_paid (i : Fin 77) : amount F G (currentBook K i) ≤
    (insideRows[i].price:ℝ) * currentCut F G (.inside i) := by
  let r := insideRows[i]
  let j := r.stage
  let a := weightNum j.castSucc.castSucc * r.price
  let w := columnWeight length0905 length0905_pos j.castSucc
  have coeff : (a:ℝ) = 768*w*(r.price:ℝ) := by simp only [a,Nat.cast_mul,natWeight,w]
  have mesh := amount_upper F G j.castSucc.castSucc (4*a) (K.mesh r.profile j.castSucc.castSucc)
  have hi := amount_upper F G j.succ.castSucc a (K.bend i).upper
  have lo := previous_le j.castSucc (fun t => amount_lower F G t.castSucc a (K.bend i).lower)
  unfold currentBook currentCut currentColumn
  change amount F G (add _ (add _ (add _ (add _ _)))) ≤ (r.price:ℝ)* (w * _)
  simp only [amount_add,amount_priced,amount_previous,pay_high,previous_scale]
  simp only [pay_high,previous_scale] at mesh hi lo
  push_cast at mesh hi lo ⊢
  change _ ≤ (r.price:ℝ)*(w*((gridMarginal F G.high j.castSucc (scaled r.offer.base)-gridMarginal F G.high j.castSucc (costTable r.profile j.castSucc.castSucc))/2+
    previousStat (fun t => gridMarginal F G.high t (scaled r.offer.bonus)) j.castSucc/2 -
    (gridMarginal F G.high j.succ (compensator (scaled r.offer.base)) - previousStat (fun t => gridMarginal F G.high t (compensator (scaled r.offer.base))) j.castSucc)/8)) 
  dsimp only [r,j,w,a] at *
  simp only [Nat.cast_mul,natWeight] at mesh hi lo ⊢
  linarith only [mesh,hi,lo]

theorem cut_here_paid (c : Cut) : amount F G (cutHere K c) ≤ (c.price:ℝ)*currentCut F G c := by
  cases c with
  | boundary i => simp [cutHere,currentCut,amount_none]
  | inside i => exact current_paid K F G i

theorem cut_high_paid (c : Cut) (b : Fin 122) : amount F G (cutHigh K c b) ≤
    -((if c.start ≤ b then (c.price:ℝ) else 0)*weightedCost F G.high b c.profile) := by
  unfold cutHigh; split_ifs
  · have h := amount_upper F G b.castSucc (8*weightNum b.castSucc*c.price) (K.mesh c.profile b.castSucc)
    rw [pay_high] at h; push_cast at h; rw [natWeight] at h
    unfold weightedCost; linarith only [h]
  · simp [amount_none]

theorem cut_book_paid {m} (rows : Fin m → TailEntry) (c : Cut) (ids : Fin 122 → List (Fin m)) :
    amount F G (cutBook K rows c ids) + (c.price:ℝ)*(midGain F G + lowTotal F G - lowInput F G) ≤ cashLeft rows F G c ids := by
  have mid := amount_upper F G (Fin.last 122) (6144*c.price) (K.mesh c.profile (Fin.last 122))
  rw [pay_mid] at mid; push_cast at mid
  have high := sum_le_sum (s:=univ) (fun b _ => add_le_add (le_refl (((ids b).map (fun i => ((rows i).price:ℝ)*bid F G (rows i))).sum)) (cut_high_paid K F G c b))
  unfold cutBook cashLeft midMesh
  simp only [amount_add,amount_all,amount_collect,bid_paid,sub_eq_add_neg]
  rw [show Fin.last 122 = (122:Fin 123) by decide]
  linarith only [mid,high,cut_here_paid K F G c]
end
end Frankl.Clock0905
