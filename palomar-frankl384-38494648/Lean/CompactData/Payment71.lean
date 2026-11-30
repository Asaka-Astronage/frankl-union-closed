module

public import CompactData.AllCuts
public import CompactData.Stage71

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay71 : (book.col 71).eqOK stage71.affine=true := by decide +kernel
theorem active71 : book.active 71=stage71.price := by decide +kernel

end
end Frankl.Compact.Data
