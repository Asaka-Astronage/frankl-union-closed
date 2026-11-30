module

public import CompactData.AllCuts
public import CompactData.Stage32

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay32 : (book.col 32).eqOK stage32.affine=true := by decide +kernel
theorem active32 : book.active 32=stage32.price := by decide +kernel

end
end Frankl.Compact.Data
