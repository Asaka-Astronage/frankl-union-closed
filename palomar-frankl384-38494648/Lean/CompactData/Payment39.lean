module

public import CompactData.AllCuts
public import CompactData.Stage39

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay39 : (book.col 39).eqOK stage39.affine=true := by decide +kernel
theorem active39 : book.active 39=stage39.price := by decide +kernel

end
end Frankl.Compact.Data
