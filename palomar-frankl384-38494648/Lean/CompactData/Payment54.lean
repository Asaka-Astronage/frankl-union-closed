module

public import CompactData.AllCuts
public import CompactData.Stage54

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay54 : (book.col 54).eqOK stage54.affine=true := by decide +kernel
theorem active54 : book.active 54=stage54.price := by decide +kernel

end
end Frankl.Compact.Data
