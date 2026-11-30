module

public import CompactData.AllCuts
public import CompactData.Stage88

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay88 : (book.col 88).eqOK stage88.affine=true := by decide +kernel
theorem active88 : book.active 88=stage88.price := by decide +kernel

end
end Frankl.Compact.Data
