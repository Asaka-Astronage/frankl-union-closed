module

public import CompactData.AllCuts
public import CompactData.Stage24

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay24 : (book.col 24).eqOK stage24.affine=true := by decide +kernel
theorem active24 : book.active 24=stage24.price := by decide +kernel

end
end Frankl.Compact.Data
