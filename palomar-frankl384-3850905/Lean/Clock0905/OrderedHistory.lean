module

public import Clock0905.OrderedCharge

@[expose] public section

namespace Clock0905Private.OrderedHistory
end Clock0905Private.OrderedHistory
open Clock0905Private.OrderedHistory

namespace Frankl.Clock0905
open Finset Real
noncomputable section
variable {α : Type*} [LinearOrder α]

def past {S : Finset (Finset α)} (i : α) (A : ↥S) := A.val.filter (· < i)

def absentBit {S : Finset (Finset α)} (i : α) (A : ↥S) : ℝ := if i ∈ A.val then 0 else 1

/-- With all the other trace bits known, the support forces absence exactly in this case. -/
def forcedBit {S : Finset (Finset α)} (i : α) (A : ↥S) : ℝ :=
  if i ∉ A.val ∧ insert i A.val ∉ S then 1 else 0

theorem forced_iff {S : Finset (Finset α)} (i : α) (A : ↥S) :
    forcedBit i A = 1 ↔ ∀ B ∈ S, B.erase i = A.val.erase i → i ∉ B := by
  classical
  constructor
  · intro h B hB eq hi
    have ha : i ∉ A.val ∧ insert i A.val ∉ S := by simpa [forcedBit] using h
    have e : B = insert i A.val := by
      rw [← insert_erase hi,eq,erase_eq_of_notMem ha.1]
    exact ha.2 (e ▸ hB)
  · intro h
    have ha := h A.val A.property rfl
    have hn : insert i A.val ∉ S := by
      intro yes
      exact h _ yes (by simp [ha]) (mem_insert_self ..)
    simp [forcedBit,ha,hn]

variable [Fintype α]

def posterior {S : Finset (Finset α)} (p : Law ↥S) (i : α) (h : Finset α) :=
  (p.given (past i) h).mean (absentBit i)

def certainMass {S : Finset (Finset α)} (p : Law ↥S) (i : α) (h : Finset α) :=
  (p.given (past i) h).mean (forcedBit i)

theorem _root_.Clock0905Private.OrderedHistory.coord_condition (S : Finset (Finset α)) (p : Law ↥S)
    (b : α → Finset α → ℝ) (i : α) :
    (p.map (past i)).mean (fun h =>
      (posterior p i h - certainMass p i h)*log (1+b i h) +
      (1-posterior p i h)*log (1-b i h)) =
    p.mean (fun A => (absentBit i A - forcedBit i A)*log (1+bias b A i) +
      (1-absentBit i A)*log (1-bias b A i)) := by
  let f := fun A : ↥S => absentBit i A - forcedBit i A
  let g := fun A : ↥S => 1-absentBit i A
  have hf h : (p.given (past i) h).mean f = posterior p i h - certainMass p i h :=
    Law.mean_sub .. 
  have hg h : (p.given (past i) h).mean g = 1-posterior p i h := by
    simp [g,Law.mean_sub,posterior]
  simp_rw [← hf,← hg]
  rw [Law.mean_add,Law.mean_add]
  congr 1
  · simpa only [mul_comm, f, bias, past] using p.tower_weight (past i) (fun h => log (1+b i h)) f
  · simpa only [mul_comm, g, bias, past] using p.tower_weight (past i) (fun h => log (1-b i h)) g

omit [LinearOrder α] [Fintype α] in
theorem _root_.Clock0905Private.OrderedHistory.sum_within {Ω : Type*} [Fintype Ω] (p : Law Ω) (R : Finset α) (f : α → Ω → ℝ) :
    (∑ i ∈ R, p.mean (f i)) = p.mean (fun A => ∑ i ∈ R, f i A) := by
  unfold Law.mean; simp_rw [mul_sum]; exact sum_comm

/-- Ordered, conditional finite-projection inequality. The bias is an arbitrary strategy
on the original past. The two masses in each term use that very same conditioning. -/
theorem ordered_history (S : Finset (Finset α)) (hS : Closed S) (R : Finset α)
    (inside : ∀ A ∈ S, A ⊆ R) (p : Law ↥S) (b : α → Finset α → ℝ)
    (hb : ∀ i P, b i P ∈ Set.Ico (0:ℝ) 1) :
    p.entropy + ∑ i ∈ R, (p.map (past i)).mean (fun h =>
      (posterior p i h - certainMass p i h)*log (1+b i h) +
      (1-posterior p i h)*log (1-b i h)) ≤ log S.card := by
  simp_rw [coord_condition S p b]
  rw [sum_within]
  apply le_trans _ (ordered_projection b hb S hS R p)
  apply add_le_add_right
  apply p.mean_mono; intro A
  have eq (i : α) (hi : i ∈ R) :
      (absentBit i A-forcedBit i A)*log (1+bias b A i) +
      (1-absentBit i A)*log (1-bias b A i) =
      (if i ∈ A.val then log (1-bias b A i) else 0) +
      (if i ∈ addable S R A then log (1+bias b A i) else 0) := by
    by_cases ha : i ∈ A.val <;> by_cases hs : insert i A.val ∈ S <;>
      simp [absentBit,forcedBit,addable,ha,hs,hi]
  rw [sum_congr rfl eq, sum_add_distrib, ← sum_filter, ← sum_filter]
  have filt (T : Finset α) (sub : T ⊆ R) : R.filter (· ∈ T) = T := by
    ext i; simp only [mem_filter]; exact and_iff_right_of_imp (fun h => sub h)
  rw [filt _ (inside A A.property), filt (addable S R A) (fun _ h => (mem_sdiff.mp (mem_filter.mp h).1).1)]

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.ordered_history
