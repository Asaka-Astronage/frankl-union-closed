module

public import CompactData.AllCuts
public import CompactData.Stage60

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem pay60 : (book.col 60).eqOK stage60.affine=true := by decide +kernel
theorem active60 : book.active 60=stage60.price := by decide +kernel

end
end Frankl.Compact.Data
