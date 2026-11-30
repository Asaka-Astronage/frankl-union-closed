module

public import CompactData.AllCuts
public import CompactData.Stage48

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay48 : (book.col 48).eqOK stage48.affine=true := by decide +kernel
theorem active48 : book.active 48=stage48.price := by decide +kernel

end
end Frankl.Compact.Data
