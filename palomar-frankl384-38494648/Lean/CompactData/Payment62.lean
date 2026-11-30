module

public import CompactData.AllCuts
public import CompactData.Stage62

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay62 : (book.col 62).eqOK stage62.affine=true := by decide +kernel
theorem active62 : book.active 62=stage62.price := by decide +kernel

end
end Frankl.Compact.Data
