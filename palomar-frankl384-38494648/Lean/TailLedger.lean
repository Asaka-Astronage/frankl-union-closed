module

public import Offer
public import Normalization96

@[expose] public section

namespace Frankl.Compact
open Reduction Finset GridRounding History Frankl.Order
noncomputable section
set_option maxRecDepth 8000
abbrev High := Fin 96
abbrev Bids := List (ℕ × Offer)
def previous (j : High) : High := ⟨j.val-1,by have := j.isLt; omega⟩

def weighted (f : Offer → Vec) : Bids → Vec
  | [] => Vec.const 0
  | (w,o)::xs => (Vec.scale w (f o)).add (weighted f xs)

def quantity : Bids → ℕ
  | [] => 0
  | (w,_)::xs => w+quantity xs

structure Cut where
  boundary : High
  price : ℕ
  orders : High → Bids

def Cut.bids (C : Cut) (b : High) := if C.boundary≤b then C.orders b else []
def Cut.active (C : Cut) (b : High) := if C.boundary≤b then C.price else 0
def Cut.loss (C : Cut) := ∑ b : High, (quantity (C.bids b)-C.active b)
def Cut.base (C : Cut) (b : High) := weighted Offer.baseV (C.bids b)
def Cut.bonus (C : Cut) := Vec.finSum (fun b => weighted Offer.bonus (C.bids b))
def Cut.column (C : Cut) (b : High) := (C.base b).add
  (if b=previous C.boundary ∧ C.boundary.val≠0 then C.bonus else Vec.const 0)

variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}
variable (D : Scene p A)
def pay (b : High) (v : Vec) := D.marginal b.castSucc v.real
def back (j : High) (v : Vec) := if j.val=0 then 0 else pay D (previous j) v

theorem pay_zero (b : High) : pay D b (Vec.const 0)=0 := by
  have z : (Vec.const 0).real=fun _ => (0:ℝ) := funext fun _ => by simp [Vec.real,Vec.const]
  simp only [pay,Scene.marginal,z,Law.mean_const,Mass.zero]

theorem pay_add (b : High) (u v : Vec) : pay D b (u.add v)=pay D b u+pay D b v := by
  have eq : (u.add v).real=fun i => u.real i+v.real i := funext fun _ => by simp [Vec.real,Vec.add,add_div]
  simp only [pay,Scene.marginal,eq,Law.mean_add,Mass.add]

theorem pay_scale (b : High) (k : ℤ) (u : Vec) : pay D b (Vec.scale k u)=(k:ℝ)*pay D b u := by
  have eq : (Vec.scale k u).real=fun i => (k:ℝ)*u.real i := funext fun _ => by simp [Vec.real,Vec.scale,mul_div_assoc]
  simp only [pay,Scene.marginal,eq,Law.mean_smul,Mass.scale]

theorem pay_sum (b : High) (f : High → Vec) : pay D b (Vec.finSum f)=∑ k, pay D b (f k) := by
  have eq : (Vec.finSum f).real=fun i => ∑ k,(f k).real i := funext fun i => by
    simp only [Vec.real,Vec.fn_finSum,Int.cast_sum,Finset.sum_div]
  simp only [pay,Scene.marginal,eq,Law.mean_sum,Mass.sum]

theorem back_zero (j : High) : back D j (Vec.const 0)=0 := by simp [back,pay_zero]
theorem back_add (j : High) (u v : Vec) : back D j (u.add v)=back D j u+back D j v := by
  by_cases h : j.val=0 <;> simp [back,h,pay_add]
theorem back_scale (j : High) (k : ℤ) (u : Vec) : back D j (Vec.scale k u)=(k:ℝ)*back D j u := by
  by_cases h : j.val=0 <;> simp [back,h,pay_scale]

theorem offer_bound (j b : High) (jb : j≤b) (o : Offer) :
    pay D b o.baseV + back D j o.bonus ≤ D.tailStage j b := by
  by_cases h : j.val=0
  · rw [back,if_pos h,add_zero,h]
    exact D.affineTail_zero b _ o.base.good
  · rw [back,if_neg h]
    have step : (previous j).val+1=j.val := by dsimp [previous]; omega
    rw [← step]
    exact D.affineTail (previous j) b (step ▸ jb) o.support

