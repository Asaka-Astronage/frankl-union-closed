module

public import CompactData.AllCuts
public import CompactData.Stage18

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay18 : (book.col 18).eqOK stage18.affine=true := by decide +kernel
theorem active18 : book.active 18=stage18.price := by decide +kernel

end
end Frankl.Compact.Data
