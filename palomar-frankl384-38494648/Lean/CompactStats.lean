module

public import CompactData.Stages

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Reduction Finset
set_option maxRecDepth 20000
set_option maxHeartbeats 0
theorem floorTotal : (∑ b : Fin 96, (stageData b.castSucc).floor) = (-15091042 : ℤ) := by decide +kernel
theorem floorMiddle : (stageData 96).floor=7106267 := by decide +kernel
theorem eqTotal0 : (∑ b : Fin 96, (stageData b.castSucc).weights.same0) = 0 := by decide +kernel
theorem eqTotal1 : (∑ b : Fin 96, (stageData b.castSucc).weights.same1) = 0 := by decide +kernel
theorem eqTotal2 : (∑ b : Fin 96, (stageData b.castSucc).weights.same2) = 0 := by decide +kernel
theorem eqMiddle : (stageData 96).weights.same0=0 ∧ (stageData 96).weights.same1=0 ∧
    (stageData 96).weights.same2=0 := by decide +kernel
end Frankl.Compact.Data
