module

public import CompactData.AllCuts
public import CompactData.Stage03

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay3 : (book.col 3).eqOK stage3.affine=true := by decide +kernel
theorem active3 : book.active 3=stage3.price := by decide +kernel

end
end Frankl.Compact.Data
