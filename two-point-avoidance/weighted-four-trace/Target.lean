import Research
open Research
namespace WP2

-- N = row count; b = count of rows containing a chosen maximum point.
-- k = smallest nonempty avoiding row after merging clones.
-- m = maximum 3*l+j over partners, s = 2*N*D_x.
structure Stats where
  N : Nat
  b : Nat
  k : Nat
  m : Nat
  s : Nat

-- x is an abstract data point. R records its realization by a genuine family.
-- It is NOT defined by a few arithmetic inequalities.
def eligible (x : Stats) : Prop :=
  0 < x.b ∧ x.b < x.N ∧ 0 < x.k ∧ x.s + x.m + x.b = 2*x.N

def third (R : Stats → Prop) : Job Stats :=
  ⟨fun x => R x ∧ eligible x,fun x => 3*x.s < 2*x.N⟩
def weaker (R : Stats → Prop) : Job Stats :=
  ⟨fun x => R x ∧ eligible x,fun x => 12500*x.s < 9339*x.N⟩

-- Separation between pre-registered task and solution modules.
inductive Bucket where
  | small | high | four | larger
deriving DecidableEq, Repr

def keys := [Bucket.small,.high,.four,.larger]
theorem everyKey (i : Bucket) : i ∈ keys := by cases i <;> decide
def bucket (x : Stats) : Bucket :=
  if x.k ≤ 3 then .small else if 11*x.b ≥ 10*x.N then .high
  else if x.k = 4 then .four else .larger
end WP2
