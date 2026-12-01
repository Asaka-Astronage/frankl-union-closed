module

public import Clock0905.PhysicalFloor
public import Clock0905.Envelope

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data WideVector
noncomputable section
abbrev Tap := ℤ × IntTable
abbrev NodeBook := Fin 123 → List Tap
abbrev nodeDen : ℤ := 8*768*10^15

namespace NodeBook
def none : NodeBook := fun _ => []
def atStage (s : Fin 123) (a : ℤ) (t : IntTable) : NodeBook := fun b => if b=s then [(a,t)] else []
def add (u v : NodeBook) : NodeBook := fun b => u b ++ v b
def collect {α : Type} (xs : List α) (f : α → NodeBook) : NodeBook := fun b => xs.flatMap fun i => f i b
def all {m : ℕ} (f : Fin m → NodeBook) : NodeBook := collect (List.ofFn id) f
def code : List Tap → WideVector
  | [] => constant 0
  | (a,t)::xs => plus (times a (ofTable t)) (code xs)
def read (xs : List Tap) (v : Fin 233) : ℝ := (get (code xs) v:ℝ)
theorem read_nil (v : Fin 233) : read [] v = 0 := by simp [read,code,get_constant]
theorem read_cons (a : ℤ) (t : IntTable) (xs : List Tap) (v : Fin 233) :
    read ((a,t)::xs) v = (a:ℝ)*t.real v + read xs v := by
  simp only [read,code,get_plus,get_times,get_table,Int.cast_add,Int.cast_mul,IntTable.real]
theorem read_append (xs ys : List Tap) (v : Fin 233) : read (xs++ys) v = read xs v + read ys v := by
  induction xs with
  | nil => simp [read_nil]
  | cons x xs ih => obtain ⟨a,t⟩ := x; simp only [List.cons_append,read_cons,ih,add_assoc]

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
def amount (u : NodeBook) : ℝ := (∑ b, nodal F G b (read (u b))) / (nodeDen:ℝ)
theorem amount_none : amount F G none = 0 := by simp [amount,none,show read [] = fun _ => (0:ℝ) from funext read_nil,Mass.zero]
theorem amount_add (u v : NodeBook) : amount F G (add u v) = amount F G u + amount F G v := by
  simp only [amount,add,show ∀ b, read (u b++v b) = fun i => read (u b) i+read (v b) i by intro b; funext i; exact read_append ..,
    Mass.add,sum_add_distrib,add_div]
theorem amount_collect {α : Type} (xs : List α) (f : α → NodeBook) :
    amount F G (collect xs f) = (xs.map (fun x => amount F G (f x))).sum := by
  induction xs with
  | nil => exact amount_none F G
  | cons x xs ih =>
    change amount F G (add (f x) (collect xs f)) = _; rw [amount_add,ih,List.map_cons,List.sum_cons]
theorem amount_all {m : ℕ} (f : Fin m → NodeBook) :
    amount F G (all f) = ∑ i, amount F G (f i) := by
  simp only [all,amount_collect,List.map_ofFn,Function.comp_def,id_eq,List.sum_ofFn]

theorem amount_at (s : Fin 123) (a : ℤ) (t : IntTable) :
    amount F G (atStage s a t) = (a:ℝ)/(nodeDen:ℝ)*nodal F G s t.real := by
  unfold amount
  have e (b : Fin 123) : nodal F G b (read (atStage s a t b)) =
      if b=s then (a:ℝ)*nodal F G s t.real else 0 := by
    by_cases h : b=s
    · subst b; simp only [atStage,eq_self,ite_true,show read [(a,t)] = fun v => (a:ℝ)*t.real v by funext v; rw [read_cons,read_nil,add_zero],Mass.scale]
    · simp only [atStage,if_neg h,show read [] = fun _ => 0 from funext read_nil,Mass.zero]
  simp only [e,sum_ite_eq',mem_univ,ite_true]; ring

theorem lower_amount (u : NodeBook) (per : Fin 123 → IntTable)
    (ok : ∀ b, below (times nodeDen (ofTable (per b))) (code (u b)) = true) :
    (∑ b, nodal F G b (per b).real) ≤ amount F G u := by
  unfold amount
  apply (le_div_iff₀ (by norm_num : (0:ℝ)<nodeDen)).mpr
  rw [sum_mul]
  apply sum_le_sum; intro b _
  rw [mul_comm,← Mass.scale]
  apply Mass.mono; intro i
  have h := below_sound (ok b) i
  rw [get_times,get_table] at h
  change (nodeDen:ℝ)*((per b).get i.val:ℝ) ≤ (get (code (u b)) i:ℝ)
  exact_mod_cast h

end NodeBook
end
end Frankl.Clock0905
