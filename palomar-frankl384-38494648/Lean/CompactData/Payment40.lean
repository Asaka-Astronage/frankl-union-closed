module

public import CompactData.AllCuts
public import CompactData.Stage40

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay40 : (book.col 40).eqOK stage40.affine=true := by decide +kernel
theorem active40 : book.active 40=stage40.price := by decide +kernel

end
end Frankl.Compact.Data
