module

public import Clock0905.TailData.Column122
public import Clock0905.TailData.Common3Rows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem floor122 : ∀ i : Fin 233, column122.check columnAxes i commons3[i] = true := by decide +kernel

end Frankl.Clock0905.Data
