module

public import CompactData.AllCuts
public import CompactData.Stage38

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay38 : (book.col 38).eqOK stage38.affine=true := by decide +kernel
theorem active38 : book.active 38=stage38.price := by decide +kernel

end
end Frankl.Compact.Data
