import Mathlib

open scoped BigOperators
namespace FranklMon

def UnionClosed {X : Type*} [DecidableEq X] (F : Finset (Finset X)) : Prop :=
  ∀ A ∈ F, ∀ B ∈ F, A ∪ B ∈ F

def ground {X : Type*} [DecidableEq X] (F : Finset (Finset X)) : Finset X :=
  F.biUnion id

structure Admissible {X : Type*} [DecidableEq X] (allowEmpty : Bool)
    (F : Finset (Finset X)) : Prop where
  closed : UnionClosed F
  active : (ground F).Nonempty
  empty_rule : allowEmpty = false → ∅ ∉ F

structure ValidWeight {X : Type*} (F : Finset (Finset X)) (w : F → ℝ) : Prop where
  nonneg : ∀ A, 0 ≤ w A
  mono : ∀ A B : F, A.val ⊆ B.val → w A ≤ w B
  total_pos : 0 < ∑ A, w A

noncomputable def weightedFreq {X : Type*} [DecidableEq X]
    {F : Finset (Finset X)} (w : F → ℝ) (x : X) : ℝ :=
  (∑ A : F, if x ∈ A.val then w A else 0) / ∑ A, w A

noncomputable def freq {X : Type*} [DecidableEq X]
    (F : Finset (Finset X)) (x : X) : ℝ :=
  ((F.filter (x ∈ ·)).card : ℝ) / F.card

def Unweighted (allowEmpty : Bool) (c : ℝ) : Prop :=
  ∀ (X : Type) [Fintype X] [DecidableEq X] (F : Finset (Finset X)),
    Admissible allowEmpty F → ∃ x ∈ ground F, c ≤ freq F x

def Weighted (allowEmpty : Bool) (c : ℝ) : Prop :=
  ∀ (X : Type) [Fintype X] [DecidableEq X] (F : Finset (Finset X)),
    Admissible allowEmpty F → ∀ w : F → ℝ, ValidWeight F w →
    ∃ x ∈ ground F, c ≤ weightedFreq w x

noncomputable def c_UC (allowEmpty : Bool) : ℝ := sSup {c | Unweighted allowEmpty c}
noncomputable def c_mon (allowEmpty : Bool) : ℝ := sSup {c | Weighted allowEmpty c}

end FranklMon
