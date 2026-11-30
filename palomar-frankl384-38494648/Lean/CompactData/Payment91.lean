module

public import CompactData.AllCuts
public import CompactData.Stage91

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay91 : (book.col 91).eqOK stage91.affine=true := by decide +kernel
theorem active91 : book.active 91=stage91.price := by decide +kernel

end
end Frankl.Compact.Data
