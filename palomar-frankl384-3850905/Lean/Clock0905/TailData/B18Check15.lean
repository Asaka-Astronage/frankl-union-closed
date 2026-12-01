module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage120 : batchTest batch18 120 batch18Tabs[120] = true := by decide +kernel
theorem batch18Stage121 : batchTest batch18 121 batch18Tabs[121] = true := by decide +kernel
theorem batch18Stage122 : batchTest batch18 122 batch18Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
