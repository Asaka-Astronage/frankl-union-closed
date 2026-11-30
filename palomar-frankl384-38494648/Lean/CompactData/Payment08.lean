module

public import CompactData.AllCuts
public import CompactData.Stage08

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay8 : (book.col 8).eqOK stage8.affine=true := by decide +kernel
theorem active8 : book.active 8=stage8.price := by decide +kernel

end
end Frankl.Compact.Data
