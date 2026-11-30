module

public import CompactData.AllCuts
public import CompactData.Stage07

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay7 : (book.col 7).eqOK stage7.affine=true := by decide +kernel
theorem active7 : book.active 7=stage7.price := by decide +kernel

end
end Frankl.Compact.Data
