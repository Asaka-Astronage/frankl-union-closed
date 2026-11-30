module

public import CompactData.AllCuts
public import CompactData.Stage26

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay26 : (book.col 26).eqOK stage26.affine=true := by decide +kernel
theorem active26 : book.active 26=stage26.price := by decide +kernel

end
end Frankl.Compact.Data
