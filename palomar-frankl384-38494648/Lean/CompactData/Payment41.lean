module

public import CompactData.AllCuts
public import CompactData.Stage41

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay41 : (book.col 41).eqOK stage41.affine=true := by decide +kernel
theorem active41 : book.active 41=stage41.price := by decide +kernel

end
end Frankl.Compact.Data
