module

public import Clock0905.AllBooks
public import Clock0905.TailData.ActualBank
public import Clock0905.TailData.Columns

@[expose] public section

namespace Clock0905Private.Batches
end Clock0905Private.Batches
open Clock0905Private.Batches

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data NodeBook WideVector
noncomputable section
set_option maxHeartbeats 40000
set_option maxRecDepth 8000
inductive BookPart
  | base | cut (c : Cut) | charge (i : Fin 72) | hinges
  deriving DecidableEq

def BookPart.book : BookPart → NodeBook
  | .base => baseBook roundingBank
  | .cut c => cutBook roundingBank clockTail c (bidIndex c)
  | .charge i => chargeBook roundingBank chargeRows[i]
  | .hinges => collect hingeRows (hingeBook roundingBank)

def allParts : List BookPart :=
  [.base] ++ (List.ofFn (fun i : Fin 2 => .cut (.boundary i))) ++
    (List.ofFn (fun i : Fin 77 => .cut (.inside i))) ++
    (List.ofFn (fun i : Fin 72 => .charge i)) ++ [.hinges]

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
attribute [local irreducible] roundingBank clockTail bidIndex cutBook baseBook chargeBook hingeBook amount columns
theorem _root_.Clock0905Private.Batches.join_parts {A : Type} (x y : A) (bs : Fin 2 → A) (ins : Fin 77 → A) (chs : Fin 72 → A) (f : A → ℝ) :
    (([x] ++ List.ofFn bs ++ List.ofFn ins ++ List.ofFn chs ++ [y]).map f).sum =
      f x + ((∑ i, f (bs i)) + ((∑ i, f (ins i)) + ((∑ i, f (chs i)) + f y))) := by
  simp only [List.map_append,List.sum_append,List.map_ofFn,List.sum_ofFn,Function.comp_def,
    List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero]; ring

theorem total_parts : amount F G (collect allParts BookPart.book) = amount F G (physicalBook roundingBank) := by
  rw [amount_collect]
  have h := join_parts BookPart.base BookPart.hinges (fun i => .cut (.boundary i))
    (fun i => .cut (.inside i)) BookPart.charge (fun p => amount F G p.book)
  refine h.trans ?_
  unfold physicalBook
  simp only [amount_add,amount_all,BookPart.book]

def batchTest (xs : List BookPart) (b : Fin 123) (t : IntTable) : Bool :=
  below (times nodeDen (ofTable t)) (code (collect xs BookPart.book b))

theorem batch_sound (xs : List BookPart) (ts : Fin 123 → IntTable)
    (ok : ∀ b, batchTest xs b (ts b)=true) :
    (∑ b, nodal F G b (ts b).real) ≤ amount F G (collect xs BookPart.book) :=
  lower_amount F G _ ts ok

theorem total_batches {m : ℕ} (lists : Fin m → List BookPart) (cover : (List.ofFn lists).flatten=allParts) :
    (∑ k, amount F G (collect (lists k) BookPart.book)) = amount F G (physicalBook roundingBank) := by
  rw [← total_parts F G,← cover]
  simp only [amount_collect,List.map_flatten,List.sum_flatten,List.map_ofFn,Function.comp_def,List.sum_ofFn]

theorem stage_batch {m : ℕ} (ts : Fin m → IntTable) (b : Fin 123) (margin : ℤ)
    (check : below (minus (ofTable columns[b].nodes) (constant margin)) (sigma (fun k => ofTable (ts k))) = true) :
    nodal F G b columns[b].nodes.real - (margin:ℝ)*(contexts F G b).size ≤ ∑ k, nodal F G b (ts k).real := by
  have one (i : Fin 233) : columns[b].nodes.real i - (margin:ℝ) ≤ ∑ k, (ts k).real i := by
    have h := below_sound check i
    simp only [get_minus,get_table,get_constant,get_sigma] at h
    unfold IntTable.real; exact_mod_cast h
  have h := (nodal F G b).mono one
  have eq : (nodal F G b).size = (contexts F G b).size := by
    unfold Mass.size; change contexts F G b (fun c => (currentLaw F c.1 c.2).mean (fun _ => 1)) = _
    simp only [Law.mean_const]
  simpa only [Mass.sub,Mass.sum,Mass.const,eq] using h
end
end Frankl.Clock0905
