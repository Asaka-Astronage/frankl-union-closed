module

public import CompactData.AllCuts
public import CompactData.Stage44

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay44 : (book.col 44).eqOK stage44.affine=true := by decide +kernel
theorem active44 : book.active 44=stage44.price := by decide +kernel

end
end Frankl.Compact.Data
