module

public import CompactData.Stage41
public import CompactData.CommonRows

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem floor41 : ∀ i : N, floorOK axes stage41 i
    (Vec.table (commonRow 1 i).tab (commonRow 1 i).valid) posVec=true := by decide +kernel

end
end Frankl.Compact.Data
