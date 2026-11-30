module

public import CompactData.AllCuts
public import CompactData.Stage23

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay23 : (book.col 23).eqOK stage23.affine=true := by decide +kernel
theorem active23 : book.active 23=stage23.price := by decide +kernel

end
end Frankl.Compact.Data
