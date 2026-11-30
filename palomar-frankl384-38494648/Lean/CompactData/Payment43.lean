module

public import CompactData.AllCuts
public import CompactData.Stage43

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay43 : (book.col 43).eqOK stage43.affine=true := by decide +kernel
theorem active43 : book.active 43=stage43.price := by decide +kernel

end
end Frankl.Compact.Data
