module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage120 : batchTest batch2 120 batch2Tabs[120] = true := by decide +kernel
theorem batch2Stage121 : batchTest batch2 121 batch2Tabs[121] = true := by decide +kernel
theorem batch2Stage122 : batchTest batch2 122 batch2Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
