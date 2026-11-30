module

public import CompactData.AllCuts
public import CompactData.Stage34

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay34 : (book.col 34).eqOK stage34.affine=true := by decide +kernel
theorem active34 : book.active 34=stage34.price := by decide +kernel

end
end Frankl.Compact.Data
