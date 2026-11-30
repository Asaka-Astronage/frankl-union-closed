module

public import CompactData.AllCuts
public import CompactData.Stage01

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay1 : (book.col 1).eqOK stage1.affine=true := by decide +kernel
theorem active1 : book.active 1=stage1.price := by decide +kernel

end
end Frankl.Compact.Data
