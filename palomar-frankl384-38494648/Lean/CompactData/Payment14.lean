module

public import CompactData.AllCuts
public import CompactData.Stage14

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay14 : (book.col 14).eqOK stage14.affine=true := by decide +kernel
theorem active14 : book.active 14=stage14.price := by decide +kernel

end
end Frankl.Compact.Data
