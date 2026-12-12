import Std
namespace Scope
-- Each row is an external interval enclosure, scaled by 10^6.
structure Row where
  method : Nat
  peak : Nat
  size : Nat
  selected : Bool
  lo : Int
  hi : Int
  positiveSize : size > 0
  valid : lo ≤ hi
structure Target where
  method : Nat
  cap : Option Nat -- parts per million
  selectedOnly : Bool
  strict : Bool
  deriving DecidableEq, Repr

def eligible (t : Target) (r : Row) : Bool :=
  (t.method == r.method) && (!t.selectedOnly || r.selected) &&
  match t.cap with
  | none => true
  | some c => decide (r.peak * 1000000 ≤ c * r.size)
def bad (t : Target) (r : Row) : Bool :=
  if t.strict then decide (r.hi ≤ 0) else decide (r.hi < 0)
def Objection (t : Target) (r : Row) : Prop :=
  eligible t r = true ∧ bad t r = true
inductive Result where
  | refuted | noEvidence | openCase
  deriving DecidableEq, Repr
def assess (t : Target) (rs : List Row) : Result :=
  if rs.any (fun r => eligible t r && bad t r) then .refuted
  else if rs.any (eligible t) then .openCase else .noEvidence

theorem exactScope (t : Target) (rs : List Row) :
    assess t rs = .refuted ↔ ∃ r ∈ rs, Objection t r := by
  unfold assess
  split <;> rename_i h
  · simp [List.any_eq_true] at h
    exact iff_of_true rfl h
  · simp [List.any_eq_true] at h
    split <;> simp [Objection] <;> exact h

theorem sound (t : Target) (rs : List Row) (value : Row → Int)
    (upper : ∀ r ∈ rs, value r ≤ r.hi)
    (hit : assess t rs = .refuted) :
    ¬ ∀ r ∈ rs, eligible t r = true → (if t.strict then 0 < value r else 0 ≤ value r) := by
  obtain ⟨r,hr,he,hb⟩ := (exactScope t rs).mp hit
  intro good
  have g := good r hr he
  have b := upper r hr
  cases e : t.strict <;> simp [bad,e] at hb g <;> omega

-- For any class of methods, the negation of a global solution has this quantifier order.
theorem globalFailure {M X : Type} (ok : M → X → Prop) :
    (¬ ∃ m, ∀ x, ok m x) ↔ ∀ m, ∃ x, ¬ ok m x := by simp
theorem adaptiveFailure {M X : Type} (ok : M → X → Prop) :
    (¬ ∀ x, ∃ m, ok m x) ↔ ∃ x, ∀ m, ¬ ok m x := by simp
theorem different : (¬ ∃ m : Bool, ∀ x : Bool, m = x) ∧
    (∀ x : Bool, ∃ m : Bool, m = x) := by decide
#print axioms exactScope
#print axioms sound
#print axioms globalFailure
#print axioms adaptiveFailure
#print axioms different
end Scope
