module

public import CompactData.AllCuts
public import CompactData.Stage53

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay53 : (book.col 53).eqOK stage53.affine=true := by decide +kernel
theorem active53 : book.active 53=stage53.price := by decide +kernel

end
end Frankl.Compact.Data
