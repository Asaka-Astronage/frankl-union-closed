module

public import Clock0905.TailData.Column054
public import Clock0905.TailData.Common1Rows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem floor54 : ∀ i : Fin 233, column54.check columnAxes i commons1[i] = true := by decide +kernel

end Frankl.Clock0905.Data
