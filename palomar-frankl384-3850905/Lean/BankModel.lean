module

public import GridFeatures

@[expose] public section

namespace Frankl.Grid
open GridRounding Certificate Certificate.Data
noncomputable section

structure Registered (select : N → Node) (rho : ℚ) (phase : Bool) extends Model select where
  rho_eq : k.rho=rho
  phase_eq : k.phase=phase

def lookup (k : Kernel) (n : N) : Node := k.nodes.toArray[n.val]?.getD default

def alignedAt (k : Kernel) (i : ℕ) : Bool :=
  let n := k.nodes.toArray[i]?.getD default
  decide (n.x=(pt i).x ∧ n.u.length≤dim ∧ n.v.length≤dim ∧ n.w.length≤dim)

def aligned (k : Kernel) : Bool := (List.range 141).all (alignedAt k)

theorem alignment {k : Kernel} (h : aligned k=true) (n : N) :
    (lookup k n).x=(pt n).x ∧ (lookup k n).u.length≤dim ∧ (lookup k n).v.length≤dim ∧ (lookup k n).w.length≤dim := by
  exact of_decide_eq_true (List.all_eq_true.mp h n (List.mem_range.mpr n.isLt))

def makeModel (k : Kernel) (good : valid k baseGrid) (spec : aligned k=true) : Model (lookup k) where
  k := k
  good := good
  mem n := by
    have length := congrArg List.length good.1
    simp only [List.length_map] at length
    have card : baseGrid.length=141 := by decide +kernel
    have lt : (n:ℕ)<k.nodes.length := by rw [length,card]; exact n.isLt
    simp only [lookup,List.getElem?_toArray,List.getElem?_eq_getElem lt,Option.getD_some]
    exact List.getElem_mem ..
  align n := by simp only [xQ,Point.xQ,(alignment spec n).1]
  shape n := (alignment spec n).2

end
end Frankl.Grid
