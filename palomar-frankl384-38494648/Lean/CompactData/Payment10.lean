module

public import CompactData.AllCuts
public import CompactData.Stage10

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay10 : (book.col 10).eqOK stage10.affine=true := by decide +kernel
theorem active10 : book.active 10=stage10.price := by decide +kernel

end
end Frankl.Compact.Data
