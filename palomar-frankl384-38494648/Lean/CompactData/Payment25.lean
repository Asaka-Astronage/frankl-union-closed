module

public import CompactData.AllCuts
public import CompactData.Stage25

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay25 : (book.col 25).eqOK stage25.affine=true := by decide +kernel
theorem active25 : book.active 25=stage25.price := by decide +kernel

end
end Frankl.Compact.Data
