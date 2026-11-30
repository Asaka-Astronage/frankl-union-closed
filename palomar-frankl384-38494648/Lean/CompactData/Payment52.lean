module

public import CompactData.AllCuts
public import CompactData.Stage52

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay52 : (book.col 52).eqOK stage52.affine=true := by decide +kernel
theorem active52 : book.active 52=stage52.price := by decide +kernel

end
end Frankl.Compact.Data
