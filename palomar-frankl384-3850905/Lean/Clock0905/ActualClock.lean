module

public import Clock0905.Clock

@[expose] public section

namespace Frankl.Clock0905
open Finset
noncomputable section

/-- Run-length representation of clock0905.clockLengths in certificate order. -/
def length0905 (i : Fin 122) : ℕ :=
  if i.val < 92 then 16 else if i.val < 94 then 8 else if i.val < 98 then 4
  else if i.val < 106 then 2 else 1

theorem length0905_pos (i : Fin 122) : 0 < length0905 i := by
  unfold length0905; split_ifs <;> decide

set_option maxRecDepth 4096 in
theorem length0905_total : ∑ i, length0905 i = 1536 := by decide +kernel

theorem weight0905 (i : Fin 122) :
    columnWeight length0905 length0905_pos i = (61:ℝ)*length0905 i/768 := by
  have h : (∑ j, (length0905 j:ℝ)) = 1536 := by exact_mod_cast length0905_total
  simp [columnWeight, stageLaw, h]; ring

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.weight0905
