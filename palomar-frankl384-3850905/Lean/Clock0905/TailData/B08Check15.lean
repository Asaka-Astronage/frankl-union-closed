module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage120 : batchTest batch8 120 batch8Tabs[120] = true := by decide +kernel
theorem batch8Stage121 : batchTest batch8 121 batch8Tabs[121] = true := by decide +kernel
theorem batch8Stage122 : batchTest batch8 122 batch8Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
