module

public import CompactData.AllCuts
public import CompactData.Stage82

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay82 : (book.col 82).eqOK stage82.affine=true := by decide +kernel
theorem active82 : book.active 82=stage82.price := by decide +kernel

end
end Frankl.Compact.Data
