module

public import CompactData.AllCuts
public import CompactData.Stage51

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay51 : (book.col 51).eqOK stage51.affine=true := by decide +kernel
theorem active51 : book.active 51=stage51.price := by decide +kernel

end
end Frankl.Compact.Data
