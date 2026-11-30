module

public import CompactData.AllCuts
public import CompactData.Stage49

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay49 : (book.col 49).eqOK stage49.affine=true := by decide +kernel
theorem active49 : book.active 49=stage49.price := by decide +kernel

end
end Frankl.Compact.Data
