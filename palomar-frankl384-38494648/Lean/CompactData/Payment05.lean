module

public import CompactData.AllCuts
public import CompactData.Stage05

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay5 : (book.col 5).eqOK stage5.affine=true := by decide +kernel
theorem active5 : book.active 5=stage5.price := by decide +kernel

end
end Frankl.Compact.Data
