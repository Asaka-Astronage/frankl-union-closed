module

public import CompactData.AllCuts
public import CompactData.Stage20

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay20 : (book.col 20).eqOK stage20.affine=true := by decide +kernel
theorem active20 : book.active 20=stage20.price := by decide +kernel

end
end Frankl.Compact.Data
