module

public import CompactData.AllCuts
public import CompactData.Stage31

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay31 : (book.col 31).eqOK stage31.affine=true := by decide +kernel
theorem active31 : book.active 31=stage31.price := by decide +kernel

end
end Frankl.Compact.Data
