module

public import CompactData.AllCuts
public import CompactData.Stage64

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay64 : (book.col 64).eqOK stage64.affine=true := by decide +kernel
theorem active64 : book.active 64=stage64.price := by decide +kernel

end
end Frankl.Compact.Data
