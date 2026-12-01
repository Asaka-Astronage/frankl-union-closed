module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage120 : batchTest batch20 120 batch20Tabs[120] = true := by decide +kernel
theorem batch20Stage121 : batchTest batch20 121 batch20Tabs[121] = true := by decide +kernel
theorem batch20Stage122 : batchTest batch20 122 batch20Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
