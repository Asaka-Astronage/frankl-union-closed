module

public import CompactData.AllCuts
public import CompactData.Stage66

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay66 : (book.col 66).eqOK stage66.affine=true := by decide +kernel
theorem active66 : book.active 66=stage66.price := by decide +kernel

end
end Frankl.Compact.Data
