module

public import CompactData.AllCuts
public import CompactData.Stage67

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay67 : (book.col 67).eqOK stage67.affine=true := by decide +kernel
theorem active67 : book.active 67=stage67.price := by decide +kernel

end
end Frankl.Compact.Data
