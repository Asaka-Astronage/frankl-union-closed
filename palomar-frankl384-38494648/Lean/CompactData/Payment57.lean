module

public import CompactData.AllCuts
public import CompactData.Stage57

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay57 : (book.col 57).eqOK stage57.affine=true := by decide +kernel
theorem active57 : book.active 57=stage57.price := by decide +kernel

end
end Frankl.Compact.Data
