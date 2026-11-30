module

public import CompactData.AllCuts
public import CompactData.Stage15

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay15 : (book.col 15).eqOK stage15.affine=true := by decide +kernel
theorem active15 : book.active 15=stage15.price := by decide +kernel

end
end Frankl.Compact.Data
