module

public import CompactData.Stage86
public import CompactData.CommonRows

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

theorem floor86 : ∀ i : N, floorOK axes stage86 i
    (Vec.table (commonRow 2 i).tab (commonRow 2 i).valid) posVec=true := by decide +kernel

end
end Frankl.Compact.Data
