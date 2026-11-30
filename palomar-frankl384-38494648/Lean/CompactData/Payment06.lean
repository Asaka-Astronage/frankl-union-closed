module

public import CompactData.AllCuts
public import CompactData.Stage06

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay6 : (book.col 6).eqOK stage6.affine=true := by decide +kernel
theorem active6 : book.active 6=stage6.price := by decide +kernel

end
end Frankl.Compact.Data
