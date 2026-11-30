module

public import Combined
public import CompactData.Floors

@[expose] public section

namespace Frankl.Compact.Data
open Reduction GridRounding
noncomputable section
set_option maxRecDepth 16000

theorem verified (b : Stage) : Verified axes (stageData b) := by
  have hx (i : N) : x i=(posVec.fn i:ℝ)/100000000 := by
    change x i=(locations.get i:ℝ)/100000000
    rw [locations_aligned]; unfold x Certificate.Point.xQ; push_cast; rfl
  apply verified_of_checks axes (stageData b) posVec hx (fun i => commonRow (profileStage b) i)
  · intro i; rw [stageId]; exact common_indices _ _
  · exact allFloors b
end
end Frankl.Compact.Data
#print axioms Frankl.Compact.Data.verified