theorem bids_bound (j b : High) (jb : j≤b) (xs : Bids) :
    pay D b (weighted Offer.baseV xs)+back D j (weighted Offer.bonus xs) ≤
      (quantity xs:ℝ)*D.tailStage j b := by
  induction xs with
  | nil => simp [weighted,quantity,pay_zero,back_zero]
  | cons wo xs ih =>
    obtain ⟨w,o⟩ := wo
    simp only [weighted,quantity,pay_add,back_add,pay_scale,back_scale,Nat.cast_add,Int.cast_natCast,add_mul]
    have h := mul_le_mul_of_nonneg_left (offer_bound D j b jb o) (Nat.cast_nonneg (α:=ℝ) w)
    linarith only [h,ih]

theorem cut_spend (C : Cut) (b : High) :
    pay D b (C.base b)+back D C.boundary (weighted Offer.bonus (C.bids b)) ≤
      (C.active b:ℝ)*D.tailStage C.boundary b +
      ((quantity (C.bids b)-C.active b:ℕ):ℝ)*D.highMassValue := by
  by_cases h : C.boundary≤b
  · apply (bids_bound D _ _ h _).trans
    let q := quantity (C.bids b)
    let a := C.active b
    let e := q-a
    have unit : (q:ℝ) ≤ (a:ℝ)+(e:ℝ) := by exact_mod_cast (show q≤a+e by dsimp [e]; omega)
    have h1 := mul_le_mul_of_nonneg_right unit (D.tail_nonneg C.boundary b)
    have h2 := mul_le_mul_of_nonneg_left (D.tail_cap C.boundary b) (Nat.cast_nonneg (α:=ℝ) e)
    change (q:ℝ)*_≤(a:ℝ)*_+(e:ℝ)*_
    rw [add_mul] at h1
    linarith only [h1,h2]
  · simp [Cut.base,Cut.bids,Cut.active,h,weighted,quantity,pay_zero,back_zero]

def middleCredit := D.prof 10 96 + D.lowE - D.gain 96 - D.lowV

theorem cut_sound (src : Source p A) (C : Cut) :
    (∑ b, pay D b (C.column b)) ≤ (∑ b,(C.active b:ℝ)*D.prof 10 b.castSucc) +
      (C.price:ℝ)*middleCredit D + (C.loss:ℝ)*D.highMassValue := by
  have spent := Finset.sum_le_sum (s:=univ) (fun b _ => cut_spend D C b)
  simp only [sum_add_distrib,← Finset.sum_mul] at spent
  have eq : (∑ b,pay D b (C.column b)) =
      (∑ b,pay D b (C.base b)) + ∑ b,back D C.boundary (weighted Offer.bonus (C.bids b)) := by
    simp only [Cut.column,pay_add,sum_add_distrib]
    apply congrArg ((∑ b, pay D b (C.base b))+ ·)
    by_cases h : C.boundary.val=0
    · simp [h,pay_zero,back]
    · simp only [ne_eq,h,not_false_eq_true,and_true,back,if_false]
      have one (b : High) : pay D b (if b=previous C.boundary then C.bonus else Vec.const 0)=
          if b=previous C.boundary then pay D b C.bonus else 0 := by split_ifs <;> simp [pay_zero]
      simp_rw [one]
      simp only [sum_ite_eq',mem_univ,if_true]
      exact pay_sum D _ _
  have expand (f : High → ℝ) : (∑ b,(C.active b:ℝ)*f b) =
      (C.price:ℝ)*∑ b : High, if C.boundary.val≤b.val then f b else 0 := by
    rw [Finset.mul_sum]; apply sum_congr rfl; intro b _
    by_cases h : C.boundary≤b
    · simp [Cut.active,h,show C.boundary.val≤b.val from h]
    · simp [Cut.active,h,show ¬C.boundary.val≤b.val from h]
  rw [expand] at spent
  rw [eq,expand]
  have h := mul_le_mul_of_nonneg_left (D.affineBudget src C.boundary) (Nat.cast_nonneg (α:=ℝ) C.price)
  have loss : (C.loss:ℝ)=∑ b,((quantity (C.bids b)-C.active b:ℕ):ℝ) := Nat.cast_sum _ _
  rw [loss]; unfold middleCredit
  linarith only [spent,h]

end
end Frankl.Compact
#print axioms Frankl.Compact.cut_sound
