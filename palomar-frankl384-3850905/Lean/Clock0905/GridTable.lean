module

public import Clock0905.InsideTail
public import Packed

@[expose] public section

namespace Frankl.Clock0905
open Packed (Table Code)
set_option maxRecDepth 8000
noncomputable section

/-- The old packed comparison certifies 141 coefficients per machine integer.
Two blocks cover the 233 actual nodes. The unused digits in the second block
are checked along with the others. -/
structure IntTable where
  left : Table
  right : Table
  leftOK : left.valid = true
  rightOK : right.valid = true

def IntTable.get (t : IntTable) (i : ℕ) : ℤ :=
  if i < 141 then (Packed.digit t.left.data i:ℤ)-t.left.bias
  else (Packed.digit t.right.data (i-141):ℤ)-t.right.bias

def IntTable.block (t : IntTable) (b : Bool) := if b then t.right else t.left
theorem IntTable.block_ok (t : IntTable) (b : Bool) : (t.block b).valid=true := by
  cases b
  · exact t.leftOK
  · exact t.rightOK

theorem IntTable.block_get (t : IntTable) (i : Fin 233) :
    (t.block (decide (141 ≤ i.val))).get ⟨i.val % 141, Nat.mod_lt _ (by decide)⟩ = t.get i.val := by
  by_cases h : i.val < 141
  · simp only [IntTable.block,IntTable.get,if_pos h,show ¬141 ≤ i.val by omega,decide_false,
      Bool.false_eq_true,ite_false,Packed.Table.get,Nat.mod_eq_of_lt h]
  · have e : i.val % 141 = i.val-141 := by omega
    simp only [IntTable.block,IntTable.get,if_neg h,show 141 ≤ i.val by omega,decide_true,
      ite_true,Packed.Table.get,e]

def scaled (t : IntTable) (i : Fin 233) : ℚ := (t.get i.val:ℚ)/10^10

end
end Frankl.Clock0905
