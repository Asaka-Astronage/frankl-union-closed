module

public import Clock0905.TailData.Column066
public import Clock0905.TailData.Common2Rows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem floor66 : ∀ i : Fin 233, column66.check columnAxes i commons2[i] = true := by decide +kernel

end Frankl.Clock0905.Data
