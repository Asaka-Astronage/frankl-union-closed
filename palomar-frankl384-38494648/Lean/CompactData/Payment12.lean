module

public import CompactData.AllCuts
public import CompactData.Stage12

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay12 : (book.col 12).eqOK stage12.affine=true := by decide +kernel
theorem active12 : book.active 12=stage12.price := by decide +kernel

end
end Frankl.Compact.Data
