module

public import CompactData.AllCuts
public import CompactData.Stage80

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay80 : (book.col 80).eqOK stage80.affine=true := by decide +kernel
theorem active80 : book.active 80=stage80.price := by decide +kernel

end
end Frankl.Compact.Data
