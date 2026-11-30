module

public import CompactData.AllCuts
public import CompactData.Stage59

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay59 : (book.col 59).eqOK stage59.affine=true := by decide +kernel
theorem active59 : book.active 59=stage59.price := by decide +kernel

end
end Frankl.Compact.Data
