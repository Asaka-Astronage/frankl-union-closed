module

public import CompactData.AllCuts
public import CompactData.Stage29

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay29 : (book.col 29).eqOK stage29.affine=true := by decide +kernel
theorem active29 : book.active 29=stage29.price := by decide +kernel

end
end Frankl.Compact.Data
