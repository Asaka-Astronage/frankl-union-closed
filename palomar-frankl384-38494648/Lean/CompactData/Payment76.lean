module

public import CompactData.AllCuts
public import CompactData.Stage76

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay76 : (book.col 76).eqOK stage76.affine=true := by decide +kernel
theorem active76 : book.active 76=stage76.price := by decide +kernel

end
end Frankl.Compact.Data
