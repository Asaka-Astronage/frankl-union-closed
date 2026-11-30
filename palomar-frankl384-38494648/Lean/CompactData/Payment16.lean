module

public import CompactData.AllCuts
public import CompactData.Stage16

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay16 : (book.col 16).eqOK stage16.affine=true := by decide +kernel
theorem active16 : book.active 16=stage16.price := by decide +kernel

end
end Frankl.Compact.Data
