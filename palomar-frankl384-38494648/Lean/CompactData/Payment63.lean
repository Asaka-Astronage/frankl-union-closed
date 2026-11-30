module

public import CompactData.AllCuts
public import CompactData.Stage63

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay63 : (book.col 63).eqOK stage63.affine=true := by decide +kernel
theorem active63 : book.active 63=stage63.price := by decide +kernel

end
end Frankl.Compact.Data
