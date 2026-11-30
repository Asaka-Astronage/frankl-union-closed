module

public import CompactData.AllCuts
public import CompactData.Stage30

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay30 : (book.col 30).eqOK stage30.affine=true := by decide +kernel
theorem active30 : book.active 30=stage30.price := by decide +kernel

end
end Frankl.Compact.Data
