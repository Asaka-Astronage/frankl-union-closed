module

public import CompactData.AllCuts
public import CompactData.Stage69

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay69 : (book.col 69).eqOK stage69.affine=true := by decide +kernel
theorem active69 : book.active 69=stage69.price := by decide +kernel

end
end Frankl.Compact.Data
