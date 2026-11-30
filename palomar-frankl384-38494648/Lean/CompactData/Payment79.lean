module

public import CompactData.AllCuts
public import CompactData.Stage79

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay79 : (book.col 79).eqOK stage79.affine=true := by decide +kernel
theorem active79 : book.active 79=stage79.price := by decide +kernel

end
end Frankl.Compact.Data
