module

public import CompactData.AllCuts
public import CompactData.Stage61

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay61 : (book.col 61).eqOK stage61.affine=true := by decide +kernel
theorem active61 : book.active 61=stage61.price := by decide +kernel

end
end Frankl.Compact.Data
