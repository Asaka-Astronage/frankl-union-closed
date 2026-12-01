module

public import Clock0905.TailData.Column050
public import Clock0905.TailData.Common1Rows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem floor50 : ∀ i : Fin 233, column50.check columnAxes i commons1[i] = true := by decide +kernel

end Frankl.Clock0905.Data
