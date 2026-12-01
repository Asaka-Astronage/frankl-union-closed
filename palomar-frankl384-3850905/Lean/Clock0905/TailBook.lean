module

public import Clock0905.ActualInside

@[expose] public section

namespace Clock0905Private.TailBook
end Clock0905Private.TailBook
open Clock0905Private.TailBook

namespace Frankl.Clock0905
open Finset History Frankl.Order Real
noncomputable section

structure IndexedFace (k : ℕ) where
  stop : ℕ
  id : Fin k
  slope : ℤ
  offset : ℤ
  den : ℕ

def IndexedFace.realize {k : ℕ} (bank : Vector PaidTable k) (f : IndexedFace k) : GridFace :=
  ⟨f.stop,bank[f.id].table,f.slope,f.offset,f.den⟩

structure TailRule where
  base : PaidTable
  bonus : IntTable
  alternatives : List PaidTable
  sound : ∀ v, (∀ a ∈ alternatives, Dominates v a.table) → CellSupport (scaled base.table) (scaled bonus) v

def mkTailRule {k : ℕ} (base : PaidTable) (bonus : IntTable) (bank : Vector PaidTable k)
    (faces : List (IndexedFace k)) (pass : coverOK base.table bonus 0 (faces.map (IndexedFace.realize bank)) = true) : TailRule where
  base := base
  bonus := bonus
  alternatives := List.ofFn fun i : Fin k => bank[i]
  sound v dom := by
    apply (VerifiedOffer.mk base.table bonus _ pass).support
    intro f hf
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp hf
    exact dom (bank[u.id]) (List.mem_ofFn.mpr ⟨u.id,rfl⟩)

structure TailEntry where
  start : Fin 122
  stage : Fin 122
  ordered : start ≤ stage
  price : ℕ
  rule : TailRule

def bookMenu {m : ℕ} (rows : Fin m → TailEntry) : List PaidTable :=
  (List.ofFn rows).flatMap fun r => r.rule.base :: r.rule.alternatives

theorem _root_.Clock0905Private.TailBook.menu_mem (m : List PaidTable) (a : PaidTable) (mem : a ∈ m) : Dominates (menuValue m) a.table := by
  apply dominates_of_mem
  exact List.any_eq_true.mpr ⟨a,mem,by simp [IntTable.agrees]⟩

variable {n m : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
variable (rows : Fin m → TailEntry)

theorem book_row (id : Fin m) :
    let e := rows id
    let v := menuValue (Data.insideMenu ++ bookMenu rows)
    let weight := columnWeight length0905 length0905_pos e.stage
    (e.price:ℝ)*(weight*(gridMarginal F G.high e.stage (scaled e.rule.base.table) +
      previousStat (fun j => gridMarginal F G.high j (scaled e.rule.bonus)) e.start) -
        commonTail F G.high v e.start e.stage) ≤ 0 := by
  dsimp only
  let e := rows id
  let v := menuValue (Data.insideMenu ++ bookMenu rows)
  have dom (a : PaidTable) (ha : a ∈ e.rule.base :: e.rule.alternatives) : Dominates v a.table :=
    menu_mem _ _ (List.mem_append_right _ (List.mem_flatMap.mpr ⟨e,List.mem_ofFn.mpr ⟨id,rfl⟩,ha⟩))
  apply mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _)
  apply sub_nonpos.mpr
  change _ * (gridMarginal F G.high e.stage (scaled e.rule.base.table) + previousStat _ e.start) ≤ commonTail F G.high v e.start e.stage
  by_cases z : e.start.val=0
  · have eq : e.start=0 := Fin.ext z
    rw [eq]; simp only [previousStat,Fin.val_zero,dite_true,add_zero]
    exact shared_affineTail_zero F G.high e.stage (dom _ (List.mem_cons_self ..))
  · let j : Fin 121 := ⟨e.start.val-1,by omega⟩
    have eq : e.start=j.succ := Fin.ext (by dsimp [j]; omega)
    rw [eq]
    exact shared_affineTail F G.high j e.stage (eq ▸ e.ordered)
      (e.rule.sound _ fun a ha => dom a (List.mem_cons_of_mem _ ha))

end
end Frankl.Clock0905
