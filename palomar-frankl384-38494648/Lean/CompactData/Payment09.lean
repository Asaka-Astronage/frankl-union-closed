module

public import CompactData.AllCuts
public import CompactData.Stage09

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay9 : (book.col 9).eqOK stage9.affine=true := by decide +kernel
theorem active9 : book.active 9=stage9.price := by decide +kernel

end
end Frankl.Compact.Data
