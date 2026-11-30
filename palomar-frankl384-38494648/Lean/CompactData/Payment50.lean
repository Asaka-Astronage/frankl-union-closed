module

public import CompactData.AllCuts
public import CompactData.Stage50

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay50 : (book.col 50).eqOK stage50.affine=true := by decide +kernel
theorem active50 : book.active 50=stage50.price := by decide +kernel

end
end Frankl.Compact.Data
