module

public import CompactData.AllCuts
public import CompactData.Stage58

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay58 : (book.col 58).eqOK stage58.affine=true := by decide +kernel
theorem active58 : book.active 58=stage58.price := by decide +kernel

end
end Frankl.Compact.Data
