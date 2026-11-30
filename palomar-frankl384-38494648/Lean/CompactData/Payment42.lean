module

public import CompactData.AllCuts
public import CompactData.Stage42

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay42 : (book.col 42).eqOK stage42.affine=true := by decide +kernel
theorem active42 : book.active 42=stage42.price := by decide +kernel

end
end Frankl.Compact.Data
