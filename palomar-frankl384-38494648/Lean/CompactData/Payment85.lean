module

public import CompactData.AllCuts
public import CompactData.Stage85

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay85 : (book.col 85).eqOK stage85.affine=true := by decide +kernel
theorem active85 : book.active 85=stage85.price := by decide +kernel

end
end Frankl.Compact.Data
