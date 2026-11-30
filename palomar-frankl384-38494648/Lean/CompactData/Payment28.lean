module

public import CompactData.AllCuts
public import CompactData.Stage28

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay28 : (book.col 28).eqOK stage28.affine=true := by decide +kernel
theorem active28 : book.active 28=stage28.price := by decide +kernel

end
end Frankl.Compact.Data
