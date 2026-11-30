module

public import CompactData.AllCuts
public import CompactData.Stage46

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay46 : (book.col 46).eqOK stage46.affine=true := by decide +kernel
theorem active46 : book.active 46=stage46.price := by decide +kernel

end
end Frankl.Compact.Data
