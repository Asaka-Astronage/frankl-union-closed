module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage120 : batchTest batch0 120 batch0Tabs[120] = true := by decide +kernel
theorem batch0Stage121 : batchTest batch0 121 batch0Tabs[121] = true := by decide +kernel
theorem batch0Stage122 : batchTest batch0 122 batch0Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
