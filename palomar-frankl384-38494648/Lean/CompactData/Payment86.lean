module

public import CompactData.AllCuts
public import CompactData.Stage86

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay86 : (book.col 86).eqOK stage86.affine=true := by decide +kernel
theorem active86 : book.active 86=stage86.price := by decide +kernel

end
end Frankl.Compact.Data
