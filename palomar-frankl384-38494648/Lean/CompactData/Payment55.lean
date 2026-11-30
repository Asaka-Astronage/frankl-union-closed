module

public import CompactData.AllCuts
public import CompactData.Stage55

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay55 : (book.col 55).eqOK stage55.affine=true := by decide +kernel
theorem active55 : book.active 55=stage55.price := by decide +kernel

end
end Frankl.Compact.Data
