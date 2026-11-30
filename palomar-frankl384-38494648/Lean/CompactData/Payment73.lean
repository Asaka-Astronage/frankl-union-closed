module

public import CompactData.AllCuts
public import CompactData.Stage73

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay73 : (book.col 73).eqOK stage73.affine=true := by decide +kernel
theorem active73 : book.active 73=stage73.price := by decide +kernel

end
end Frankl.Compact.Data
