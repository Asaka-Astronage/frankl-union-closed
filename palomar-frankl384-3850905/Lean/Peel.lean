module

public import Mathlib.Tactic

@[expose] public section

namespace Frankl.Order
open Finset
variable {α : Type*} [DecidableEq α]

def finish (P : Finset α) (xs : List α) := P ∪ xs.toFinset

def Reads (pred : Finset α → α → Prop) (P : Finset α) : List α → Prop
  | [] => True
  | i::xs => i∉P ∧ pred P i ∧ Reads pred (insert i P) xs

@[simp] theorem finish_nil (P : Finset α) : finish P [] = P := by simp [finish]
@[simp] theorem finish_cons (P : Finset α) (i : α) (xs : List α) :
    finish P (i::xs) = finish (insert i P) xs := by simp [finish]

theorem reads_append (pred : Finset α → α → Prop) (P : Finset α) (xs ys : List α) :
    Reads pred P (xs++ys) ↔ Reads pred P xs ∧ Reads pred (finish P xs) ys := by
  induction xs generalizing P with
  | nil => simp [Reads]
  | cons i xs ih =>
    simp only [List.cons_append,Reads,finish_cons,ih]
    tauto

theorem finish_append (P : Finset α) (xs ys : List α) :
    finish P (xs++ys) = finish (finish P xs) ys := by simp [finish,union_assoc]

theorem reads_mono {p q : Finset α → α → Prop} {P : Finset α} {xs : List α}
    (h : Reads p P xs) (f : ∀ S i, S ⊆ finish P xs → i∈xs → i∉S → p S i → q S i) :
    Reads q P xs := by
  induction xs generalizing P with
  | nil => trivial
  | cons i xs ih =>
    obtain ⟨new,ok,rest⟩ := h
    refine ⟨new,f P i (by exact subset_union_left) (List.mem_cons_self ..) new ok,ih rest ?_⟩
    intro S v sub mem fresh test
    exact f S v (by simpa only [finish_cons] using sub) (List.mem_cons_of_mem _ mem) fresh test

structure Peel (cost : Finset α → α → ℝ) (D : Finset α) (cut : ℝ) where
  remain : Finset α
  removed : List α
  cover : finish remain removed=D
  order : Reads (fun P i => cost P i ≤ cut) remain removed
  stable : ∀ i∈remain, cut < cost (remain.erase i) i

/-- Peel against the remaining coordinates. Reading the removed points in the returned
order restores exactly the predecessor sets at deletion. -/
theorem exists_peel (cost : Finset α → α → ℝ) (D : Finset α) (cut : ℝ) :
    Nonempty (Peel cost D cut) := by
  classical
  induction D using Finset.strongInductionOn
  rename_i D ih
  by_cases done : ∀ i∈D, cut < cost (D.erase i) i
  · exact ⟨⟨D,[],finish_nil _,trivial,done⟩⟩
  · push Not at done
    obtain ⟨i,hi,small⟩ := done
    obtain ⟨sub⟩ := ih (D.erase i) (erase_ssubset hi)
    refine ⟨⟨sub.remain,sub.removed++[i],?_,?_,sub.stable⟩⟩
    · rw [finish_append,sub.cover,finish_cons,finish_nil,insert_erase hi]
    · rw [reads_append,sub.cover]
      exact ⟨sub.order,notMem_erase _ _,small,trivial⟩

theorem stable_lower (cost : Finset α → α → ℝ)
    (anti : ∀ {P Q}, P ⊆ Q → ∀ i, cost Q i ≤ cost P i)
    {D : Finset α} {cut : ℝ} (pass : Peel cost D cut)
    {P : Finset α} {i : α} (within : P⊆pass.remain) (hi : i∈pass.remain) (fresh : i∉P) :
    cut < cost P i := by
  apply (pass.stable i hi).trans_le
  apply anti
  intro v hv
  exact mem_erase.mpr ⟨fun e => fresh (e ▸ hv),within hv⟩

/-- The low and middle reading orders include both their threshold and their
construction before the higher group is reordered. -/
theorem three_groups (cost : Finset α → α → ℝ) (D : Finset α) (w z : ℝ)
    (anti : ∀ {P Q}, P ⊆ Q → ∀ i, cost Q i ≤ cost P i) :
    ∃ H : Finset α, ∃ M L : List α,
      finish (finish H M) L=D ∧
      Reads (fun P i => w < cost P i ∧ cost P i ≤ z) H M ∧
      Reads (fun P i => cost P i ≤ w) (finish H M) L ∧
      ∀ i∈H, ∀ P⊆H, i∉P → z < cost P i := by
  obtain ⟨lo⟩ := exists_peel cost D w
  obtain ⟨mid⟩ := exists_peel cost lo.remain z
  refine ⟨mid.remain,mid.removed,lo.removed,?_,?_,?_,?_⟩
  · rw [mid.cover,lo.cover]
  · apply reads_mono mid.order
    intro P i sub hi fresh bound
    have iRem : i∈lo.remain := by rw [← mid.cover]; exact mem_union_right _ (List.mem_toFinset.mpr hi)
    exact ⟨stable_lower cost anti lo (mid.cover ▸ sub) iRem fresh,bound⟩
  · rw [mid.cover]; exact lo.order
  · intro i hi P sub fresh
    exact stable_lower cost anti mid sub hi fresh

end Frankl.Order
#print axioms Frankl.Order.three_groups
