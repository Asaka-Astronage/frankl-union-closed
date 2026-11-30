module

public import CompactData.AllCuts
public import CompactData.Stage70

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay70 : (book.col 70).eqOK stage70.affine=true := by decide +kernel
theorem active70 : book.active 70=stage70.price := by decide +kernel

end
end Frankl.Compact.Data
