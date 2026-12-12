import Research
open Research

/- Closed test: all families of subsets of three named points, pivot bit 0.
   The pivot is required to have maximum frequency, including ties.
   Row code i∈0..7 is present iff bit i of f is set. -/
namespace Three
def rows (f : Nat) := (List.range 8).filter (fun i => f.testBit i)
def deg (f j : Nat) := ((rows f).filter (fun i => i.testBit j)).length
def miss (f j : Nat) :=
  ((rows f).filter (fun i => !(i.testBit 0) && !(i.testBit j))).length
def valid (f : Nat) : Bool :=
  let r := rows f
  (r.all fun i => r.all fun j => f.testBit (i ||| j)) &&
  ([0,1,2].all fun j =>
    decide (0 < deg f j) && decide (deg f j ≤ deg f 0) &&
    r.any (fun i => i != 0 && !(i.testBit j)))

-- Maximum pivot gives |d0-dj| = d0-dj. cost = 2 N D_x.
def cost (f : Nat) : Nat :=
  let s := fun j => 2 * miss f j + (deg f 0 - deg f j)
  min (s 1) (s 2)
def T : Job Nat :=
  ⟨fun f => f ∈ List.range 256 ∧ valid f = true, fun f => 2 * cost f ≤ (rows f).length⟩
def strict : Job Nat := ⟨T.eligible,fun f => 2 * cost f < (rows f).length⟩

def scan (phase : Bool) : Bool :=
  (List.range 256).all (fun f => !(f.testBit 0 == phase) || !(valid f) ||
    decide (2 * cost f ≤ (rows f).length))

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
theorem emptyAbsent : scan false = true := by decide +kernel
theorem emptyPresent : scan true = true := by decide +kernel

def part (phase : Bool) (h : scan phase = true) : Fragment T where
  region f := f.testBit 0 = phase
  proof f hf he := by
    have q := List.all_eq_true.mp h f hf.1
    have hv := hf.2
    simp [he,hv] at q
    exact q

def first := part false emptyAbsent
def second := part true emptyPresent
theorem afterFirst (f : Nat) :
    Pending [first] f ↔ T.eligible f ∧ f.testBit 0 = true := by
  simp [Pending,Covered,first,part]
theorem quarters : Goal T := by
  apply finish [first,second]
  intro f _
  cases e : f.testBit 0
  · exact ⟨first,by simp,e⟩
  · exact ⟨second,by simp,e⟩

def strictCounter : Refutation strict := ⟨255,by unfold strict T; dsimp; decide +kernel,by change ¬ 2 * cost 255 < (rows 255).length; decide +kernel⟩
theorem strictFalse : ¬ Goal strict := fun h => no_conflict h strictCounter
def candidates := (List.range 256).filter valid
#eval (candidates.length, (candidates.filter (fun f => f.testBit 0)).length,
       (candidates.filter (fun f => 2*cost f == (rows f).length)).length)
#print axioms Three.quarters
#print axioms Three.strictFalse
end Three
