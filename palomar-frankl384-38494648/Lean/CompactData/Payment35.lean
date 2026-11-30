module

public import CompactData.AllCuts
public import CompactData.Stage35

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay35 : (book.col 35).eqOK stage35.affine=true := by decide +kernel
theorem active35 : book.active 35=stage35.price := by decide +kernel

end
end Frankl.Compact.Data
