module

public import CompactData.AllCuts
public import CompactData.Stage27

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay27 : (book.col 27).eqOK stage27.affine=true := by decide +kernel
theorem active27 : book.active 27=stage27.price := by decide +kernel

end
end Frankl.Compact.Data
