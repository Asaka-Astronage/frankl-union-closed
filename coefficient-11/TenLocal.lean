import Mathlib

namespace ExactHalfTen
open Finset

abbrev Trace := Finset (Fin 3)
abbrev Fiber := Finset Trace
def valid (h : Fiber) : Prop :=
  univ ∈ h ∧ ∀ a ∈ h, ∀ b ∈ h, a ∪ b ∈ h
def atTop (h : Fiber) : Prop :=
  univ ∈ h ∧ ∀ i : Fin 3, (univ : Trace).erase i ∈ h
instance (h : Fiber) : Decidable (valid h) := by unfold valid; infer_instance
instance (h : Fiber) : Decidable (atTop h) := by unfold atTop; infer_instance

def inc (h : Fiber) (i : Fin 3) : ℤ := (h.filter fun t => i ∈ t).card
def mass (h : Fiber) : ℤ := 3 * (∑ i, inc h i) - 4 * (h.card : ℤ)
def bias (h : Fiber) (i : Fin 3) : ℤ := (∑ j, inc h j) - inc h i - h.card
def ordinary (i : Fin 3) : Fiber := {∅, {i}, univ}
def ind (P : Prop) [Decidable P] : ℤ := if P then 1 else 0
def good (h : Fiber) (i : Fin 3) : ℤ := ind (h = ordinary i)
def mixed (h : Fiber) (i : Fin 3) : Prop :=
  ∅ ∈ h ∧ ({i} : Trace) ∈ h ∧ ∃ j : Fin 3, j ≠ i ∧ ({j} : Trace) ∈ h
instance (h : Fiber) (i : Fin 3) : Decidable (mixed h i) := by unfold mixed; infer_instance
def marks (h : Fiber) : ℤ := ∑ i, ind (mixed h i)
def partnersWeight (h : Fiber) (i : Fin 3) : ℤ := (∑ j, good h j) - good h i

set_option maxRecDepth 40000
set_option maxHeartbeats 15000000

theorem base_local : ∀ h : Fiber, (valid h ∨ h = ∅) →
    marks h ≤ 2 * mass h ∧
    (∀ i, 0 ≤ good h i + bias h i + mass h) ∧
    (∀ i, 3 * partnersWeight h i ≤ h.card) := by decide

theorem top_local : ∀ h : Fiber, atTop h →
    4 ≤ mass h ∧ 4 ≤ h.card ∧
    (∀ i, 4 ≤ good h i + bias h i + mass h) ∧
    (∀ i, partnersWeight h i = 0) := by decide

theorem forced_local : mass {univ} = 5 ∧ marks {univ} = 0 ∧
    (∀ i, good {univ} i + bias {univ} i + mass {univ} = 6) ∧
    (∀ i, partnersWeight {univ} i = 0) := by decide

theorem no_partner : ∀ h : Fiber, ∀ i, (∀ j : Fin 3, j ≠ i → h ≠ ordinary j) →
    partnersWeight h i = 0 := by decide

theorem ordinary_traces : ∀ i : Fin 3, (∅ : Trace) ∈ ordinary i ∧
    ({i} : Trace) ∈ ordinary i := by decide

end ExactHalfTen
