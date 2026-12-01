module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage120 : batchTest batch7 120 batch7Tabs[120] = true := by decide +kernel
theorem batch7Stage121 : batchTest batch7 121 batch7Tabs[121] = true := by decide +kernel
theorem batch7Stage122 : batchTest batch7 122 batch7Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
