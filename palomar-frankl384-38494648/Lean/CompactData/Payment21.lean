module

public import CompactData.AllCuts
public import CompactData.Stage21

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay21 : (book.col 21).eqOK stage21.affine=true := by decide +kernel
theorem active21 : book.active 21=stage21.price := by decide +kernel

end
end Frankl.Compact.Data
