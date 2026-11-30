module

public import CompactData.AllCuts
public import CompactData.Stage19

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay19 : (book.col 19).eqOK stage19.affine=true := by decide +kernel
theorem active19 : book.active 19=stage19.price := by decide +kernel

end
end Frankl.Compact.Data
