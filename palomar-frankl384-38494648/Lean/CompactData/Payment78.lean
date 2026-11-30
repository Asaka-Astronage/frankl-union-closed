module

public import CompactData.AllCuts
public import CompactData.Stage78

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay78 : (book.col 78).eqOK stage78.affine=true := by decide +kernel
theorem active78 : book.active 78=stage78.price := by decide +kernel

end
end Frankl.Compact.Data
