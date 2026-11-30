module

public import Family
public import PFR.ForMathlib.Entropy.Basic
public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

@[expose] public section

/-! Equation (1) and its fibre version. Entropies and the data-processing inequality are from
the Apache-2.0 PFR library. The history of the union is a deterministic function of the two
input histories even when the coupling depends on the entire past. -/

namespace Frankl.Budget
open MeasureTheory ProbabilityTheory

local instance : MeasurableSpace (List Bool) := ⊤
local instance : DiscreteMeasurableSpace (List Bool) := ⟨fun _ => trivial⟩
local instance {Ω B : Type*} [Finite Ω] (f : Ω → B) : FiniteRange f := ⟨Set.finite_range f⟩

variable {α Ω : Type*} [DecidableEq α]

/-- The head is the most recently read coordinate. -/
def history (order : List α) (A : Finset α) : List Bool := order.map fun i => decide (i ∉ A)

theorem history_union (order : List α) (A B : Finset α) :
    history order (A ∪ B) = List.zipWith (· && ·) (history order A) (history order B) := by
  induction order with
  | nil => rfl
  | cons i tail ih =>
    simp only [history, List.map_cons, List.zipWith_cons_cons, List.cons.injEq]
    refine ⟨?_,ih⟩
    by_cases ha : i ∈ A <;> by_cases hb : i ∈ B <;> simp [ha,hb]

theorem history_injective {order : List α} (full : ∀ i, i ∈ order) : Function.Injective (history order) := by
  intro A B h
  ext i
  have eqbit := List.map_inj_left.mp h i (full i)
  simpa using eqbit

variable [Finite Ω] [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]

noncomputable def inputCost (A : Ω → Finset α) : List α → ℝ
  | [] => 0
  | i :: order => inputCost A order +
      condEntropy (fun ω => decide (i ∉ A ω)) (history order ∘ A) μ

noncomputable def unionCost (A B : Ω → Finset α) : List α → ℝ
  | [] => 0
  | i :: order => unionCost A B order +
      condEntropy (fun ω => decide (i ∉ A ω ∪ B ω))
        (fun ω => (history order (A ω),history order (B ω))) μ

private theorem step (i : α) (order : List α) (A : Ω → Finset α) :
    entropy (history (i :: order) ∘ A) μ =
      entropy (history order ∘ A) μ + condEntropy (fun ω => decide (i ∉ A ω)) (history order ∘ A) μ := by
  let X := fun ω => decide (i ∉ A ω)
  let Y := history order ∘ A
  let join : Bool × List Bool → List Bool := fun p => p.1 :: p.2
  have hj : Function.Injective join := by
    intro p q h
    exact Prod.ext (List.cons.inj h).1 (List.cons.inj h).2
  exact (entropy_comp_of_injective μ (X:=fun ω => (X ω,Y ω)) .of_discrete join hj).trans
    (chain_rule μ (X:=X) (Y:=Y) .of_discrete .of_discrete)

theorem input_chain (A : Ω → Finset α) (order : List α) :
    inputCost μ A order = entropy (history order ∘ A) μ := by
  induction order with
  | nil => exact (entropy_const (μ:=μ) ([] : List Bool)).symm
  | cons i tail ih => rw [inputCost,ih,step]

theorem union_chain_le (A B : Ω → Finset α) (order : List α) :
    unionCost μ A B order ≤ entropy (history order ∘ fun ω => A ω ∪ B ω) μ := by
  induction order with
  | nil => exact le_of_eq (entropy_const (μ:=μ) ([] : List Bool)).symm
  | cons i tail ih =>
    rw [step,unionCost]
    apply add_le_add ih
    let Z := fun ω => decide (i ∉ A ω ∪ B ω)
    let H := fun ω => (history tail (A ω),history tail (B ω))
    let f : List Bool × List Bool → List Bool := fun p => List.zipWith (· && ·) p.1 p.2
    have eqhist : (history tail ∘ fun ω => A ω ∪ B ω) = f ∘ H :=
      funext fun ω => history_union tail (A ω) (B ω)
    rw [eqhist]
    exact condEntropy_comp_ge μ (X:=H) (Y:=Z) .of_discrete .of_discrete f

variable [Fintype α]

/-- The separate budget holds for each coupling of family members, for every complete order.
Only the input whose entropy appears on the right needs to be uniform. -/
theorem union_budget {F : Finset (Finset α)} (hF : Closed F)
    (A B : Ω → Finset α) (hA : ∀ᵐ ω ∂μ, A ω ∈ F) (hB : ∀ᵐ ω ∂μ, B ω ∈ F)
    (hu : IsUniform (F : Set (Finset α)) A μ) (order : List α) (full : ∀ i, i ∈ order) :
    unionCost μ A B order ≤ inputCost μ A order := by
  have hz : ∀ᵐ ω ∂μ, A ω ∪ B ω ∈ F := by
    filter_upwards [hA,hB] with ω a b using hF _ a _ b
  have bound := entropy_le_log_card_of_mem (μ:=μ) .of_discrete hz
  have logeq := hu.entropy_eq Measurable.of_discrete
  rw [Nat.card_eq_finsetCard] at logeq
  rw [input_chain, entropy_comp_of_injective μ .of_discrete _ (history_injective full), logeq]
  refine (union_chain_le μ A B order).trans ?_
  rw [entropy_comp_of_injective μ .of_discrete _ (history_injective full)]
  exact bound

/-- If the common trace is fixed, the same entropy budget is available on that fibre. -/
theorem fiber_budget {F : Finset (Finset α)} (hF : Closed F) (K P : Finset α)
    (A B : Ω → Finset α) (hA : ∀ᵐ ω ∂μ, A ω ∈ fiber F K P)
    (hB : ∀ᵐ ω ∂μ, B ω ∈ fiber F K P) (hu : IsUniform (fiber F K P : Set (Finset α)) A μ)
    (order : List α) (full : ∀ i, i ∈ order) :
    unionCost μ A B order ≤ inputCost μ A order :=
  union_budget μ (fiber_closed hF K P) A B hA hB hu order full

end Frankl.Budget
#print axioms Frankl.Budget.union_budget
#print axioms Frankl.Budget.fiber_budget
