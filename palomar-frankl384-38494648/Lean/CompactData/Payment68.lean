module

public import CompactData.AllCuts
public import CompactData.Stage68

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay68 : (book.col 68).eqOK stage68.affine=true := by decide +kernel
theorem active68 : book.active 68=stage68.price := by decide +kernel

end
end Frankl.Compact.Data
