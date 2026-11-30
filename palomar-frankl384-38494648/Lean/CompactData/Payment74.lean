module

public import CompactData.AllCuts
public import CompactData.Stage74

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay74 : (book.col 74).eqOK stage74.affine=true := by decide +kernel
theorem active74 : book.active 74=stage74.price := by decide +kernel

end
end Frankl.Compact.Data
