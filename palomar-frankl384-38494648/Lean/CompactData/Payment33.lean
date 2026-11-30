module

public import CompactData.AllCuts
public import CompactData.Stage33

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay33 : (book.col 33).eqOK stage33.affine=true := by decide +kernel
theorem active33 : book.active 33=stage33.price := by decide +kernel

end
end Frankl.Compact.Data
