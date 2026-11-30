module

public import CompactData.AllCuts
public import CompactData.Stage89

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay89 : (book.col 89).eqOK stage89.affine=true := by decide +kernel
theorem active89 : book.active 89=stage89.price := by decide +kernel

end
end Frankl.Compact.Data
