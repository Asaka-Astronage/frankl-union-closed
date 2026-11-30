module

public import CompactData.AllCuts
public import CompactData.Stage45

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay45 : (book.col 45).eqOK stage45.affine=true := by decide +kernel
theorem active45 : book.active 45=stage45.price := by decide +kernel

end
end Frankl.Compact.Data
