module

public import CompactData.AllCuts
public import CompactData.Stage36

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay36 : (book.col 36).eqOK stage36.affine=true := by decide +kernel
theorem active36 : book.active 36=stage36.price := by decide +kernel

end
end Frankl.Compact.Data
