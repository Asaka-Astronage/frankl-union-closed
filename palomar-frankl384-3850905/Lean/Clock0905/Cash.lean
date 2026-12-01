module

public import Clock0905.TailBook

@[expose] public section

namespace Frankl.Clock0905
open Finset History Frankl.Order Real Data
noncomputable section

inductive Cut
  | boundary (i : Fin 2)
  | inside (i : Fin 77)
  deriving DecidableEq

def Cut.start : Cut → Fin 122
  | .boundary i => ⟨i.val,by omega⟩
  | .inside i => insideRows[i].stage.succ

def Cut.price : Cut → ℕ
  | .boundary i => if i=0 then 1049389769 else 69079570
  | .inside i => insideRows[i].price

def Cut.profile : Cut → Fin 12
  | .boundary _ => 10
  | .inside i => insideRows[i].profile

variable {m n : ℕ} (rows : Fin m → TailEntry)

def cashOK (cut : Cut) (b : Fin 122) (ids : List (Fin m)) : Bool :=
  ids.all (fun i => decide ((rows i).start=cut.start ∧ (rows i).stage=b)) &&
    decide ((ids.map (fun i => (rows i).price)).sum = if cut.start ≤ b then cut.price else 0)

variable (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)

def bid (e : TailEntry) :=
  columnWeight length0905 length0905_pos e.stage * (gridMarginal F G.high e.stage (scaled e.rule.base.table) +
    previousStat (fun j => gridMarginal F G.high j (scaled e.rule.bonus)) e.start)

theorem bucket_bound (c : Cut) (b : Fin 122) (ids : List (Fin m)) (valid : cashOK rows c b ids = true) :
    (ids.map (fun i => ((rows i).price:ℝ)*bid F G (rows i))).sum ≤
      (if c.start ≤ b then (c.price:ℝ) else 0) *
        commonTail F G.high (menuValue (insideMenu++bookMenu rows)) c.start b := by
  obtain ⟨whereAt,total⟩ := Bool.and_eq_true_iff.mp valid
  rw [decide_eq_true_eq] at total
  let T := commonTail F G.high (menuValue (insideMenu++bookMenu rows)) c.start b
  have one (i) (hi : i ∈ ids) : ((rows i).price:ℝ)*bid F G (rows i) ≤ ((rows i).price:ℝ)*T := by
    obtain ⟨a,d⟩ := of_decide_eq_true (List.all_eq_true.mp whereAt i hi)
    have h := book_row F G rows i
    change ((rows i).price:ℝ)*(bid F G (rows i)-_) ≤ 0 at h
    rw [a,d,mul_sub] at h
    exact sub_nonpos.mp h
  have sumBound (xs : List (Fin m)) (h : ∀ i ∈ xs, ((rows i).price:ℝ)*bid F G (rows i) ≤ ((rows i).price:ℝ)*T) :
      (xs.map (fun i => ((rows i).price:ℝ)*bid F G (rows i))).sum ≤ ((xs.map fun i => (rows i).price).sum:ℕ)*T := by
    induction xs with
    | nil => simp
    | cons i xs ih =>
      simp only [List.map_cons,List.sum_cons,Nat.cast_add,add_mul]
      exact add_le_add (h i (by simp)) (ih fun j hj => h j (List.mem_cons_of_mem _ hj))
  have v := sumBound ids one
  rw [total] at v
  split_ifs at v ⊢ <;> simpa only [Nat.cast_zero] using v

def currentCut : Cut → ℝ
  | .boundary _ => 0
  | .inside i => let r := insideRows[i]
                 currentColumn F G.high r.stage (scaled r.offer.base) (scaled r.offer.bonus) r.profile

def cashLeft (c : Cut) (ids : Fin 122 → List (Fin m)) : ℝ :=
  (c.price:ℝ) * currentCut F G c +
    (∑ b, (((ids b).map (fun i => ((rows i).price:ℝ)*bid F G (rows i))).sum -
      (if c.start ≤ b then (c.price:ℝ) else 0)*weightedCost F G.high b c.profile)) +
    (c.price:ℝ)*(midGain F G + lowTotal F G - midMesh F G c.profile - lowInput F G)

theorem closed_cash (closed : Closed F) (failure : ∀ i, ¬ Frequent (770181/2000000) F i)
    (c : Cut) (ids : Fin 122 → List (Fin m)) (valid : ∀ b, cashOK rows c b (ids b) = true) :
    cashLeft rows F G c ids ≤ 0 := by
  let v := menuValue (insideMenu++bookMenu rows)
  have succ_iff (j : Fin 121) (b : Fin 122) : j.succ ≤ b ↔ j.castSucc < b := by change j.val+1 ≤ b.val ↔ j.val < b.val; omega
  have row : (c.price:ℝ)*(currentCut F G c +
      (∑ b, if c.start ≤ b then commonTail F G.high v c.start b - weightedCost F G.high b c.profile else 0) +
      midGain F G + lowTotal F G - midMesh F G c.profile - lowInput F G) ≤ 0 := by
    cases c with
    | boundary i =>
      let j := (Cut.boundary i).start
      apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
      have h := boundary_budget F G.high closed (insideMenu++bookMenu rows) middle0905 middle0905_paid
        (suffixGain F) G.middle G.low (reads_true G.midPath) (G.low_steps F failure) G.cover j 10
      simp only [currentCut,zero_add,Cut.profile]
      unfold midGain lowTotal midMesh lowInput
      change (∑ b, if j ≤ b then commonTail F G.high v j b - weightedCost F G.high b 10 else 0) + _ + _ - _ - _ ≤ 0
      linarith only [h]
    | inside i =>
      simpa only [v,insideLeft,currentCut,Cut.start,Cut.price,Cut.profile,succ_iff] using
        certificate_insideBudget F G closed failure (bookMenu rows) i
  have bound := sum_le_sum (s:=univ) (f:=fun b => ((ids b).map (fun i => ((rows i).price:ℝ)*bid F G (rows i))).sum -
      (if c.start ≤ b then (c.price:ℝ) else 0)*weightedCost F G.high b c.profile)
    (g:=fun b => (c.price:ℝ)*(if c.start ≤ b then commonTail F G.high v c.start b - weightedCost F G.high b c.profile else 0))
    (fun b _ => by
      have h := bucket_bound rows F G c b (ids b) (valid b)
      split_ifs at h ⊢ <;> simp only [mul_zero,zero_mul,sub_zero,mul_sub] <;> linarith only [h])
  rw [← mul_sum] at bound
  unfold cashLeft
  linarith only [bound,row]

end
end Frankl.Clock0905
