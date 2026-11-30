module

public import CompactData.AllCuts
public import CompactData.Stage65

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay65 : (book.col 65).eqOK stage65.affine=true := by decide +kernel
theorem active65 : book.active 65=stage65.price := by decide +kernel

end
end Frankl.Compact.Data
