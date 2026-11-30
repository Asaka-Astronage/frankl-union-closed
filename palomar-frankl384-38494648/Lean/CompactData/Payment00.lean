module

public import CompactData.AllCuts
public import CompactData.Stage00

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay0 : (book.col 0).eqOK stage0.affine=true := by decide +kernel
theorem active0 : book.active 0=stage0.price := by decide +kernel

end
end Frankl.Compact.Data
